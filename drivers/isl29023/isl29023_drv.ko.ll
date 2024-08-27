; ModuleID = 'isl29023_drv.ko.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

module asm ".text"
module asm ".balign 4"
module asm ".arm"
module asm "\09.macro\09it, cond"
module asm "\09.endm"
module asm "\09.macro\09itt, cond"
module asm "\09.endm"
module asm "\09.macro\09ite, cond"
module asm "\09.endm"
module asm "\09.macro\09ittt, cond"
module asm "\09.endm"
module asm "\09.macro\09itte, cond"
module asm "\09.endm"
module asm "\09.macro\09itet, cond"
module asm "\09.endm"
module asm "\09.macro\09itee, cond"
module asm "\09.endm"
module asm "\09.macro\09itttt, cond"
module asm "\09.endm"
module asm "\09.macro\09ittte, cond"
module asm "\09.endm"
module asm "\09.macro\09ittet, cond"
module asm "\09.endm"
module asm "\09.macro\09ittee, cond"
module asm "\09.endm"
module asm "\09.macro\09itett, cond"
module asm "\09.endm"
module asm "\09.macro\09itete, cond"
module asm "\09.endm"
module asm "\09.macro\09iteet, cond"
module asm "\09.endm"
module asm "\09.macro\09iteee, cond"
module asm "\09.endm"
module asm ""
module asm ".text"
module asm ".balign 4"
module asm ".arm"
module asm "\09.macro\09it, cond"
module asm "\09.endm"
module asm "\09.macro\09itt, cond"
module asm "\09.endm"
module asm "\09.macro\09ite, cond"
module asm "\09.endm"
module asm "\09.macro\09ittt, cond"
module asm "\09.endm"
module asm "\09.macro\09itte, cond"
module asm "\09.endm"
module asm "\09.macro\09itet, cond"
module asm "\09.endm"
module asm "\09.macro\09itee, cond"
module asm "\09.endm"
module asm "\09.macro\09itttt, cond"
module asm "\09.endm"
module asm "\09.macro\09ittte, cond"
module asm "\09.endm"
module asm "\09.macro\09ittet, cond"
module asm "\09.endm"
module asm "\09.macro\09ittee, cond"
module asm "\09.endm"
module asm "\09.macro\09itett, cond"
module asm "\09.endm"
module asm "\09.macro\09itete, cond"
module asm "\09.endm"
module asm "\09.macro\09iteet, cond"
module asm "\09.endm"
module asm "\09.macro\09iteee, cond"
module asm "\09.endm"

%struct.i2c_driver = type { i32, i32 (%struct.i2c_adapter*)*, i32 (%struct.i2c_client*, %struct.i2c_device_id*)*, i32 (%struct.i2c_client*)*, i32 (%struct.i2c_client*)*, void (%struct.i2c_client*)*, void (%struct.i2c_client*, i32, i32)*, i32 (%struct.i2c_client*, i32, i8*)*, %struct.device_driver, %struct.i2c_device_id*, i32 (%struct.i2c_client*, %struct.i2c_board_info*)*, i16*, %struct.list_head, i8 }
%struct.i2c_adapter = type { %struct.module*, i32, %struct.i2c_algorithm*, i8*, %struct.i2c_lock_operations*, %struct.rt_mutex, %struct.rt_mutex, i32, i32, %struct.device, i32, [48 x i8], %struct.completion, %struct.mutex, %struct.list_head, %struct.i2c_bus_recovery_info*, %struct.i2c_adapter_quirks*, %struct.irq_domain* }
%struct.module = type { i32, %struct.list_head, [60 x i8], %struct.module_kobject, %struct.module_attribute*, i8*, i8*, %struct.kobject*, %struct.kernel_symbol*, i32*, i32, %struct.mutex, %struct.kernel_param*, i32, i32, %struct.kernel_symbol*, i32*, i8, %struct.kernel_symbol*, i32*, i32, i32, %struct.exception_table_entry*, i32 ()*, [36 x i8], %struct.module_layout, %struct.module_layout, %struct.mod_arch_specific, i32, i32, %struct.list_head, %struct.bug_entry*, %struct.mod_kallsyms*, %struct.mod_kallsyms, %struct.module_sect_attrs*, %struct.module_notes_attrs*, i8*, i8*, i32, %struct.list_head, %struct.list_head, void ()*, %union.anon.2, [52 x i8] }
%struct.module_kobject = type { %struct.kobject, %struct.module*, %struct.kobject*, %struct.module_param_attrs*, %struct.completion* }
%struct.kobject = type { i8*, %struct.list_head, %struct.kobject*, %struct.kset*, %struct.kobj_type*, %struct.kernfs_node*, %struct.raw_spinlock, i8 }
%struct.kset = type { %struct.list_head, %struct.spinlock, %struct.kobject, %struct.kset_uevent_ops* }
%struct.spinlock = type { %union.anon.1 }
%union.anon.1 = type { %struct.raw_spinlock }
%struct.kset_uevent_ops = type { i32 (%struct.kset*, %struct.kobject*)*, i8* (%struct.kset*, %struct.kobject*)*, i32 (%struct.kset*, %struct.kobject*, %struct.kobj_uevent_env*)* }
%struct.kobj_uevent_env = type { [3 x i8*], [32 x i8*], i32, [2048 x i8], i32 }
%struct.kobj_type = type { void (%struct.kobject*)*, %struct.sysfs_ops*, %struct.attribute**, %struct.kobj_ns_type_operations* (%struct.kobject*)*, i8* (%struct.kobject*)* }
%struct.sysfs_ops = type { i32 (%struct.kobject*, %struct.attribute*, i8*)*, i32 (%struct.kobject*, %struct.attribute*, i8*, i32)* }
%struct.attribute = type { i8*, i16 }
%struct.kobj_ns_type_operations = type { i32, i1 ()*, i8* ()*, i8* (%struct.sock*)*, i8* ()*, void (i8*)* }
%struct.sock = type opaque
%struct.kernfs_node = type { %union.anon.2, %union.anon.2, %struct.kernfs_node*, i8*, %struct.rb_node, i8*, i32, %union.anon, i8*, %union.anon.4, i16, i16, %struct.kernfs_iattrs* }
%struct.rb_node = type { i32, %struct.rb_node*, %struct.rb_node* }
%union.anon = type { %struct.kernfs_elem_attr }
%struct.kernfs_elem_attr = type { %struct.kernfs_ops*, %struct.kernfs_open_node*, i64, %struct.kernfs_node* }
%struct.kernfs_ops = type { i32 (%struct.kernfs_open_file*)*, void (%struct.kernfs_open_file*)*, i32 (%struct.seq_file*, i8*)*, i8* (%struct.seq_file*, i64*)*, i8* (%struct.seq_file*, i8*, i64*)*, void (%struct.seq_file*, i8*)*, i32 (%struct.kernfs_open_file*, i8*, i32, i64)*, i32, i8, i32 (%struct.kernfs_open_file*, i8*, i32, i64)*, i32 (%struct.kernfs_open_file*, %struct.vm_area_struct*)* }
%struct.kernfs_open_file = type { %struct.kernfs_node*, %struct.file*, %struct.seq_file*, i8*, %struct.mutex, %struct.mutex, i32, %struct.list_head, i8*, i32, i8, %struct.vm_operations_struct* }
%struct.file = type { %union.anon.3, %struct.path, %struct.inode*, %struct.file_operations*, %struct.spinlock, i32, %union.anon.2, i32, i32, %struct.mutex, i64, %struct.fown_struct, %struct.cred*, %struct.file_ra_state, i64, i8*, %struct.list_head, %struct.list_head, %struct.address_space*, i32 }
%union.anon.3 = type { %struct.callback_head }
%struct.callback_head = type { %struct.callback_head*, void (%struct.callback_head*)* }
%struct.path = type { %struct.vfsmount*, %struct.dentry* }
%struct.vfsmount = type opaque
%struct.dentry = type { i32, %union.anon.2, %struct.hlist_bl_node, %struct.dentry*, %struct.qstr, %struct.inode*, [36 x i8], %struct.lockref, %struct.dentry_operations*, %struct.super_block*, i32, i8*, %union.anon.0, %struct.list_head, %struct.list_head, %union.anon.41 }
%struct.hlist_bl_node = type { %struct.hlist_bl_node*, %struct.hlist_bl_node** }
%struct.qstr = type { %union.anon.4, i8* }
%struct.lockref = type { %union.anon.4 }
%struct.dentry_operations = type { i32 (%struct.dentry*, i32)*, i32 (%struct.dentry*, i32)*, i32 (%struct.dentry*, %struct.qstr*)*, i32 (%struct.dentry*, i32, i8*, %struct.qstr*)*, i32 (%struct.dentry*)*, i32 (%struct.dentry*)*, void (%struct.dentry*)*, void (%struct.dentry*)*, void (%struct.dentry*, %struct.inode*)*, i8* (%struct.dentry*, i8*, i32)*, %struct.vfsmount* (%struct.path*)*, i32 (%struct.path*, i1)*, %struct.dentry* (%struct.dentry*, %struct.inode*, i32, i32)*, [12 x i8] }
%struct.super_block = type { %struct.list_head, i32, i8, i32, i64, %struct.file_system_type*, %struct.super_operations*, %struct.dquot_operations*, %struct.quotactl_ops*, %struct.export_operations*, i32, i32, i32, %struct.dentry*, %struct.rw_semaphore, i32, %union.anon.2, %struct.xattr_handler**, %struct.fscrypt_operations*, %struct.hlist_bl_head, %struct.list_head, %struct.block_device*, %struct.backing_dev_info*, %struct.mtd_info*, %struct.hlist_node, i32, %struct.quota_info, %struct.sb_writers, [32 x i8], %struct.uuid_t, i8*, i32, i32, i32, %struct.mutex, i8*, %struct.dentry_operations*, i32, %struct.shrinker, %union.anon.2, i32, %struct.workqueue_struct*, %struct.hlist_head, %struct.user_namespace*, [20 x i8], %struct.list_lru, [52 x i8], %struct.list_lru, %struct.callback_head, %struct.work_struct, %struct.mutex, i32, [4 x i8], %struct.spinlock, %struct.list_head, %struct.spinlock, %struct.list_head, [40 x i8] }
%struct.file_system_type = type { i8*, i32, %struct.dentry* (%struct.file_system_type*, i32, i8*, i8*)*, void (%struct.super_block*)*, %struct.module*, %struct.file_system_type*, %struct.hlist_head, %struct.lock_class_key, %struct.lock_class_key, %struct.lock_class_key, [3 x %struct.lock_class_key], %struct.lock_class_key, %struct.lock_class_key, %struct.lock_class_key }
%struct.lock_class_key = type {}
%struct.super_operations = type { %struct.inode* (%struct.super_block*)*, void (%struct.inode*)*, void (%struct.inode*, i32)*, i32 (%struct.inode*, %struct.writeback_control*)*, i32 (%struct.inode*)*, void (%struct.inode*)*, void (%struct.super_block*)*, i32 (%struct.super_block*, i32)*, i32 (%struct.super_block*)*, i32 (%struct.super_block*)*, i32 (%struct.super_block*)*, i32 (%struct.super_block*)*, i32 (%struct.dentry*, %struct.kstatfs*)*, i32 (%struct.super_block*, i32*, i8*)*, void (%struct.super_block*)*, i32 (%struct.seq_file*, %struct.dentry*)*, i32 (%struct.seq_file*, %struct.dentry*)*, i32 (%struct.seq_file*, %struct.dentry*)*, i32 (%struct.seq_file*, %struct.dentry*)*, i32 (%struct.super_block*, i32, i8*, i32, i64)*, i32 (%struct.super_block*, i32, i8*, i32, i64)*, %struct.dquot** (%struct.inode*)*, i32 (%struct.super_block*, %struct.page*, i32)*, i32 (%struct.super_block*, %struct.shrink_control*)*, i32 (%struct.super_block*, %struct.shrink_control*)* }
%struct.writeback_control = type opaque
%struct.kstatfs = type opaque
%struct.dquot = type { %struct.hlist_node, %struct.list_head, %struct.list_head, %struct.list_head, %struct.mutex, %struct.spinlock, %union.anon.2, %struct.super_block*, %struct.kqid, i64, i32, %struct.mem_dqblk }
%struct.kqid = type { %struct.arch_spinlock_t, i32 }
%struct.arch_spinlock_t = type { %union.anon.2 }
%struct.mem_dqblk = type { i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.page = type { i32, %union.anon.6, %union.anon.2, %union.anon.25, %union.anon.0, %union.anon.2, %struct.mem_cgroup* }
%union.anon.6 = type { %struct.address_space* }
%union.anon.25 = type { %struct.anon.26 }
%struct.anon.26 = type { %struct.arch_spinlock_t, %union.anon.2 }
%struct.mem_cgroup = type opaque
%struct.shrink_control = type { i32, i32, i32, i32, %struct.mem_cgroup* }
%struct.dquot_operations = type { i32 (%struct.dquot*)*, %struct.dquot* (%struct.super_block*, i32)*, void (%struct.dquot*)*, i32 (%struct.dquot*)*, i32 (%struct.dquot*)*, i32 (%struct.dquot*)*, i32 (%struct.super_block*, i32)*, i64* (%struct.inode*)*, i32 (%struct.inode*, %union.anon.2*)*, i32 (%struct.inode*, i64*)*, i32 (%struct.super_block*, %struct.kqid*)* }
%struct.quotactl_ops = type { i32 (%struct.super_block*, i32, i32, %struct.path*)*, i32 (%struct.super_block*, i32)*, i32 (%struct.super_block*, i32)*, i32 (%struct.super_block*, i32)*, i32 (%struct.super_block*, i32)*, i32 (%struct.super_block*, i32, %struct.qc_info*)*, i32 (%struct.super_block*, [2 x i32], %struct.qc_dqblk*)*, i32 (%struct.super_block*, %struct.kqid*, %struct.qc_dqblk*)*, i32 (%struct.super_block*, [2 x i32], %struct.qc_dqblk*)*, i32 (%struct.super_block*, %struct.qc_state*)*, i32 (%struct.super_block*, i32)* }
%struct.qc_info = type { i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.qc_dqblk = type { i32, i64, i64, i64, i64, i64, i64, i64, i64, i32, i32, i64, i64, i64, i64, i32 }
%struct.qc_state = type { i32, [3 x %struct.qc_type_state] }
%struct.qc_type_state = type { i32, i32, i32, i32, i32, i32, i32, i64, i64, i64 }
%struct.export_operations = type opaque
%struct.rw_semaphore = type { %union.anon.2, %struct.list_head, %struct.raw_spinlock, %struct.arch_spinlock_t, %struct.task_struct* }
%struct.task_struct = type { i32, i8*, %union.anon.2, i32, i32, %struct.llist_node, i32, i32, i32, %struct.task_struct*, i32, i32, i32, i32, i32, i32, %struct.sched_class*, [60 x i8], %struct.sched_entity, %struct.sched_rt_entity, %struct.sched_dl_entity, i32, i32, %struct.cpumask, i32, %union.anon.2, %struct.list_head, %struct.rcu_node*, i32, i8, i8, i32, %struct.list_head, %struct.lock_class_key, %struct.list_head, %struct.plist_node, %struct.rb_node, %struct.mm_struct*, %struct.mm_struct*, %struct.vmacache, %struct.task_rss_stat, i32, i32, i32, i32, i32, i32, i8, [3 x i8], i8, i32, %struct.restart_block, i32, i32, %struct.task_struct*, %struct.task_struct*, %struct.list_head, %struct.list_head, %struct.task_struct*, %struct.list_head, %struct.list_head, [3 x %struct.pid_link], %struct.list_head, %struct.list_head, %struct.completion*, i32*, i32*, i64, i64, i64, %struct.prev_cputime, i32, i32, i64, i64, i32, i32, %struct.task_cputime, [3 x %struct.list_head], %struct.cred*, %struct.cred*, %struct.cred*, [16 x i8], %struct.nameidata*, %struct.sysv_sem, %union.anon.0, %struct.fs_struct*, %struct.files_struct*, %struct.nsproxy*, %struct.signal_struct*, %struct.sighand_struct*, %struct.kernel_cap_struct, %struct.kernel_cap_struct, %struct.kernel_cap_struct, %struct.sigpending, i32, i32, i32, %struct.callback_head*, %struct.audit_context*, %struct.seccomp, i32, i32, %struct.spinlock, %struct.raw_spinlock, %struct.wake_q_node, %struct.rb_root_cached, %struct.task_struct*, %struct.rt_mutex_waiter*, i8*, %struct.bio_list*, %struct.blk_plug*, %struct.reclaim_state*, %struct.backing_dev_info*, %struct.io_context*, i32, %struct.siginfo*, %struct.lock_class_key, %struct.css_set*, %struct.list_head, %struct.robust_list_head*, %struct.list_head, %struct.futex_pi_state*, [2 x %struct.perf_event_context*], %struct.mutex, %struct.list_head, i32, %struct.lock_class_key, %struct.callback_head, %struct.pipe_inode_info*, %struct.page_frag, i32, i32, i32, i64, i64, %struct.mem_cgroup*, i32, i32, i32, i32, %struct.task_struct*, %struct.thread_struct, [36 x i8] }
%struct.llist_node = type { %struct.llist_node* }
%struct.sched_class = type opaque
%struct.sched_entity = type { %struct.timespec, %struct.rb_node, %struct.list_head, i32, i64, i64, i64, i64, i64, %struct.lock_class_key, [56 x i8], %struct.sched_avg, [32 x i8] }
%struct.timespec = type { i32, i32 }
%struct.sched_avg = type { i64, i64, i32, i32, i32, i32 }
%struct.sched_rt_entity = type { %struct.list_head, i32, i32, i32, i16, i16, %struct.sched_rt_entity* }
%struct.sched_dl_entity = type { %struct.rb_node, i64, i64, i64, i64, i64, i64, i64, i32, i32, i32, i32, i32, %struct.hrtimer, %struct.hrtimer }
%struct.hrtimer = type { %struct.timerqueue_node, i64, i32 (%struct.hrtimer*)*, %struct.hrtimer_clock_base*, i8, i8 }
%struct.timerqueue_node = type { %struct.rb_node, i64 }
%struct.hrtimer_clock_base = type { %struct.hrtimer_cpu_base*, i32, i32, %struct.timerqueue_head, i64 ()*, i64 }
%struct.hrtimer_cpu_base = type { %struct.raw_spinlock, %union.anon.2, %struct.hrtimer*, i32, i32, i32, i8, i8, i8, i64, %struct.hrtimer*, i32, i32, i32, i32, [4 x %struct.hrtimer_clock_base] }
%struct.timerqueue_head = type { %struct.rb_root, %struct.timerqueue_node* }
%struct.rb_root = type { %struct.rb_node* }
%struct.cpumask = type { [1 x i32] }
%struct.rcu_node = type opaque
%struct.plist_node = type { i32, %struct.list_head, %struct.list_head }
%struct.mm_struct = type { %struct.vm_area_struct*, %struct.rb_root, i64, i32 (%struct.file*, i32, i32, i32, i32)*, i32, i32, i32, i32, [2 x i32]*, %union.anon.2, %union.anon.2, %union.anon.2, i32, %struct.spinlock, %struct.rw_semaphore, %struct.list_head, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [42 x i32], %struct.mm_rss_stat, %struct.linux_binfmt*, [1 x %struct.cpumask], %struct.mm_context_t, i32, %struct.core_state*, %union.anon.2, %struct.spinlock, %struct.kioctx_table*, %struct.task_struct*, %struct.user_namespace*, %struct.file*, %union.anon.2, %struct.lock_class_key, %struct.work_struct }
%struct.vm_area_struct = type { i32, i32, %struct.vm_area_struct*, %struct.vm_area_struct*, %struct.rb_node, i32, %struct.mm_struct*, i32, i32, %struct.anon.8, %struct.list_head, %struct.anon_vma*, %struct.vm_operations_struct*, i32, %struct.file*, i8*, %union.anon.2, %struct.lock_class_key }
%struct.anon.8 = type { %struct.rb_node, i32 }
%struct.anon_vma = type opaque
%struct.mm_rss_stat = type { [4 x %union.anon.2] }
%struct.linux_binfmt = type opaque
%struct.mm_context_t = type { %union.anon.4, i32, i32, i32 }
%struct.core_state = type { %union.anon.2, %struct.core_thread, %struct.completion }
%struct.core_thread = type { %struct.task_struct*, %struct.core_thread* }
%struct.kioctx_table = type opaque
%struct.vmacache = type { i64, [4 x %struct.vm_area_struct*] }
%struct.task_rss_stat = type { i32, [4 x i32] }
%struct.restart_block = type { i32 (%struct.restart_block*)*, %union.anon.9 }
%union.anon.9 = type { %struct.anon.10 }
%struct.anon.10 = type { i32*, i32, i32, i32, i64, i32* }
%struct.pid_link = type { %struct.hlist_node, %struct.pid* }
%struct.pid = type { %union.anon.2, i32, [3 x %struct.hlist_head], %struct.callback_head, [1 x %struct.upid] }
%struct.upid = type { i32, %struct.pid_namespace*, %struct.hlist_node }
%struct.pid_namespace = type opaque
%struct.prev_cputime = type { i64, i64, %struct.raw_spinlock }
%struct.task_cputime = type { i64, i64, i64 }
%struct.nameidata = type opaque
%struct.sysv_sem = type { %struct.sem_undo_list* }
%struct.sem_undo_list = type opaque
%struct.fs_struct = type opaque
%struct.files_struct = type opaque
%struct.nsproxy = type opaque
%struct.signal_struct = type opaque
%struct.sighand_struct = type opaque
%struct.kernel_cap_struct = type { [2 x i32] }
%struct.sigpending = type { %struct.list_head, %struct.kernel_cap_struct }
%struct.audit_context = type opaque
%struct.seccomp = type { i32, %struct.seccomp_filter* }
%struct.seccomp_filter = type opaque
%struct.wake_q_node = type { %struct.wake_q_node* }
%struct.rb_root_cached = type { %struct.rb_root, %struct.rb_node* }
%struct.rt_mutex_waiter = type opaque
%struct.bio_list = type opaque
%struct.blk_plug = type opaque
%struct.reclaim_state = type opaque
%struct.io_context = type opaque
%struct.siginfo = type { i32, i32, i32, %union.anon.14 }
%union.anon.14 = type { [29 x i32] }
%struct.css_set = type opaque
%struct.robust_list_head = type opaque
%struct.futex_pi_state = type opaque
%struct.perf_event_context = type opaque
%struct.pipe_inode_info = type opaque
%struct.page_frag = type { %struct.page*, i16, i16 }
%struct.thread_struct = type { i32, i32, i32, %struct.debug_info }
%struct.debug_info = type { [32 x %struct.perf_event*] }
%struct.perf_event = type opaque
%struct.xattr_handler = type opaque
%struct.fscrypt_operations = type opaque
%struct.hlist_bl_head = type { %struct.hlist_bl_node* }
%struct.block_device = type { i32, i32, %struct.inode*, %struct.super_block*, %struct.mutex, i8*, i8*, i32, i8, %struct.list_head, %struct.block_device*, i32, i8, %struct.hd_struct*, i32, i32, %struct.gendisk*, %struct.request_queue*, %struct.backing_dev_info*, %struct.list_head, i32, i32, %struct.mutex }
%struct.hd_struct = type opaque
%struct.gendisk = type opaque
%struct.request_queue = type opaque
%struct.backing_dev_info = type opaque
%struct.mtd_info = type opaque
%struct.hlist_node = type { %struct.hlist_node*, %struct.hlist_node** }
%struct.quota_info = type { i32, %struct.rw_semaphore, [3 x %struct.inode*], [3 x %struct.mem_dqinfo], [3 x %struct.quota_format_ops*] }
%struct.mem_dqinfo = type { %struct.quota_format_type*, i32, %struct.list_head, i32, i32, i32, i64, i64, i8* }
%struct.quota_format_type = type { i32, %struct.quota_format_ops*, %struct.module*, %struct.quota_format_type* }
%struct.quota_format_ops = type { i32 (%struct.super_block*, i32)*, i32 (%struct.super_block*, i32)*, i32 (%struct.super_block*, i32)*, i32 (%struct.super_block*, i32)*, i32 (%struct.dquot*)*, i32 (%struct.dquot*)*, i32 (%struct.dquot*)*, i32 (%struct.super_block*, %struct.kqid*)* }
%struct.sb_writers = type { i32, %struct.wait_queue_head, [3 x %struct.percpu_rw_semaphore] }
%struct.wait_queue_head = type { %struct.spinlock, %struct.list_head }
%struct.percpu_rw_semaphore = type { %struct.rcu_sync, i32*, %struct.rw_semaphore, %struct.rcuwait, i32 }
%struct.rcu_sync = type { i32, i32, %struct.wait_queue_head, i32, %struct.callback_head, i32 }
%struct.rcuwait = type { %struct.task_struct* }
%struct.uuid_t = type { [16 x i8] }
%struct.shrinker = type { i32 (%struct.shrinker*, %struct.shrink_control*)*, i32 (%struct.shrinker*, %struct.shrink_control*)*, i32, i32, i32, %struct.list_head, %union.anon.2* }
%struct.workqueue_struct = type opaque
%struct.hlist_head = type { %struct.hlist_node* }
%struct.user_namespace = type opaque
%struct.list_lru = type { %struct.list_lru_node*, %struct.list_head }
%struct.list_lru_node = type { %struct.spinlock, %struct.list_lru_one, %struct.list_lru_memcg*, i32, [40 x i8] }
%struct.list_lru_one = type { %struct.list_head, i32 }
%struct.list_lru_memcg = type { [0 x %struct.list_lru_one*] }
%struct.work_struct = type { %union.anon.2, %struct.list_head, void (%struct.work_struct*)* }
%union.anon.0 = type { %struct.list_head }
%union.anon.41 = type { %struct.hlist_node }
%struct.inode = type { i16, i16, %union.anon.2, %union.anon.2, i32, %struct.posix_acl*, %struct.posix_acl*, %struct.inode_operations*, %struct.super_block*, %struct.address_space*, i32, %union.anon.2, i32, i64, %struct.timespec, %struct.timespec, %struct.timespec, %struct.spinlock, i16, i32, i32, i64, %union.anon.2, i32, %struct.rw_semaphore, i32, i32, %struct.hlist_node, %struct.list_head, %struct.list_head, %struct.list_head, %struct.list_head, %union.anon.3, i64, %union.anon.2, %union.anon.2, %union.anon.2, %struct.file_operations*, %struct.file_lock_context*, %struct.address_space, %struct.list_head, %union.anon.37, i32, i32, %struct.fsnotify_mark_connector*, i8* }
%struct.posix_acl = type opaque
%struct.inode_operations = type { %struct.dentry* (%struct.inode*, %struct.dentry*, i32)*, i8* (%struct.dentry*, %struct.inode*, %struct.delayed_call*)*, i32 (%struct.inode*, i32)*, %struct.posix_acl* (%struct.inode*, i32)*, i32 (%struct.dentry*, i8*, i32)*, i32 (%struct.inode*, %struct.dentry*, i16, i1)*, i32 (%struct.dentry*, %struct.inode*, %struct.dentry*)*, i32 (%struct.inode*, %struct.dentry*)*, i32 (%struct.inode*, %struct.dentry*, i8*)*, i32 (%struct.inode*, %struct.dentry*, i16)*, i32 (%struct.inode*, %struct.dentry*)*, i32 (%struct.inode*, %struct.dentry*, i16, i32)*, i32 (%struct.inode*, %struct.dentry*, %struct.inode*, %struct.dentry*, i32)*, i32 (%struct.dentry*, %struct.iattr*)*, i32 (%struct.path*, %struct.kstat*, i32, i32)*, i32 (%struct.dentry*, i8*, i32)*, i32 (%struct.inode*, %struct.fiemap_extent_info*, i64, i64)*, i32 (%struct.inode*, %struct.timespec*, i32)*, i32 (%struct.inode*, %struct.dentry*, %struct.file*, i32, i16, i32*)*, i32 (%struct.inode*, %struct.dentry*, i16)*, i32 (%struct.inode*, %struct.posix_acl*, i32)*, [44 x i8] }
%struct.delayed_call = type { void (i8*)*, i8* }
%struct.iattr = type { i32, i16, %union.anon.2, %union.anon.2, i64, %struct.timespec, %struct.timespec, %struct.timespec, %struct.file* }
%struct.kstat = type { i32, i16, i32, i32, i64, i64, i64, i32, i32, %union.anon.2, %union.anon.2, i64, %struct.timespec, %struct.timespec, %struct.timespec, %struct.timespec, i64 }
%struct.fiemap_extent_info = type { i32, i32, i32, %struct.fiemap_extent* }
%struct.fiemap_extent = type { i64, i64, i64, [2 x i64], i32, [3 x i32] }
%struct.file_lock_context = type { %struct.spinlock, %struct.list_head, %struct.list_head, %struct.list_head }
%struct.address_space = type { %struct.inode*, %struct.radix_tree_root, %struct.spinlock, %union.anon.2, %struct.rb_root_cached, %struct.rw_semaphore, i32, i32, i32, %struct.address_space_operations*, i32, %struct.spinlock, i32, %struct.list_head, i8*, i32 }
%struct.radix_tree_root = type { i32, %struct.radix_tree_node* }
%struct.radix_tree_node = type { i8, i8, i8, i8, %struct.radix_tree_node*, %struct.radix_tree_root*, %union.anon.0, [64 x i8*], [3 x [2 x i32]] }
%struct.address_space_operations = type { i32 (%struct.page*, %struct.writeback_control*)*, i32 (%struct.file*, %struct.page*)*, i32 (%struct.address_space*, %struct.writeback_control*)*, i32 (%struct.page*)*, i32 (%struct.file*, %struct.address_space*, %struct.list_head*, i32)*, i32 (%struct.file*, %struct.address_space*, i64, i32, i32, %struct.page**, i8**)*, i32 (%struct.file*, %struct.address_space*, i64, i32, i32, %struct.page*, i8*)*, i64 (%struct.address_space*, i64)*, void (%struct.page*, i32, i32)*, i32 (%struct.page*, i32)*, void (%struct.page*)*, i32 (%struct.kiocb*, %struct.iov_iter*)*, i32 (%struct.address_space*, %struct.page*, %struct.page*, i32)*, i1 (%struct.page*, i32)*, void (%struct.page*)*, i32 (%struct.page*)*, i32 (%struct.page*, i32, i32)*, void (%struct.page*, i8*, i8*)*, i32 (%struct.address_space*, %struct.page*)*, i32 (%struct.swap_info_struct*, %struct.file*, i64*)*, void (%struct.file*)* }
%struct.kiocb = type { %struct.file*, i64, void (%struct.kiocb*, i32, i32)*, i8*, i32, i32 }
%struct.iov_iter = type opaque
%struct.swap_info_struct = type opaque
%union.anon.37 = type { %struct.pipe_inode_info* }
%struct.fsnotify_mark_connector = type opaque
%struct.file_operations = type { %struct.module*, i64 (%struct.file*, i64, i32)*, i32 (%struct.file*, i8*, i32, i64*)*, i32 (%struct.file*, i8*, i32, i64*)*, i32 (%struct.kiocb*, %struct.iov_iter*)*, i32 (%struct.kiocb*, %struct.iov_iter*)*, i32 (%struct.file*, %struct.dir_context*)*, i32 (%struct.file*, %struct.dir_context*)*, i32 (%struct.file*, %struct.poll_table_struct*)*, i32 (%struct.file*, i32, i32)*, i32 (%struct.file*, i32, i32)*, i32 (%struct.file*, %struct.vm_area_struct*)*, i32 (%struct.inode*, %struct.file*)*, i32 (%struct.file*, i8*)*, i32 (%struct.inode*, %struct.file*)*, i32 (%struct.file*, i64, i64, i32)*, i32 (i32, %struct.file*, i32)*, i32 (%struct.file*, i32, %struct.file_lock*)*, i32 (%struct.file*, %struct.page*, i32, i32, i64*, i32)*, i32 (%struct.file*, i32, i32, i32, i32)*, i32 (i32)*, i32 (%struct.file*, i32, %struct.file_lock*)*, i32 (%struct.pipe_inode_info*, %struct.file*, i64*, i32, i32)*, i32 (%struct.file*, i64*, %struct.pipe_inode_info*, i32, i32)*, i32 (%struct.file*, i32, %struct.file_lock**, i8**)*, i32 (%struct.file*, i32, i64, i64)*, void (%struct.seq_file*, %struct.file*)*, i32 (%struct.file*, i64, %struct.file*, i64, i32, i32)*, i32 (%struct.file*, i64, %struct.file*, i64, i64)*, i32 (%struct.file*, i64, i64, %struct.file*, i64)* }
%struct.dir_context = type { i32 (%struct.dir_context*, i8*, i32, i64, i64, i32)*, i64 }
%struct.poll_table_struct = type opaque
%struct.file_lock = type { %struct.file_lock*, %struct.list_head, %struct.hlist_node, %struct.list_head, i8*, i32, i8, i32, i32, %struct.wait_queue_head, %struct.file*, i64, i64, %struct.fasync_struct*, i32, i32, %struct.file_lock_operations*, %struct.lock_manager_operations*, %union.anon.35 }
%struct.fasync_struct = type { %struct.spinlock, i32, i32, %struct.fasync_struct*, %struct.file*, %struct.callback_head }
%struct.file_lock_operations = type { void (%struct.file_lock*, %struct.file_lock*)*, void (%struct.file_lock*)* }
%struct.lock_manager_operations = type { i32 (%struct.file_lock*, %struct.file_lock*)*, i32 (%struct.file_lock*)*, i8* (i8*)*, void (i8*)*, void (%struct.file_lock*)*, i32 (%struct.file_lock*, i32)*, i1 (%struct.file_lock*)*, i32 (%struct.file_lock*, i32, %struct.list_head*)*, void (%struct.file_lock*, i8**)* }
%union.anon.35 = type { %struct.nfs_lock_info }
%struct.nfs_lock_info = type { i32, %struct.nlm_lockowner*, %struct.list_head }
%struct.nlm_lockowner = type opaque
%struct.fown_struct = type { %struct.arch_spinlock_t, %struct.pid*, i32, %union.anon.2, %union.anon.2, i32 }
%struct.cred = type { %union.anon.2, %union.anon.2, %union.anon.2, %union.anon.2, %union.anon.2, %union.anon.2, %union.anon.2, %union.anon.2, %union.anon.2, i32, %struct.kernel_cap_struct, %struct.kernel_cap_struct, %struct.kernel_cap_struct, %struct.kernel_cap_struct, %struct.kernel_cap_struct, i8, %struct.key*, %struct.key*, %struct.key*, %struct.key*, %struct.user_struct*, %struct.user_namespace*, %struct.group_info*, %struct.callback_head }
%struct.key = type { %struct.arch_spinlock_t, i32, %union.anon.47, %struct.rw_semaphore, %struct.key_user*, i8*, %union.anon.2, i32, %union.anon.2, %union.anon.2, i32, i16, i16, i16, i32, %union.anon.49, %union.anon.51, %struct.key_restriction* }
%union.anon.47 = type { %struct.rb_node }
%struct.key_user = type opaque
%union.anon.49 = type { %struct.keyring_index_key }
%struct.keyring_index_key = type { %struct.key_type*, i8*, i32 }
%struct.key_type = type opaque
%union.anon.51 = type { %union.key_payload }
%union.key_payload = type { [4 x i8*] }
%struct.key_restriction = type { i32 (%struct.key*, %struct.key_type*, %union.key_payload*, %struct.key*)*, %struct.key*, %struct.key_type* }
%struct.user_struct = type { %union.anon.2, %union.anon.2, %union.anon.2, %union.anon.2, i32, i32, i32, %union.anon.2, %struct.key*, %struct.key*, %struct.hlist_node, %union.anon.2, %union.anon.2 }
%struct.group_info = type { %union.anon.2, i32, [0 x %union.anon.2] }
%struct.file_ra_state = type { i32, i32, i32, i32, i32, i64 }
%struct.seq_file = type { i8*, i32, i32, i32, i32, i64, i64, i64, %struct.mutex, %struct.seq_operations*, i32, %struct.file*, i8* }
%struct.seq_operations = type { i8* (%struct.seq_file*, i64*)*, void (%struct.seq_file*, i8*)*, i8* (%struct.seq_file*, i8*, i64*)*, i32 (%struct.seq_file*, i8*)* }
%struct.vm_operations_struct = type opaque
%struct.kernfs_open_node = type opaque
%union.anon.4 = type { i64 }
%struct.kernfs_iattrs = type opaque
%struct.raw_spinlock = type { %struct.arch_spinlock_t }
%struct.module_param_attrs = type opaque
%struct.module_attribute = type { %struct.attribute, i32 (%struct.module_attribute*, %struct.module_kobject*, i8*)*, i32 (%struct.module_attribute*, %struct.module_kobject*, i8*, i32)*, void (%struct.module*, i8*)*, i32 (%struct.module*)*, void (%struct.module*)* }
%struct.kernel_param = type { i8*, %struct.module*, %struct.kernel_param_ops*, i16, i8, i8, %union.anon.43 }
%struct.kernel_param_ops = type { i32, i32 (i8*, %struct.kernel_param*)*, i32 (i8*, %struct.kernel_param*)*, void (i8*)* }
%union.anon.43 = type { i8* }
%struct.kernel_symbol = type { i32, i8* }
%struct.exception_table_entry = type opaque
%struct.module_layout = type { i8*, i32, i32, i32, i32, %struct.mod_tree_node }
%struct.mod_tree_node = type { %struct.module*, %struct.latch_tree_node }
%struct.latch_tree_node = type { [2 x %struct.rb_node] }
%struct.mod_arch_specific = type { [7 x %struct.unwind_table*] }
%struct.unwind_table = type opaque
%struct.bug_entry = type { i32, i16 }
%struct.mod_kallsyms = type { %struct.elf32_sym*, i32, i8* }
%struct.elf32_sym = type { i32, i32, i32, i8, i8, i16 }
%struct.module_sect_attrs = type opaque
%struct.module_notes_attrs = type opaque
%union.anon.2 = type { i32 }
%struct.i2c_algorithm = type { i32 (%struct.i2c_adapter*, %struct.i2c_msg*, i32)*, i32 (%struct.i2c_adapter*, i16, i16, i8, i8, i32, %union.i2c_smbus_data*)*, i32 (%struct.i2c_adapter*)* }
%struct.i2c_msg = type { i16, i16, i16, i8* }
%union.i2c_smbus_data = type { i16, [32 x i8] }
%struct.i2c_lock_operations = type { void (%struct.i2c_adapter*, i32)*, i32 (%struct.i2c_adapter*, i32)*, void (%struct.i2c_adapter*, i32)* }
%struct.rt_mutex = type { %struct.raw_spinlock, %struct.rb_root_cached, %struct.task_struct* }
%struct.device = type { %struct.device*, %struct.device_private*, %struct.kobject, i8*, %struct.device_type*, %struct.mutex, %struct.bus_type*, %struct.device_driver*, i8*, i8*, %struct.dev_links_info, %struct.dev_pm_info, %struct.dev_pm_domain*, %struct.dev_pin_info*, %struct.dma_map_ops*, i64*, i64, i32, %struct.timespec*, %struct.list_head, %struct.dma_coherent_mem*, %struct.cma*, %struct.dev_archdata, %struct.device_node*, %struct.fwnode_handle*, i32, i32, %struct.spinlock, %struct.list_head, %struct.klist_node, %struct.class*, %struct.attribute_group**, void (%struct.device*)*, %struct.iommu_group*, %struct.iommu_fwspec*, i8 }
%struct.device_private = type opaque
%struct.device_type = type { i8*, %struct.attribute_group**, i32 (%struct.device*, %struct.kobj_uevent_env*)*, i8* (%struct.device*, i16*, %union.anon.2*, %union.anon.2*)*, void (%struct.device*)*, %struct.dev_pm_ops* }
%struct.dev_pm_ops = type { i32 (%struct.device*)*, void (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)* }
%struct.bus_type = type { i8*, i8*, %struct.device*, %struct.attribute_group**, %struct.attribute_group**, %struct.attribute_group**, i32 (%struct.device*, %struct.device_driver*)*, i32 (%struct.device*, %struct.kobj_uevent_env*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, void (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*, [1 x i32])*, i32 (%struct.device*)*, i32 (%struct.device*)*, %struct.dev_pm_ops*, %struct.iommu_ops*, %struct.subsys_private*, %struct.lock_class_key }
%struct.iommu_ops = type opaque
%struct.subsys_private = type opaque
%struct.dev_links_info = type { %struct.list_head, %struct.list_head, i32 }
%struct.dev_pm_info = type { %union.anon.2, i16, %struct.spinlock, %struct.list_head, %struct.completion, %struct.wakeup_source*, i8, %struct.timer_list, i32, %struct.work_struct, %struct.wait_queue_head, %struct.wake_irq*, %union.anon.2, %union.anon.2, i16, i32, i32, i32, i32, i32, i32, i32, i32, i32, %struct.pm_subsys_data*, void (%struct.device*, i32)*, %struct.dev_pm_qos* }
%struct.wakeup_source = type { i8*, %struct.list_head, %struct.spinlock, %struct.wake_irq*, %struct.timer_list, i32, i64, i64, i64, i64, i64, i32, i32, i32, i32, i32, i8 }
%struct.timer_list = type { %struct.hlist_node, i32, void (i32)*, i32, i32 }
%struct.wake_irq = type opaque
%struct.pm_subsys_data = type { %struct.spinlock, i32, %struct.list_head, %struct.pm_domain_data* }
%struct.pm_domain_data = type opaque
%struct.dev_pm_qos = type opaque
%struct.dev_pm_domain = type { %struct.dev_pm_ops, void (%struct.device*, i1)*, i32 (%struct.device*)*, void (%struct.device*)*, void (%struct.device*)* }
%struct.dev_pin_info = type { %struct.pinctrl*, %struct.pinctrl_state*, %struct.pinctrl_state*, %struct.pinctrl_state*, %struct.pinctrl_state* }
%struct.pinctrl = type opaque
%struct.pinctrl_state = type opaque
%struct.dma_map_ops = type opaque
%struct.dma_coherent_mem = type opaque
%struct.cma = type opaque
%struct.dev_archdata = type { i8, [3 x i8] }
%struct.device_node = type { i8*, i8*, i32, i8*, %struct.fwnode_handle, %struct.property*, %struct.property*, %struct.device_node*, %struct.device_node*, %struct.device_node*, %struct.kobject, i32, i8* }
%struct.fwnode_handle = type { %struct.fwnode_handle*, %struct.fwnode_operations* }
%struct.fwnode_operations = type { void (%struct.fwnode_handle*)*, void (%struct.fwnode_handle*)*, i1 (%struct.fwnode_handle*)*, i1 (%struct.fwnode_handle*, i8*)*, i32 (%struct.fwnode_handle*, i8*, i32, i8*, i32)*, i32 (%struct.fwnode_handle*, i8*, i8**, i32)*, %struct.fwnode_handle* (%struct.fwnode_handle*)*, %struct.fwnode_handle* (%struct.fwnode_handle*, %struct.fwnode_handle*)*, %struct.fwnode_handle* (%struct.fwnode_handle*, i8*)*, i32 (%struct.fwnode_handle*, i8*, i8*, i32, i32, %struct.fwnode_reference_args*)*, %struct.fwnode_handle* (%struct.fwnode_handle*, %struct.fwnode_handle*)*, %struct.fwnode_handle* (%struct.fwnode_handle*)*, %struct.fwnode_handle* (%struct.fwnode_handle*)*, i32 (%struct.fwnode_handle*, %struct.fwnode_endpoint*)* }
%struct.fwnode_reference_args = type { %struct.fwnode_handle*, i32, [8 x i32] }
%struct.fwnode_endpoint = type { i32, i32, %struct.fwnode_handle* }
%struct.property = type { i8*, i32, i8*, %struct.property*, i32, i32, %struct.bin_attribute }
%struct.bin_attribute = type { %struct.attribute, i32, i8*, i32 (%struct.file*, %struct.kobject*, %struct.bin_attribute*, i8*, i64, i32)*, i32 (%struct.file*, %struct.kobject*, %struct.bin_attribute*, i8*, i64, i32)*, i32 (%struct.file*, %struct.kobject*, %struct.bin_attribute*, %struct.vm_area_struct*)* }
%struct.klist_node = type { i8*, %struct.list_head, %struct.raw_spinlock }
%struct.class = type { i8*, %struct.module*, %struct.attribute_group**, %struct.attribute_group**, %struct.kobject*, i32 (%struct.device*, %struct.kobj_uevent_env*)*, i8* (%struct.device*, i16*)*, void (%struct.class*)*, void (%struct.device*)*, i32 (%struct.device*, [1 x i32])*, i32 (%struct.device*)*, i32 (%struct.device*)*, %struct.kobj_ns_type_operations*, i8* (%struct.device*)*, %struct.dev_pm_ops*, %struct.subsys_private* }
%struct.attribute_group = type { i8*, i16 (%struct.kobject*, %struct.attribute*, i32)*, i16 (%struct.kobject*, %struct.bin_attribute*, i32)*, %struct.attribute**, %struct.bin_attribute** }
%struct.iommu_group = type opaque
%struct.iommu_fwspec = type opaque
%struct.completion = type { i32, %struct.wait_queue_head }
%struct.mutex = type { %union.anon.2, %struct.spinlock, %struct.arch_spinlock_t, %struct.list_head }
%struct.i2c_bus_recovery_info = type { {}*, {}*, void (%struct.i2c_adapter*, i32)*, {}*, void (%struct.i2c_adapter*)*, void (%struct.i2c_adapter*)*, i32, i32 }
%struct.i2c_adapter_quirks = type { i64, i32, i16, i16, i16, i16 }
%struct.irq_domain = type { %struct.list_head, i8*, %struct.irq_domain_ops*, i8*, i32, i32, %struct.fwnode_handle*, i32, %struct.irq_domain_chip_generic*, %struct.irq_domain*, i32, i32, i32, %struct.radix_tree_root, [0 x i32] }
%struct.irq_domain_ops = type { i32 (%struct.irq_domain*, %struct.device_node*, i32)*, i32 (%struct.irq_domain*, %struct.irq_fwspec*, i32)*, i32 (%struct.irq_domain*, i32, i32)*, void (%struct.irq_domain*, i32)*, i32 (%struct.irq_domain*, %struct.device_node*, i32*, i32, i32*, i32*)*, i32 (%struct.irq_domain*, i32, i32, i8*)*, void (%struct.irq_domain*, i32, i32)*, void (%struct.irq_domain*, %struct.irq_data*)*, void (%struct.irq_domain*, %struct.irq_data*)*, i32 (%struct.irq_domain*, %struct.irq_fwspec*, i32*, i32*)* }
%struct.irq_fwspec = type { %struct.fwnode_handle*, i32, [16 x i32] }
%struct.irq_data = type { i32, i32, i32, %struct.irq_common_data*, %struct.irq_chip*, %struct.irq_domain*, %struct.irq_data*, i8* }
%struct.irq_common_data = type { i32, i8*, %struct.msi_desc*, [1 x %struct.cpumask], [1 x %struct.cpumask] }
%struct.msi_desc = type opaque
%struct.irq_chip = type { %struct.device*, i8*, i32 (%struct.irq_data*)*, void (%struct.irq_data*)*, void (%struct.irq_data*)*, void (%struct.irq_data*)*, void (%struct.irq_data*)*, void (%struct.irq_data*)*, void (%struct.irq_data*)*, void (%struct.irq_data*)*, void (%struct.irq_data*)*, i32 (%struct.irq_data*, %struct.cpumask*, i1)*, i32 (%struct.irq_data*)*, i32 (%struct.irq_data*, i32)*, i32 (%struct.irq_data*, i32)*, void (%struct.irq_data*)*, void (%struct.irq_data*)*, void (%struct.irq_data*)*, void (%struct.irq_data*)*, void (%struct.irq_data*)*, void (%struct.irq_data*)*, void (%struct.irq_data*)*, void (%struct.irq_data*)*, void (%struct.irq_data*, %struct.seq_file*)*, i32 (%struct.irq_data*)*, void (%struct.irq_data*)*, void (%struct.irq_data*, %struct.msi_msg*)*, void (%struct.irq_data*, %struct.msi_msg*)*, i32 (%struct.irq_data*, i32, i8*)*, i32 (%struct.irq_data*, i32, i1)*, i32 (%struct.irq_data*, i8*)*, void (%struct.irq_data*, i32)*, void (%struct.irq_data*, %struct.cpumask*)*, i32 }
%struct.msi_msg = type opaque
%struct.irq_domain_chip_generic = type { i32, i32, i32, i32, i32, [0 x %struct.irq_chip_generic*] }
%struct.irq_chip_generic = type { %struct.raw_spinlock, i8*, i32 (i8*)*, void (i32, i8*)*, void (%struct.irq_chip_generic*)*, void (%struct.irq_chip_generic*)*, i32, i32, i32, i32, i32, i32, i32, i32, i8*, i32, i32, %struct.irq_domain*, %struct.list_head, [0 x %struct.irq_chip_type] }
%struct.irq_chip_type = type { %struct.irq_chip, %struct.irq_chip_regs, void (%struct.irq_desc*)*, i32, i32, i32* }
%struct.irq_chip_regs = type { i32, i32, i32, i32, i32, i32, i32 }
%struct.irq_desc = type { %struct.irq_common_data, %struct.irq_data, i32*, {}*, %struct.irqaction*, i32, i32, i32, i32, i32, i32, i32, %union.anon.2, i32, %struct.raw_spinlock, %struct.cpumask*, %struct.cpumask*, %struct.cpumask*, %struct.irq_affinity_notify*, i32, %union.anon.2, %struct.wait_queue_head, i32, i32, i32, i32, %struct.proc_dir_entry*, %struct.callback_head, %struct.kobject, %struct.mutex, i32, %struct.module*, i8*, [20 x i8] }
%struct.irqaction = type { i32 (i32, i8*)*, i8*, i8*, %struct.irqaction*, i32 (i32, i8*)*, %struct.task_struct*, %struct.irqaction*, i32, i32, i32, i32, i8*, %struct.proc_dir_entry*, [12 x i8] }
%struct.irq_affinity_notify = type { i32, %struct.raw_spinlock, %struct.work_struct, void (%struct.irq_affinity_notify*, %struct.cpumask*)*, void (%struct.raw_spinlock*)* }
%struct.proc_dir_entry = type opaque
%struct.i2c_client = type { i16, i16, [20 x i8], %struct.i2c_adapter*, %struct.device, i32, %struct.list_head }
%struct.device_driver = type { i8*, %struct.bus_type*, %struct.module*, i8*, i8, i32, %struct.of_device_id*, %struct.acpi_device_id*, i32 (%struct.device*)*, i32 (%struct.device*)*, void (%struct.device*)*, i32 (%struct.device*, [1 x i32])*, i32 (%struct.device*)*, %struct.attribute_group**, %struct.dev_pm_ops*, %struct.driver_private* }
%struct.of_device_id = type { [32 x i8], [32 x i8], [128 x i8], i8* }
%struct.acpi_device_id = type { [9 x i8], i32, i32, i32 }
%struct.driver_private = type opaque
%struct.i2c_device_id = type { [20 x i8], i32 }
%struct.i2c_board_info = type { [20 x i8], i16, i16, i8*, %struct.dev_archdata*, %struct.device_node*, %struct.fwnode_handle*, %struct.property_entry*, %struct.resource*, i32, i32 }
%struct.property_entry = type { i8*, i32, i8, i8, %struct.lockref }
%struct.resource = type { i32, i32, i8*, i32, i32, %struct.resource*, %struct.resource*, %struct.resource* }
%struct.list_head = type { %struct.list_head*, %struct.list_head* }
%struct.device_attribute = type { %struct.attribute, i32 (%struct.device*, %struct.device_attribute*, i8*)*, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* }
%struct.kmem_cache = type opaque
%struct.modversion_info = type { i32, [60 x i8] }
%struct.regulator = type opaque
%struct.input_dev = type { i8*, i8*, i8*, %struct.input_id, [1 x i32], [1 x i32], [24 x i32], [1 x i32], [2 x i32], [1 x i32], [1 x i32], [1 x i32], [4 x i32], [1 x i32], i32, i32, i32, i8*, i32 (%struct.input_dev*, %struct.input_keymap_entry*, i32*)*, i32 (%struct.input_dev*, %struct.input_keymap_entry*)*, %struct.ff_device*, i32, %struct.timer_list, [2 x i32], %struct.input_mt*, %struct.input_absinfo*, [24 x i32], [1 x i32], [1 x i32], [1 x i32], i32 (%struct.input_dev*)*, void (%struct.input_dev*)*, i32 (%struct.input_dev*, %struct.file*)*, i32 (%struct.input_dev*, i32, i32, i32)*, %struct.input_handle*, %struct.spinlock, %struct.mutex, i32, i8, %struct.device, %struct.list_head, %struct.list_head, i32, i32, %struct.input_value*, i8 }
%struct.input_id = type { i16, i16, i16, i16 }
%struct.input_keymap_entry = type { i8, i8, i16, i32, [32 x i8] }
%struct.ff_device = type { i32 (%struct.input_dev*, %struct.ff_effect*, %struct.ff_effect*)*, i32 (%struct.input_dev*, i32)*, i32 (%struct.input_dev*, i32, i32)*, void (%struct.input_dev*, i16)*, void (%struct.input_dev*, i16)*, void (%struct.ff_device*)*, i8*, [4 x i32], %struct.mutex, i32, %struct.ff_effect*, [0 x %struct.file*] }
%struct.ff_effect = type { i16, i16, i16, %struct.ff_trigger, %struct.ff_trigger, %union.anon.53 }
%struct.ff_trigger = type { i16, i16 }
%union.anon.53 = type { %struct.ff_periodic_effect }
%struct.ff_periodic_effect = type { i16, i16, i16, i16, i16, %struct.input_id, i32, i16* }
%struct.input_mt = type opaque
%struct.input_absinfo = type { i32, i32, i32, i32, i32, i32 }
%struct.input_handle = type { i8*, i32, i8*, %struct.input_dev*, %struct.input_handler*, %struct.list_head, %struct.list_head }
%struct.input_handler = type { i8*, void (%struct.input_handle*, i32, i32, i32)*, void (%struct.input_handle*, %struct.input_value*, i32)*, i1 (%struct.input_handle*, i32, i32, i32)*, i1 (%struct.input_handler*, %struct.input_dev*)*, i32 (%struct.input_handler*, %struct.input_dev*, %struct.input_device_id*)*, void (%struct.input_handle*)*, void (%struct.input_handle*)*, i8, i32, i8*, %struct.input_device_id*, %struct.list_head, %struct.list_head }
%struct.input_device_id = type { i32, i16, i16, i16, i16, [1 x i32], [24 x i32], [1 x i32], [2 x i32], [1 x i32], [1 x i32], [1 x i32], [4 x i32], [1 x i32], [1 x i32], i32 }
%struct.input_value = type { i16, i16, i32 }
%struct.isl29023_data = type { %struct.i2c_client*, %struct.mutex, %struct.input_dev*, %struct.work_struct, %struct.workqueue_struct*, [32 x i8], [8 x i8], i8, i8, i16 }

@llvm.used = appending global [10 x i8*] [i8* getelementptr inbounds ([37 x i8], [37 x i8]* @__UNIQUE_ID_author8, i32 0, i32 0), i8* getelementptr inbounds ([49 x i8], [49 x i8]* @__UNIQUE_ID_description9, i32 0, i32 0), i8* getelementptr inbounds ([12 x i8], [12 x i8]* @__UNIQUE_ID_license10, i32 0, i32 0), i8* getelementptr inbounds ([12 x i8], [12 x i8]* @__UNIQUE_ID_version11, i32 0, i32 0), i8* getelementptr inbounds ([19 x i8], [19 x i8]* @__UNIQUE_ID_alias10, i32 0, i32 0), i8* getelementptr inbounds ([18 x i8], [18 x i8]* @__UNIQUE_ID_name9, i32 0, i32 0), i8* getelementptr inbounds ([35 x i8], [35 x i8]* @__UNIQUE_ID_srcversion11, i32 0, i32 0), i8* getelementptr inbounds ([64 x i8], [64 x i8]* @__UNIQUE_ID_vermagic8, i32 0, i32 0), i8* bitcast ([38 x %struct.modversion_info]* @____versions to i8*), i8* getelementptr inbounds ([9 x i8], [9 x i8]* @__module_depends, i32 0, i32 0)], section "llvm.metadata"
@__UNIQUE_ID_author8 = internal constant [37 x i8] c"author=Freescale Semiconductor, Inc.\00", section ".modinfo", align 1, !dbg !0
@__UNIQUE_ID_description9 = internal constant [49 x i8] c"description=ISL29023 ambient light sensor driver\00", section ".modinfo", align 1, !dbg !4514
@__UNIQUE_ID_license10 = internal constant [12 x i8] c"license=GPL\00", section ".modinfo", align 1, !dbg !4519
@__UNIQUE_ID_version11 = internal constant [12 x i8] c"version=1.0\00", section ".modinfo", align 1, !dbg !4524
@isl29023_driver = internal global %struct.i2c_driver { i32 0, i32 (%struct.i2c_adapter*)* null, i32 (%struct.i2c_client*, %struct.i2c_device_id*)* @isl29023_probe, i32 (%struct.i2c_client*)* @isl29023_remove, i32 (%struct.i2c_client*)* null, void (%struct.i2c_client*)* null, void (%struct.i2c_client*, i32, i32)* null, i32 (%struct.i2c_client*, i32, i8*)* null, %struct.device_driver { i8* getelementptr inbounds ([9 x i8], [9 x i8]* @.str, i32 0, i32 0), %struct.bus_type* null, %struct.module* @__this_module, i8* null, i8 0, i32 0, %struct.of_device_id* null, %struct.acpi_device_id* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, void (%struct.device*)* null, i32 (%struct.device*, [1 x i32])* null, i32 (%struct.device*)* null, %struct.attribute_group** null, %struct.dev_pm_ops* @isl29023_pm_ops, %struct.driver_private* null }, %struct.i2c_device_id* getelementptr inbounds ([2 x %struct.i2c_device_id], [2 x %struct.i2c_device_id]* @isl29023_id, i32 0, i32 0), i32 (%struct.i2c_client*, %struct.i2c_board_info*)* null, i16* null, %struct.list_head zeroinitializer, i8 0 }, align 4, !dbg !4529
@.str = private unnamed_addr constant [9 x i8] c"isl29023\00", align 1
@isl29023_pm_ops = internal constant %struct.dev_pm_ops { i32 (%struct.device*)* null, void (%struct.device*)* null, i32 (%struct.device*)* @isl29023_suspend, i32 (%struct.device*)* @isl29023_resume, i32 (%struct.device*)* @isl29023_suspend, i32 (%struct.device*)* @isl29023_resume, i32 (%struct.device*)* @isl29023_suspend, i32 (%struct.device*)* @isl29023_resume, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null }, align 4, !dbg !4595
@isl29023_id = internal constant [2 x %struct.i2c_device_id] [%struct.i2c_device_id { [20 x i8] c"isl29023\00\00\00\00\00\00\00\00\00\00\00\00", i32 0 }, %struct.i2c_device_id zeroinitializer], align 4, !dbg !4526
@isl29023_attr_group = internal constant %struct.attribute_group { i8* null, i16 (%struct.kobject*, %struct.attribute*, i32)* null, i16 (%struct.kobject*, %struct.bin_attribute*, i32)* null, %struct.attribute** getelementptr inbounds ([12 x %struct.attribute*], [12 x %struct.attribute*]* @isl29023_attributes, i32 0, i32 0), %struct.bin_attribute** null }, align 4, !dbg !4554
@isl29023_attributes = internal global [12 x %struct.attribute*] [%struct.attribute* getelementptr inbounds (%struct.device_attribute, %struct.device_attribute* @dev_attr_int_persists, i32 0, i32 0), %struct.attribute* getelementptr inbounds (%struct.device_attribute, %struct.device_attribute* @dev_attr_range, i32 0, i32 0), %struct.attribute* getelementptr inbounds (%struct.device_attribute, %struct.device_attribute* @dev_attr_resolution, i32 0, i32 0), %struct.attribute* getelementptr inbounds (%struct.device_attribute, %struct.device_attribute* @dev_attr_mode, i32 0, i32 0), %struct.attribute* getelementptr inbounds (%struct.device_attribute, %struct.device_attribute* @dev_attr_power_state, i32 0, i32 0), %struct.attribute* getelementptr inbounds (%struct.device_attribute, %struct.device_attribute* @dev_attr_lux, i32 0, i32 0), %struct.attribute* getelementptr inbounds (%struct.device_attribute, %struct.device_attribute* @dev_attr_int_lt_lux, i32 0, i32 0), %struct.attribute* getelementptr inbounds (%struct.device_attribute, %struct.device_attribute* @dev_attr_int_ht_lux, i32 0, i32 0), %struct.attribute* getelementptr inbounds (%struct.device_attribute, %struct.device_attribute* @dev_attr_int_lt, i32 0, i32 0), %struct.attribute* getelementptr inbounds (%struct.device_attribute, %struct.device_attribute* @dev_attr_int_ht, i32 0, i32 0), %struct.attribute* getelementptr inbounds (%struct.device_attribute, %struct.device_attribute* @dev_attr_int_flag, i32 0, i32 0), %struct.attribute* null], align 4, !dbg !4556
@dev_attr_int_persists = internal global %struct.device_attribute { %struct.attribute { i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.12, i32 0, i32 0), i16 420 }, i32 (%struct.device*, %struct.device_attribute*, i8*)* @isl29023_show_int_persists, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* @isl29023_store_int_persists }, align 4, !dbg !4559
@dev_attr_range = internal global %struct.device_attribute { %struct.attribute { i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str.14, i32 0, i32 0), i16 420 }, i32 (%struct.device*, %struct.device_attribute*, i8*)* @isl29023_show_range, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* @isl29023_store_range }, align 4, !dbg !4573
@dev_attr_resolution = internal global %struct.device_attribute { %struct.attribute { i8* getelementptr inbounds ([11 x i8], [11 x i8]* @.str.15, i32 0, i32 0), i16 420 }, i32 (%struct.device*, %struct.device_attribute*, i8*)* @isl29023_show_resolution, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* @isl29023_store_resolution }, align 4, !dbg !4575
@dev_attr_mode = internal global %struct.device_attribute { %struct.attribute { i8* getelementptr inbounds ([5 x i8], [5 x i8]* @.str.17, i32 0, i32 0), i16 420 }, i32 (%struct.device*, %struct.device_attribute*, i8*)* @isl29023_show_mode, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* @isl29023_store_mode }, align 4, !dbg !4577
@dev_attr_power_state = internal global %struct.device_attribute { %struct.attribute { i8* getelementptr inbounds ([12 x i8], [12 x i8]* @.str.18, i32 0, i32 0), i16 420 }, i32 (%struct.device*, %struct.device_attribute*, i8*)* @isl29023_show_power_state, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* @isl29023_store_power_state }, align 4, !dbg !4579
@dev_attr_lux = internal global %struct.device_attribute { %struct.attribute { i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.19, i32 0, i32 0), i16 292 }, i32 (%struct.device*, %struct.device_attribute*, i8*)* @isl29023_show_lux, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* null }, align 4, !dbg !4581
@dev_attr_int_lt_lux = internal global %struct.device_attribute { %struct.attribute { i8* getelementptr inbounds ([11 x i8], [11 x i8]* @.str.20, i32 0, i32 0), i16 420 }, i32 (%struct.device*, %struct.device_attribute*, i8*)* @isl29023_show_int_lt_lux, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* @isl29023_store_int_lt_lux }, align 4, !dbg !4583
@dev_attr_int_ht_lux = internal global %struct.device_attribute { %struct.attribute { i8* getelementptr inbounds ([11 x i8], [11 x i8]* @.str.21, i32 0, i32 0), i16 420 }, i32 (%struct.device*, %struct.device_attribute*, i8*)* @isl29023_show_int_ht_lux, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* @isl29023_store_int_ht_lux }, align 4, !dbg !4585
@dev_attr_int_lt = internal global %struct.device_attribute { %struct.attribute { i8* getelementptr inbounds ([7 x i8], [7 x i8]* @.str.22, i32 0, i32 0), i16 420 }, i32 (%struct.device*, %struct.device_attribute*, i8*)* @isl29023_show_int_lt, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* @isl29023_store_int_lt }, align 4, !dbg !4587
@dev_attr_int_ht = internal global %struct.device_attribute { %struct.attribute { i8* getelementptr inbounds ([7 x i8], [7 x i8]* @.str.23, i32 0, i32 0), i16 420 }, i32 (%struct.device*, %struct.device_attribute*, i8*)* @isl29023_show_int_ht, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* @isl29023_store_int_ht }, align 4, !dbg !4589
@dev_attr_int_flag = internal global %struct.device_attribute { %struct.attribute { i8* getelementptr inbounds ([9 x i8], [9 x i8]* @.str.24, i32 0, i32 0), i16 420 }, i32 (%struct.device*, %struct.device_attribute*, i8*)* @isl29023_show_int_flag, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* @isl29023_store_int_flag }, align 4, !dbg !4591
@.str.24 = private unnamed_addr constant [9 x i8] c"int_flag\00", align 1
@.str.13 = private unnamed_addr constant [4 x i8] c"%i\0A\00", align 1
@.str.23 = private unnamed_addr constant [7 x i8] c"int_ht\00", align 1
@.str.22 = private unnamed_addr constant [7 x i8] c"int_lt\00", align 1
@.str.21 = private unnamed_addr constant [11 x i8] c"int_ht_lux\00", align 1
@gain_range = internal unnamed_addr constant [4 x i32] [i32 1000, i32 4000, i32 16000, i32 64000], align 4, !dbg !4593
@.str.16 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1
@.str.20 = private unnamed_addr constant [11 x i8] c"int_lt_lux\00", align 1
@.str.19 = private unnamed_addr constant [4 x i8] c"lux\00", align 1
@.str.18 = private unnamed_addr constant [12 x i8] c"power_state\00", align 1
@.str.17 = private unnamed_addr constant [5 x i8] c"mode\00", align 1
@.str.15 = private unnamed_addr constant [11 x i8] c"resolution\00", align 1
@.str.14 = private unnamed_addr constant [6 x i8] c"range\00", align 1
@.str.12 = private unnamed_addr constant [13 x i8] c"int_persists\00", align 1
@.str.1 = private unnamed_addr constant [4 x i8] c"vdd\00", align 1
@.str.2 = private unnamed_addr constant [23 x i8] c"vdd set voltage error\0A\00", align 1
@.str.3 = private unnamed_addr constant [5 x i8] c"rext\00", align 1
@.str.4 = private unnamed_addr constant [17 x i8] c"shared-interrupt\00", align 1
@kmalloc_caches = external dso_local local_unnamed_addr global [14 x %struct.kmem_cache*], align 4
@.str.5 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6 = private unnamed_addr constant [12 x i8] c"&data->lock\00", align 1
@isl29023_probe.__key = internal global %struct.lock_class_key zeroinitializer, align 1, !dbg !4531
@.str.7 = private unnamed_addr constant [22 x i8] c"isl29023 light sensor\00", align 1
@.str.8 = private unnamed_addr constant [28 x i8] c"failed to register irq %d!\0A\00", align 1
@.str.9 = private unnamed_addr constant [27 x i8] c"couldn't create workqueue\0A\00", align 1
@.str.10 = private unnamed_addr constant [27 x i8] c"driver version %s enabled\0A\00", align 1
@.str.11 = private unnamed_addr constant [4 x i8] c"1.0\00", align 1
@__this_module = dso_local global %struct.module { i32 0, %struct.list_head zeroinitializer, [60 x i8] c"isl29023_drv\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", %struct.module_kobject zeroinitializer, %struct.module_attribute* null, i8* null, i8* null, %struct.kobject* null, %struct.kernel_symbol* null, i32* null, i32 0, %struct.mutex zeroinitializer, %struct.kernel_param* null, i32 0, i32 0, %struct.kernel_symbol* null, i32* null, i8 0, %struct.kernel_symbol* null, i32* null, i32 0, i32 0, %struct.exception_table_entry* null, i32 ()* @init_module, [36 x i8] undef, %struct.module_layout zeroinitializer, %struct.module_layout zeroinitializer, %struct.mod_arch_specific zeroinitializer, i32 0, i32 0, %struct.list_head zeroinitializer, %struct.bug_entry* null, %struct.mod_kallsyms* null, %struct.mod_kallsyms zeroinitializer, %struct.module_sect_attrs* null, %struct.module_notes_attrs* null, i8* null, i8* null, i32 0, %struct.list_head zeroinitializer, %struct.list_head zeroinitializer, void ()* @cleanup_module, %union.anon.2 zeroinitializer, [52 x i8] undef }, section ".gnu.linkonce.this_module", align 64, !dbg !4600
@__UNIQUE_ID_alias10 = internal constant [19 x i8] c"alias=i2c:isl29023\00", section ".modinfo", align 1, !dbg !4628
@__UNIQUE_ID_name9 = internal constant [18 x i8] c"name=isl29023_drv\00", section ".modinfo", align 1, !dbg !4610
@__UNIQUE_ID_srcversion11 = internal constant [35 x i8] c"srcversion=1834CEF917E199B380D31D3\00", section ".modinfo", align 1, !dbg !4633
@__UNIQUE_ID_vermagic8 = internal constant [64 x i8] c"vermagic=4.14.98 SMP preempt mod_unload modversions ARMv7 p2v8 \00", section ".modinfo", align 1, !dbg !4606
@____versions = internal constant [38 x %struct.modversion_info] [%struct.modversion_info { i32 0, [60 x i8] c"kmalloc_caches\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"msleep\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"i2c_smbus_read_byte_data\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"__alloc_workqueue_key\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"i2c_del_driver\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"i2c_smbus_write_byte_data\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"cancel_work_sync\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"mutex_unlock\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"sprintf\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"sysfs_remove_group\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"input_set_abs_params\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"input_event\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"__aeabi_uidiv\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"dev_err\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"__mutex_init\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"sysfs_create_group\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"of_find_property\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"mutex_lock\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"destroy_workqueue\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"irq_get_irq_data\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"request_threaded_irq\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"__aeabi_idiv\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"i2c_register_driver\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"_dev_info\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"kmem_cache_alloc\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"devm_regulator_get\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"input_register_device\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"_kstrtoul\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"input_free_device\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"kfree\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"input_unregister_device\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"__aeabi_unwind_cpp_pr0\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"queue_work_on\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"snprintf\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"of_property_read_variable_u32_array\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"free_irq\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"regulator_enable\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"input_allocate_device\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }], section "__versions", align 4, !dbg !4615
@__module_depends = internal constant [9 x i8] c"depends=\00", section ".modinfo", align 1, !dbg !4625

@__mod_i2c__isl29023_id_device_table = dso_local alias [2 x %struct.i2c_device_id], [2 x %struct.i2c_device_id]* @isl29023_id

; Function Attrs: nounwind uwtable
define dso_local arm_aapcscc i32 @init_module() #0 section ".init.text" !dbg !5150 {
  %1 = call arm_aapcscc i32 @i2c_register_driver(%struct.module* nonnull @__this_module, %struct.i2c_driver* nonnull @isl29023_driver) #7, !dbg !5151
  ret i32 %1, !dbg !5152
}

declare !dbg !203 dso_local arm_aapcscc i32 @i2c_register_driver(%struct.module*, %struct.i2c_driver*) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_probe(%struct.i2c_client* %0, %struct.i2c_device_id* nocapture readnone %1) #0 !dbg !4533 {
  %3 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !4535, metadata !DIExpression()), !dbg !5153
  call void @llvm.dbg.value(metadata %struct.i2c_device_id* %1, metadata !4536, metadata !DIExpression()), !dbg !5153
  %4 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, !dbg !5154
  call void @llvm.dbg.value(metadata i8* undef, metadata !4538, metadata !DIExpression()), !dbg !5155
  %5 = bitcast %struct.device* %4 to i8**, !dbg !5154
  %6 = load i8*, i8** %5, align 8, !dbg !5154
  call void @llvm.dbg.value(metadata i8* %6, metadata !4538, metadata !DIExpression()), !dbg !5155
  %7 = getelementptr i8, i8* %6, i32 -64, !dbg !5154
  %8 = bitcast i8* %7 to %struct.i2c_adapter*, !dbg !5154
  call void @llvm.dbg.value(metadata %struct.i2c_adapter* %8, metadata !4537, metadata !DIExpression()), !dbg !5153
  call void @llvm.dbg.value(metadata i32 0, metadata !4544, metadata !DIExpression()), !dbg !5153
  call void @llvm.dbg.value(metadata %struct.regulator* null, metadata !4545, metadata !DIExpression()), !dbg !5153
  %9 = bitcast i32* %3 to i8*, !dbg !5156
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %9) #8, !dbg !5156
  call void @llvm.dbg.value(metadata i32 0, metadata !4546, metadata !DIExpression()), !dbg !5153
  store i32 0, i32* %3, align 4, !dbg !5157
  %10 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 23, !dbg !5158
  %11 = load %struct.device_node*, %struct.device_node** %10, align 4, !dbg !5158
  call void @llvm.dbg.value(metadata %struct.device_node* %11, metadata !4547, metadata !DIExpression()), !dbg !5153
  %12 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 5, !dbg !5159
  %13 = load i32, i32* %12, align 8, !dbg !5159
  %14 = call arm_aapcscc %struct.irq_data* @irq_get_irq_data(i32 %13) #7, !dbg !5160
  call void @llvm.dbg.value(metadata %struct.irq_data* %14, metadata !4548, metadata !DIExpression()), !dbg !5153
  %15 = call arm_aapcscc %struct.regulator* @devm_regulator_get(%struct.device* %4, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.1, i32 0, i32 0)) #7, !dbg !5161
  call void @llvm.dbg.value(metadata %struct.regulator* %15, metadata !4545, metadata !DIExpression()), !dbg !5153
  call void @llvm.dbg.value(metadata %struct.regulator* %15, metadata !5162, metadata !DIExpression()), !dbg !5168
  %16 = icmp ugt %struct.regulator* %15, inttoptr (i32 -4096 to %struct.regulator*), !dbg !5171
  br i1 %16, label %21, label %17, !dbg !5172

17:                                               ; preds = %2
  %18 = call arm_aapcscc i32 @regulator_enable(%struct.regulator* %15) #7, !dbg !5173
  call void @llvm.dbg.value(metadata i32 %18, metadata !4544, metadata !DIExpression()), !dbg !5153
  %19 = icmp eq i32 %18, 0, !dbg !5175
  br i1 %19, label %21, label %20, !dbg !5177

20:                                               ; preds = %17
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %4, i8* getelementptr inbounds ([23 x i8], [23 x i8]* @.str.2, i32 0, i32 0)) #7, !dbg !5178
  br label %124, !dbg !5180

21:                                               ; preds = %17, %2
  call void @llvm.dbg.value(metadata i32* %3, metadata !4546, metadata !DIExpression(DW_OP_deref)), !dbg !5153
  call void @llvm.dbg.value(metadata %struct.device_node* %11, metadata !5181, metadata !DIExpression()) #8, !dbg !5188
  call void @llvm.dbg.value(metadata i8* getelementptr inbounds ([5 x i8], [5 x i8]* @.str.3, i32 0, i32 0), metadata !5186, metadata !DIExpression()) #8, !dbg !5188
  call void @llvm.dbg.value(metadata i32* %3, metadata !5187, metadata !DIExpression()) #8, !dbg !5188
  call void @llvm.dbg.value(metadata %struct.device_node* %11, metadata !5190, metadata !DIExpression()) #8, !dbg !5199
  call void @llvm.dbg.value(metadata i8* getelementptr inbounds ([5 x i8], [5 x i8]* @.str.3, i32 0, i32 0), metadata !5195, metadata !DIExpression()) #8, !dbg !5199
  call void @llvm.dbg.value(metadata i32* %3, metadata !5196, metadata !DIExpression()) #8, !dbg !5199
  call void @llvm.dbg.value(metadata i32 1, metadata !5197, metadata !DIExpression()) #8, !dbg !5199
  %22 = call arm_aapcscc i32 @of_property_read_variable_u32_array(%struct.device_node* %11, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @.str.3, i32 0, i32 0), i32* nonnull %3, i32 1, i32 0) #7, !dbg !5201
  call void @llvm.dbg.value(metadata i32 %22, metadata !5198, metadata !DIExpression()) #8, !dbg !5199
  %23 = icmp slt i32 %22, 0, !dbg !5202
  call void @llvm.dbg.value(metadata i32 undef, metadata !4544, metadata !DIExpression()), !dbg !5153
  %24 = load i32, i32* %3, align 4, !dbg !5204
  call void @llvm.dbg.value(metadata i32 %24, metadata !4546, metadata !DIExpression()), !dbg !5153
  %25 = icmp eq i32 %24, 0, !dbg !5206
  %26 = or i1 %23, %25, !dbg !5207
  br i1 %26, label %27, label %28, !dbg !5207

27:                                               ; preds = %21
  call void @llvm.dbg.value(metadata i32 499, metadata !4546, metadata !DIExpression()), !dbg !5153
  store i32 499, i32* %3, align 4, !dbg !5208
  br label %28, !dbg !5209

28:                                               ; preds = %21, %27
  call void @llvm.dbg.value(metadata %struct.device_node* %11, metadata !5210, metadata !DIExpression()) #8, !dbg !5217
  call void @llvm.dbg.value(metadata i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str.4, i32 0, i32 0), metadata !5215, metadata !DIExpression()) #8, !dbg !5217
  %29 = call arm_aapcscc %struct.property* @of_find_property(%struct.device_node* %11, i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str.4, i32 0, i32 0), i32* null) #7, !dbg !5219
  call void @llvm.dbg.value(metadata %struct.property* %29, metadata !5216, metadata !DIExpression()) #8, !dbg !5217
  %30 = icmp eq %struct.property* %29, null, !dbg !5220
  call void @llvm.dbg.value(metadata i1 %30, metadata !4550, metadata !DIExpression()), !dbg !5153
  call void @llvm.dbg.value(metadata %struct.i2c_adapter* %8, metadata !5221, metadata !DIExpression()) #8, !dbg !5227
  call void @llvm.dbg.value(metadata i32 393216, metadata !5226, metadata !DIExpression()) #8, !dbg !5227
  call void @llvm.dbg.value(metadata %struct.i2c_adapter* %8, metadata !5230, metadata !DIExpression()) #8, !dbg !5233
  %31 = getelementptr i8, i8* %6, i32 -56, !dbg !5235
  %32 = bitcast i8* %31 to %struct.i2c_algorithm**, !dbg !5235
  %33 = load %struct.i2c_algorithm*, %struct.i2c_algorithm** %32, align 8, !dbg !5235
  %34 = getelementptr inbounds %struct.i2c_algorithm, %struct.i2c_algorithm* %33, i32 0, i32 2, !dbg !5236
  %35 = load i32 (%struct.i2c_adapter*)*, i32 (%struct.i2c_adapter*)** %34, align 4, !dbg !5236
  %36 = call arm_aapcscc i32 %35(%struct.i2c_adapter* %8) #8, !dbg !5237
  %37 = and i32 %36, 393216, !dbg !5238
  %38 = icmp eq i32 %37, 393216, !dbg !5239
  br i1 %38, label %39, label %124, !dbg !5240

39:                                               ; preds = %28
  call void @llvm.dbg.value(metadata i32 92, metadata !5241, metadata !DIExpression()) #8, !dbg !5247
  call void @llvm.dbg.value(metadata i32 20971712, metadata !5246, metadata !DIExpression()) #8, !dbg !5247
  call void @llvm.dbg.value(metadata i32 92, metadata !5249, metadata !DIExpression()) #8, !dbg !5258
  call void @llvm.dbg.value(metadata i32 21004480, metadata !5252, metadata !DIExpression()) #8, !dbg !5258
  call void @llvm.dbg.value(metadata i32 7, metadata !5253, metadata !DIExpression()) #8, !dbg !5260
  %40 = load %struct.kmem_cache*, %struct.kmem_cache** getelementptr inbounds ([14 x %struct.kmem_cache*], [14 x %struct.kmem_cache*]* @kmalloc_caches, i32 0, i32 7), align 4, !dbg !5261
  call void @llvm.dbg.value(metadata %struct.kmem_cache* %40, metadata !5262, metadata !DIExpression()) #8, !dbg !5270
  call void @llvm.dbg.value(metadata i32 21004480, metadata !5267, metadata !DIExpression()) #8, !dbg !5270
  call void @llvm.dbg.value(metadata i32 92, metadata !5268, metadata !DIExpression()) #8, !dbg !5270
  %41 = call arm_aapcscc noalias i8* @kmem_cache_alloc(%struct.kmem_cache* %40, i32 21004480) #7, !dbg !5272
  call void @llvm.dbg.value(metadata i8* %41, metadata !5269, metadata !DIExpression()) #8, !dbg !5270
  call void @llvm.dbg.value(metadata i8* %41, metadata !4542, metadata !DIExpression()), !dbg !5153
  %42 = icmp eq i8* %41, null, !dbg !5273
  br i1 %42, label %124, label %43, !dbg !5275

43:                                               ; preds = %39
  %44 = bitcast i8* %41 to %struct.i2c_client**, !dbg !5276
  store %struct.i2c_client* %0, %struct.i2c_client** %44, align 4, !dbg !5277
  %45 = load i32, i32* %3, align 4, !dbg !5278
  call void @llvm.dbg.value(metadata i32 %45, metadata !4546, metadata !DIExpression()), !dbg !5153
  %46 = trunc i32 %45 to i16, !dbg !5279
  %47 = getelementptr inbounds i8, i8* %41, i32 90, !dbg !5280
  %48 = bitcast i8* %47 to i16*, !dbg !5280
  store i16 %46, i16* %48, align 2, !dbg !5281
  %49 = getelementptr inbounds i8, i8* %41, i32 48, !dbg !5282
  call void @llvm.dbg.value(metadata %struct.device* %4, metadata !5283, metadata !DIExpression()), !dbg !5288
  %50 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 3, !dbg !5290
  %51 = load i8*, i8** %50, align 4, !dbg !5290
  %52 = icmp eq i8* %51, null, !dbg !5292
  br i1 %52, label %53, label %56, !dbg !5293

53:                                               ; preds = %43
  call void @llvm.dbg.value(metadata %struct.device* %4, metadata !5294, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !5301
  %54 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 2, i32 0, !dbg !5303
  %55 = load i8*, i8** %54, align 4, !dbg !5303
  br label %56, !dbg !5304

56:                                               ; preds = %43, %53
  %57 = phi i8* [ %55, %53 ], [ %51, %43 ], !dbg !5288
  %58 = call arm_aapcscc i32 (i8*, i32, i8*, ...) @snprintf(i8* %49, i32 32, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @.str.5, i32 0, i32 0), i8* %57) #9, !dbg !5305
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5306, metadata !DIExpression()), !dbg !5312
  call void @llvm.dbg.value(metadata i8* %41, metadata !5311, metadata !DIExpression()), !dbg !5312
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5314, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5320
  call void @llvm.dbg.value(metadata i8* %41, metadata !5319, metadata !DIExpression()), !dbg !5320
  %59 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 9, !dbg !5322
  store i8* %41, i8** %59, align 4, !dbg !5323
  %60 = getelementptr inbounds i8, i8* %41, i32 4, !dbg !5324
  %61 = bitcast i8* %60 to %struct.mutex*, !dbg !5324
  call arm_aapcscc void @__mutex_init(%struct.mutex* %61, i8* getelementptr inbounds ([12 x i8], [12 x i8]* @.str.6, i32 0, i32 0), %struct.lock_class_key* nonnull @isl29023_probe.__key) #7, !dbg !5324
  %62 = call arm_aapcscc i32 @isl29023_init_client(%struct.i2c_client* %0) #9, !dbg !5326
  call void @llvm.dbg.value(metadata i32 %62, metadata !4544, metadata !DIExpression()), !dbg !5153
  %63 = icmp eq i32 %62, 0, !dbg !5327
  br i1 %63, label %64, label %122, !dbg !5329

64:                                               ; preds = %56
  %65 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 2, !dbg !5330
  %66 = call arm_aapcscc i32 @sysfs_create_group(%struct.kobject* %65, %struct.attribute_group* nonnull @isl29023_attr_group) #7, !dbg !5331
  call void @llvm.dbg.value(metadata i32 %66, metadata !4544, metadata !DIExpression()), !dbg !5153
  %67 = icmp eq i32 %66, 0, !dbg !5332
  br i1 %67, label %68, label %122, !dbg !5334

68:                                               ; preds = %64
  %69 = call arm_aapcscc %struct.input_dev* @input_allocate_device() #7, !dbg !5335
  call void @llvm.dbg.value(metadata %struct.input_dev* %69, metadata !4543, metadata !DIExpression()), !dbg !5153
  %70 = icmp eq %struct.input_dev* %69, null, !dbg !5336
  br i1 %70, label %122, label %71, !dbg !5338

71:                                               ; preds = %68
  %72 = getelementptr inbounds i8, i8* %41, i32 24, !dbg !5339
  %73 = bitcast i8* %72 to %struct.input_dev**, !dbg !5339
  store %struct.input_dev* %69, %struct.input_dev** %73, align 4, !dbg !5340
  %74 = getelementptr inbounds %struct.input_dev, %struct.input_dev* %69, i32 0, i32 0, !dbg !5341
  store i8* getelementptr inbounds ([22 x i8], [22 x i8]* @.str.7, i32 0, i32 0), i8** %74, align 8, !dbg !5342
  %75 = getelementptr inbounds %struct.input_dev, %struct.input_dev* %69, i32 0, i32 3, i32 0, !dbg !5343
  store i16 24, i16* %75, align 4, !dbg !5344
  %76 = getelementptr inbounds %struct.input_dev, %struct.input_dev* %69, i32 0, i32 1, !dbg !5345
  store i8* %49, i8** %76, align 4, !dbg !5346
  %77 = getelementptr inbounds %struct.input_dev, %struct.input_dev* %69, i32 0, i32 5, i32 0, !dbg !5347
  call void @llvm.dbg.value(metadata i32 3, metadata !5348, metadata !DIExpression()), !dbg !5359
  call void @llvm.dbg.value(metadata i32* %77, metadata !5356, metadata !DIExpression()), !dbg !5359
  call void @llvm.dbg.value(metadata i32 8, metadata !5357, metadata !DIExpression()), !dbg !5359
  call void @llvm.dbg.value(metadata i32* %77, metadata !5358, metadata !DIExpression()), !dbg !5359
  %78 = load i32, i32* %77, align 4, !dbg !5361
  %79 = or i32 %78, 8, !dbg !5361
  store i32 %79, i32* %77, align 4, !dbg !5361
  %80 = load i16, i16* %48, align 2, !dbg !5362
  %81 = zext i16 %80 to i32, !dbg !5363
  %82 = udiv i32 7984000, %81, !dbg !5364
  call arm_aapcscc void @input_set_abs_params(%struct.input_dev* nonnull %69, i32 40, i32 0, i32 %82, i32 0, i32 0) #7, !dbg !5365
  %83 = call arm_aapcscc i32 @input_register_device(%struct.input_dev* nonnull %69) #7, !dbg !5366
  call void @llvm.dbg.value(metadata i32 %83, metadata !4544, metadata !DIExpression()), !dbg !5153
  %84 = icmp eq i32 %83, 0, !dbg !5367
  br i1 %84, label %85, label %120, !dbg !5369

85:                                               ; preds = %71
  call void @llvm.dbg.value(metadata %struct.irq_data* %14, metadata !5370, metadata !DIExpression()), !dbg !5375
  %86 = getelementptr inbounds %struct.irq_data, %struct.irq_data* %14, i32 0, i32 3, !dbg !5377
  %87 = load %struct.irq_common_data*, %struct.irq_common_data** %86, align 4, !dbg !5377
  %88 = getelementptr inbounds %struct.irq_common_data, %struct.irq_common_data* %87, i32 0, i32 0, !dbg !5377
  %89 = load i32, i32* %88, align 4, !dbg !5377
  %90 = and i32 %89, 15, !dbg !5378
  call void @llvm.dbg.value(metadata i32 %90, metadata !4549, metadata !DIExpression()), !dbg !5153
  call void @llvm.dbg.value(metadata i32 %90, metadata !4549, metadata !DIExpression(DW_OP_constu, 8192, DW_OP_or, DW_OP_stack_value)), !dbg !5153
  %91 = select i1 %30, i32 8192, i32 8320, !dbg !5379
  %92 = or i32 %90, %91, !dbg !5379
  call void @llvm.dbg.value(metadata i32 %92, metadata !4549, metadata !DIExpression()), !dbg !5153
  %93 = load i32, i32* %12, align 8, !dbg !5380
  %94 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 7, !dbg !5381
  %95 = load %struct.device_driver*, %struct.device_driver** %94, align 4, !dbg !5381
  %96 = getelementptr inbounds %struct.device_driver, %struct.device_driver* %95, i32 0, i32 0, !dbg !5382
  %97 = load i8*, i8** %96, align 4, !dbg !5382
  %98 = call arm_aapcscc i32 @request_threaded_irq(i32 %93, i32 (i32, i8*)* null, i32 (i32, i8*)* nonnull @isl29023_irq_handler, i32 %92, i8* %97, i8* nonnull %41) #7, !dbg !5383
  call void @llvm.dbg.value(metadata i32 %98, metadata !4544, metadata !DIExpression()), !dbg !5153
  %99 = icmp slt i32 %98, 0, !dbg !5384
  br i1 %99, label %100, label %102, !dbg !5386

100:                                              ; preds = %85
  %101 = load i32, i32* %12, align 8, !dbg !5387
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %4, i8* getelementptr inbounds ([28 x i8], [28 x i8]* @.str.8, i32 0, i32 0), i32 %101) #7, !dbg !5389
  br label %120, !dbg !5390

102:                                              ; preds = %85
  %103 = call arm_aapcscc %struct.workqueue_struct* (i8*, i32, i32, %struct.lock_class_key*, i8*, ...) @__alloc_workqueue_key(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @.str.5, i32 0, i32 0), i32 917514, i32 1, %struct.lock_class_key* null, i8* null, i8* getelementptr inbounds ([9 x i8], [9 x i8]* @.str, i32 0, i32 0)) #7, !dbg !5391
  %104 = getelementptr inbounds i8, i8* %41, i32 44, !dbg !5392
  %105 = bitcast i8* %104 to %struct.workqueue_struct**, !dbg !5392
  store %struct.workqueue_struct* %103, %struct.workqueue_struct** %105, align 4, !dbg !5393
  %106 = getelementptr inbounds i8, i8* %41, i32 28, !dbg !5394
  %107 = bitcast i8* %106 to i32*, !dbg !5394
  store i32 -32, i32* %107, align 4, !dbg !5394
  %108 = getelementptr inbounds i8, i8* %41, i32 32, !dbg !5394
  call void @llvm.dbg.value(metadata i8* %108, metadata !5396, metadata !DIExpression()), !dbg !5409
  %109 = ptrtoint i8* %108 to i32, !dbg !5411
  call void @llvm.dbg.value(metadata i32 %109, metadata !5402, metadata !DIExpression()), !dbg !5412
  call void @llvm.dbg.value(metadata i8* undef, metadata !5413, metadata !DIExpression()), !dbg !5423
  call void @llvm.dbg.value(metadata i32 4, metadata !5422, metadata !DIExpression()), !dbg !5423
  %110 = bitcast i8* %108 to i32*, !dbg !5425
  call void @llvm.dbg.value(metadata i32* %110, metadata !5421, metadata !DIExpression()), !dbg !5423
  store volatile i32 %109, i32* %110, align 4, !dbg !5427
  %111 = getelementptr inbounds i8, i8* %41, i32 36, !dbg !5428
  %112 = bitcast i8* %111 to i8**, !dbg !5429
  store i8* %108, i8** %112, align 4, !dbg !5429
  %113 = getelementptr inbounds i8, i8* %41, i32 40, !dbg !5394
  %114 = bitcast i8* %113 to void (%struct.work_struct*)**, !dbg !5394
  store void (%struct.work_struct*)* @isl29023_work, void (%struct.work_struct*)** %114, align 4, !dbg !5394
  %115 = icmp eq %struct.workqueue_struct* %103, null, !dbg !5430
  br i1 %115, label %116, label %119, !dbg !5432

116:                                              ; preds = %102
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %4, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @.str.9, i32 0, i32 0)) #7, !dbg !5433
  call void @llvm.dbg.value(metadata i32 -12, metadata !4544, metadata !DIExpression()), !dbg !5153
  call void @llvm.dbg.label(metadata !4551), !dbg !5435
  %117 = load i32, i32* %12, align 8, !dbg !5436
  %118 = call arm_aapcscc i8* @free_irq(i32 %117, i8* nonnull %41) #7, !dbg !5437
  br label %120, !dbg !5437

119:                                              ; preds = %102
  call arm_aapcscc void (%struct.device*, i8*, ...) @_dev_info(%struct.device* %4, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @.str.10, i32 0, i32 0), i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.11, i32 0, i32 0)) #7, !dbg !5438
  br label %124, !dbg !5439

120:                                              ; preds = %71, %116, %100
  %121 = phi i32 [ %83, %71 ], [ %98, %100 ], [ -12, %116 ], !dbg !5153
  call void @llvm.dbg.value(metadata i32 %121, metadata !4544, metadata !DIExpression()), !dbg !5153
  call void @llvm.dbg.label(metadata !4552), !dbg !5440
  call arm_aapcscc void @input_free_device(%struct.input_dev* nonnull %69) #7, !dbg !5441
  br label %122, !dbg !5441

122:                                              ; preds = %68, %64, %56, %120
  %123 = phi i32 [ %62, %56 ], [ %66, %64 ], [ %121, %120 ], [ -12, %68 ], !dbg !5153
  call void @llvm.dbg.value(metadata i32 %123, metadata !4544, metadata !DIExpression()), !dbg !5153
  call void @llvm.dbg.label(metadata !4553), !dbg !5442
  call arm_aapcscc void @kfree(i8* nonnull %41) #7, !dbg !5443
  br label %124, !dbg !5444

124:                                              ; preds = %28, %39, %122, %119, %20
  %125 = phi i32 [ %123, %122 ], [ 0, %119 ], [ %18, %20 ], [ -5, %28 ], [ -12, %39 ], !dbg !5153
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %9) #8, !dbg !5445
  ret i32 %125, !dbg !5445
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_remove(%struct.i2c_client* %0) #0 !dbg !5446 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5448, metadata !DIExpression()), !dbg !5450
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5451, metadata !DIExpression()), !dbg !5456
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5463
  %2 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 9, !dbg !5465
  %3 = load i8*, i8** %2, align 4, !dbg !5465
  call void @llvm.dbg.value(metadata i8* %3, metadata !5449, metadata !DIExpression()), !dbg !5450
  %4 = getelementptr inbounds i8, i8* %3, i32 28, !dbg !5466
  %5 = bitcast i8* %4 to %struct.work_struct*, !dbg !5466
  %6 = call arm_aapcscc zeroext i1 @cancel_work_sync(%struct.work_struct* %5) #7, !dbg !5467
  %7 = getelementptr inbounds i8, i8* %3, i32 44, !dbg !5468
  %8 = bitcast i8* %7 to %struct.workqueue_struct**, !dbg !5468
  %9 = load %struct.workqueue_struct*, %struct.workqueue_struct** %8, align 4, !dbg !5468
  call arm_aapcscc void @destroy_workqueue(%struct.workqueue_struct* %9) #7, !dbg !5469
  %10 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 5, !dbg !5470
  %11 = load i32, i32* %10, align 8, !dbg !5470
  %12 = call arm_aapcscc i8* @free_irq(i32 %11, i8* %3) #7, !dbg !5471
  %13 = getelementptr inbounds i8, i8* %3, i32 24, !dbg !5472
  %14 = bitcast i8* %13 to %struct.input_dev**, !dbg !5472
  %15 = load %struct.input_dev*, %struct.input_dev** %14, align 4, !dbg !5472
  call arm_aapcscc void @input_unregister_device(%struct.input_dev* %15) #7, !dbg !5473
  %16 = load %struct.input_dev*, %struct.input_dev** %14, align 4, !dbg !5474
  call arm_aapcscc void @input_free_device(%struct.input_dev* %16) #7, !dbg !5475
  %17 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 2, !dbg !5476
  call arm_aapcscc void @sysfs_remove_group(%struct.kobject* %17, %struct.attribute_group* nonnull @isl29023_attr_group) #7, !dbg !5477
  %18 = call arm_aapcscc i32 @isl29023_set_power_state(%struct.i2c_client* %0, i32 0) #9, !dbg !5478
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5451, metadata !DIExpression()), !dbg !5479
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5481
  %19 = load i8*, i8** %2, align 4, !dbg !5483
  call arm_aapcscc void @kfree(i8* %19) #7, !dbg !5484
  ret i32 0, !dbg !5485
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_suspend(%struct.device* %0) #0 !dbg !5486 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5488, metadata !DIExpression()), !dbg !5495
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5490, metadata !DIExpression()), !dbg !5496
  %2 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !5497
  %3 = bitcast %struct.list_head** %2 to %struct.i2c_client*, !dbg !5497
  call void @llvm.dbg.value(metadata %struct.i2c_client* %3, metadata !5489, metadata !DIExpression()), !dbg !5495
  call void @llvm.dbg.value(metadata %struct.i2c_client* %3, metadata !5451, metadata !DIExpression()), !dbg !5498
  call void @llvm.dbg.value(metadata %struct.i2c_client* %3, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5500
  %4 = getelementptr inbounds %struct.list_head*, %struct.list_head** %2, i32 29, !dbg !5502
  %5 = bitcast %struct.list_head** %4 to i8**, !dbg !5502
  %6 = load i8*, i8** %5, align 4, !dbg !5502
  call void @llvm.dbg.value(metadata i8* %6, metadata !5494, metadata !DIExpression()), !dbg !5495
  %7 = call arm_aapcscc i32 @isl29023_get_mode(%struct.i2c_client* %3) #9, !dbg !5503
  %8 = trunc i32 %7 to i8, !dbg !5503
  %9 = getelementptr inbounds i8, i8* %6, i32 88, !dbg !5504
  store i8 %8, i8* %9, align 4, !dbg !5505
  %10 = call arm_aapcscc i32 @isl29023_set_power_state(%struct.i2c_client* %3, i32 0) #9, !dbg !5506
  ret i32 %10, !dbg !5507
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_resume(%struct.device* %0) #0 !dbg !5508 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5510, metadata !DIExpression()), !dbg !5518
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5513, metadata !DIExpression()), !dbg !5519
  %2 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !5520
  %3 = bitcast %struct.list_head** %2 to %struct.i2c_client*, !dbg !5520
  call void @llvm.dbg.value(metadata %struct.i2c_client* %3, metadata !5512, metadata !DIExpression()), !dbg !5518
  call void @llvm.dbg.value(metadata %struct.i2c_client* %3, metadata !5451, metadata !DIExpression()), !dbg !5521
  call void @llvm.dbg.value(metadata %struct.i2c_client* %3, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5523
  %4 = getelementptr inbounds %struct.list_head*, %struct.list_head** %2, i32 29, !dbg !5525
  %5 = bitcast %struct.list_head** %4 to i8**, !dbg !5525
  %6 = load i8*, i8** %5, align 4, !dbg !5525
  call void @llvm.dbg.value(metadata i8* %6, metadata !5517, metadata !DIExpression()), !dbg !5518
  call void @llvm.dbg.value(metadata i32 0, metadata !5511, metadata !DIExpression()), !dbg !5518
  %7 = getelementptr inbounds i8, i8* %6, i32 80, !dbg !5526
  br label %10, !dbg !5530

8:                                                ; preds = %10
  call void @llvm.dbg.value(metadata i32 %17, metadata !5511, metadata !DIExpression()), !dbg !5518
  %9 = icmp eq i32 %17, 8, !dbg !5531
  br i1 %9, label %18, label %10, !dbg !5530, !llvm.loop !5532

10:                                               ; preds = %8, %1
  %11 = phi i32 [ 0, %1 ], [ %17, %8 ]
  call void @llvm.dbg.value(metadata i32 %11, metadata !5511, metadata !DIExpression()), !dbg !5518
  %12 = trunc i32 %11 to i8, !dbg !5534
  %13 = getelementptr i8, i8* %7, i32 %11, !dbg !5535
  %14 = load i8, i8* %13, align 1, !dbg !5535
  %15 = call arm_aapcscc i32 @i2c_smbus_write_byte_data(%struct.i2c_client* %3, i8 zeroext %12, i8 zeroext %14) #7, !dbg !5536
  %16 = icmp eq i32 %15, 0, !dbg !5536
  %17 = add nuw nsw i32 %11, 1, !dbg !5537
  call void @llvm.dbg.value(metadata i32 %17, metadata !5511, metadata !DIExpression()), !dbg !5518
  br i1 %16, label %8, label %23, !dbg !5538

18:                                               ; preds = %8
  %19 = getelementptr inbounds i8, i8* %6, i32 88, !dbg !5539
  %20 = load i8, i8* %19, align 4, !dbg !5539
  %21 = zext i8 %20 to i32, !dbg !5540
  %22 = call arm_aapcscc i32 @isl29023_set_mode(%struct.i2c_client* %3, i32 %21) #9, !dbg !5541
  br label %23, !dbg !5542

23:                                               ; preds = %10, %18
  %24 = phi i32 [ %22, %18 ], [ -5, %10 ], !dbg !5518
  ret i32 %24, !dbg !5543
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #2

declare !dbg !4456 dso_local arm_aapcscc i32 @i2c_smbus_write_byte_data(%struct.i2c_client*, i8 zeroext, i8 zeroext) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_set_mode(%struct.i2c_client* %0, i32 %1) unnamed_addr #0 !dbg !5544 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5548, metadata !DIExpression()), !dbg !5550
  call void @llvm.dbg.value(metadata i32 %1, metadata !5549, metadata !DIExpression()), !dbg !5550
  %3 = trunc i32 %1 to i8, !dbg !5551
  %4 = call arm_aapcscc i32 @__isl29023_write_reg(%struct.i2c_client* %0, i32 0, i8 zeroext -32, i8 zeroext 5, i8 zeroext %3) #9, !dbg !5552
  ret i32 %4, !dbg !5553
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @__isl29023_write_reg(%struct.i2c_client* %0, i32 %1, i8 zeroext %2, i8 zeroext %3, i8 zeroext %4) unnamed_addr #0 !dbg !5554 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5558, metadata !DIExpression()), !dbg !5566
  call void @llvm.dbg.value(metadata i32 %1, metadata !5559, metadata !DIExpression()), !dbg !5566
  call void @llvm.dbg.value(metadata i8 %2, metadata !5560, metadata !DIExpression()), !dbg !5566
  call void @llvm.dbg.value(metadata i8 %3, metadata !5561, metadata !DIExpression()), !dbg !5566
  call void @llvm.dbg.value(metadata i8 %4, metadata !5562, metadata !DIExpression()), !dbg !5566
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5451, metadata !DIExpression()), !dbg !5567
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5569
  %6 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 9, !dbg !5571
  %7 = load i8*, i8** %6, align 4, !dbg !5571
  call void @llvm.dbg.value(metadata i32 0, metadata !5564, metadata !DIExpression()), !dbg !5566
  call void @llvm.dbg.value(metadata i8* %7, metadata !5563, metadata !DIExpression()), !dbg !5566
  %8 = getelementptr inbounds i8, i8* %7, i32 4, !dbg !5572
  %9 = bitcast i8* %8 to %struct.mutex*, !dbg !5572
  call arm_aapcscc void @mutex_lock(%struct.mutex* %9) #7, !dbg !5573
  %10 = getelementptr inbounds i8, i8* %7, i32 80, !dbg !5574
  %11 = getelementptr i8, i8* %10, i32 %1, !dbg !5575
  %12 = load i8, i8* %11, align 1, !dbg !5575
  call void @llvm.dbg.value(metadata i8 %12, metadata !5565, metadata !DIExpression()), !dbg !5566
  %13 = xor i8 %2, -1, !dbg !5576
  %14 = and i8 %12, %13, !dbg !5577
  call void @llvm.dbg.value(metadata i8 %14, metadata !5565, metadata !DIExpression()), !dbg !5566
  %15 = zext i8 %4 to i32, !dbg !5578
  %16 = zext i8 %3 to i32, !dbg !5579
  %17 = shl i32 %15, %16, !dbg !5580
  %18 = trunc i32 %17 to i8, !dbg !5581
  %19 = or i8 %14, %18, !dbg !5581
  call void @llvm.dbg.value(metadata i8 %19, metadata !5565, metadata !DIExpression()), !dbg !5566
  %20 = trunc i32 %1 to i8, !dbg !5582
  %21 = call arm_aapcscc i32 @i2c_smbus_write_byte_data(%struct.i2c_client* %0, i8 zeroext %20, i8 zeroext %19) #7, !dbg !5583
  call void @llvm.dbg.value(metadata i32 %21, metadata !5564, metadata !DIExpression()), !dbg !5566
  %22 = icmp eq i32 %21, 0, !dbg !5584
  br i1 %22, label %23, label %24, !dbg !5586

23:                                               ; preds = %5
  store i8 %19, i8* %11, align 1, !dbg !5587
  br label %24, !dbg !5588

24:                                               ; preds = %5, %23
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %9) #7, !dbg !5589
  ret i32 %21, !dbg !5590
}

declare !dbg !4452 dso_local arm_aapcscc void @mutex_lock(%struct.mutex*) local_unnamed_addr #1

declare !dbg !4459 dso_local arm_aapcscc void @mutex_unlock(%struct.mutex*) local_unnamed_addr #1

; Function Attrs: norecurse nounwind readonly uwtable
define internal arm_aapcscc i32 @isl29023_get_mode(%struct.i2c_client* nocapture readonly %0) unnamed_addr #3 !dbg !5591 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5593, metadata !DIExpression()), !dbg !5594
  %2 = call arm_aapcscc i32 @__isl29023_read_reg(%struct.i2c_client* %0, i32 0, i8 zeroext -32, i8 zeroext 5) #9, !dbg !5595
  ret i32 %2, !dbg !5596
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_set_power_state(%struct.i2c_client* %0, i32 %1) unnamed_addr #0 !dbg !5597 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5599, metadata !DIExpression()), !dbg !5601
  call void @llvm.dbg.value(metadata i32 %1, metadata !5600, metadata !DIExpression()), !dbg !5601
  %3 = icmp ne i32 %1, 0, !dbg !5602
  %4 = zext i1 %3 to i8, !dbg !5602
  %5 = call arm_aapcscc i32 @__isl29023_write_reg(%struct.i2c_client* %0, i32 0, i8 zeroext -32, i8 zeroext 5, i8 zeroext %4) #9, !dbg !5603
  ret i32 %5, !dbg !5604
}

; Function Attrs: norecurse nounwind readonly uwtable
define internal arm_aapcscc i32 @__isl29023_read_reg(%struct.i2c_client* nocapture readonly %0, i32 %1, i8 zeroext %2, i8 zeroext %3) unnamed_addr #3 !dbg !5605 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5609, metadata !DIExpression()), !dbg !5614
  call void @llvm.dbg.value(metadata i32 %1, metadata !5610, metadata !DIExpression()), !dbg !5614
  call void @llvm.dbg.value(metadata i8 %2, metadata !5611, metadata !DIExpression()), !dbg !5614
  call void @llvm.dbg.value(metadata i8 %3, metadata !5612, metadata !DIExpression()), !dbg !5614
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5451, metadata !DIExpression()), !dbg !5615
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5617
  %5 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 9, !dbg !5619
  %6 = load i8*, i8** %5, align 4, !dbg !5619
  call void @llvm.dbg.value(metadata i8* %6, metadata !5613, metadata !DIExpression()), !dbg !5614
  %7 = getelementptr inbounds i8, i8* %6, i32 80, !dbg !5620
  %8 = getelementptr i8, i8* %7, i32 %1, !dbg !5621
  %9 = load i8, i8* %8, align 1, !dbg !5621
  %10 = and i8 %9, %2, !dbg !5622
  %11 = zext i8 %10 to i32, !dbg !5622
  %12 = zext i8 %3 to i32, !dbg !5623
  %13 = lshr i32 %11, %12, !dbg !5624
  ret i32 %13, !dbg !5625
}

declare !dbg !4500 dso_local arm_aapcscc zeroext i1 @cancel_work_sync(%struct.work_struct*) local_unnamed_addr #1

declare !dbg !4503 dso_local arm_aapcscc void @destroy_workqueue(%struct.workqueue_struct*) local_unnamed_addr #1

declare !dbg !4426 dso_local arm_aapcscc i8* @free_irq(i32, i8*) local_unnamed_addr #1

declare !dbg !4506 dso_local arm_aapcscc void @input_unregister_device(%struct.input_dev*) local_unnamed_addr #1

declare !dbg !4429 dso_local arm_aapcscc void @input_free_device(%struct.input_dev*) local_unnamed_addr #1

declare !dbg !4507 dso_local arm_aapcscc void @sysfs_remove_group(%struct.kobject*, %struct.attribute_group*) local_unnamed_addr #1

declare !dbg !4430 dso_local arm_aapcscc void @kfree(i8*) local_unnamed_addr #1

; Function Attrs: nofree nounwind uwtable
define internal arm_aapcscc i32 @isl29023_show_int_flag(%struct.device* nocapture readonly %0, %struct.device_attribute* nocapture readnone %1, i8* nocapture %2) #4 !dbg !5626 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5628, metadata !DIExpression()), !dbg !5636
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !5629, metadata !DIExpression()), !dbg !5636
  call void @llvm.dbg.value(metadata i8* %2, metadata !5630, metadata !DIExpression()), !dbg !5636
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5632, metadata !DIExpression()), !dbg !5637
  %4 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !5638
  %5 = bitcast %struct.list_head** %4 to %struct.i2c_client*, !dbg !5638
  call void @llvm.dbg.value(metadata %struct.i2c_client* %5, metadata !5631, metadata !DIExpression()), !dbg !5636
  %6 = call arm_aapcscc i32 @isl29023_get_int_flag(%struct.i2c_client* %5) #9, !dbg !5639
  %7 = call arm_aapcscc i32 (i8*, i8*, ...) @sprintf(i8* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.13, i32 0, i32 0), i32 %6) #9, !dbg !5640
  ret i32 %7, !dbg !5641
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_store_int_flag(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* %2, i32 %3) #0 !dbg !5642 {
  %5 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5644, metadata !DIExpression()), !dbg !5655
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !5645, metadata !DIExpression()), !dbg !5655
  call void @llvm.dbg.value(metadata i8* %2, metadata !5646, metadata !DIExpression()), !dbg !5655
  call void @llvm.dbg.value(metadata i32 %3, metadata !5647, metadata !DIExpression()), !dbg !5655
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5649, metadata !DIExpression()), !dbg !5656
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5648, metadata !DIExpression(DW_OP_constu, 32, DW_OP_minus, DW_OP_stack_value)), !dbg !5655
  %6 = bitcast i32* %5 to i8*, !dbg !5657
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %6) #8, !dbg !5657
  call void @llvm.dbg.value(metadata i32* %5, metadata !5653, metadata !DIExpression(DW_OP_deref)), !dbg !5655
  call void @llvm.dbg.value(metadata i8* %2, metadata !5658, metadata !DIExpression()) #8, !dbg !5663
  call void @llvm.dbg.value(metadata i32 10, metadata !5661, metadata !DIExpression()) #8, !dbg !5663
  call void @llvm.dbg.value(metadata i32* %5, metadata !5662, metadata !DIExpression()) #8, !dbg !5663
  %7 = call arm_aapcscc i32 @_kstrtoul(i8* %2, i32 10, i32* nonnull %5) #7, !dbg !5666
  %8 = icmp slt i32 %7, 0, !dbg !5668
  %9 = load i32, i32* %5, align 4, !dbg !5669
  call void @llvm.dbg.value(metadata i32 %9, metadata !5653, metadata !DIExpression()), !dbg !5655
  %10 = icmp ugt i32 %9, 1, !dbg !5670
  %11 = or i1 %8, %10, !dbg !5671
  br i1 %11, label %18, label %12, !dbg !5671

12:                                               ; preds = %4
  %13 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !5672
  call void @llvm.dbg.value(metadata %struct.list_head** %13, metadata !5648, metadata !DIExpression()), !dbg !5655
  %14 = bitcast %struct.list_head** %13 to %struct.i2c_client*, !dbg !5672
  call void @llvm.dbg.value(metadata %struct.i2c_client* %14, metadata !5648, metadata !DIExpression()), !dbg !5655
  %15 = call arm_aapcscc i32 @isl29023_set_int_flag(%struct.i2c_client* %14, i32 %9) #9, !dbg !5673
  call void @llvm.dbg.value(metadata i32 %15, metadata !5654, metadata !DIExpression()), !dbg !5655
  %16 = icmp slt i32 %15, 0, !dbg !5674
  %17 = select i1 %16, i32 %15, i32 %3, !dbg !5655
  br label %18, !dbg !5655

18:                                               ; preds = %12, %4
  %19 = phi i32 [ -22, %4 ], [ %17, %12 ], !dbg !5655
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %6) #8, !dbg !5676
  ret i32 %19, !dbg !5676
}

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #5

declare !dbg !4460 dso_local arm_aapcscc i32 @_kstrtoul(i8*, i32, i32*) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_set_int_flag(%struct.i2c_client* %0, i32 %1) unnamed_addr #0 !dbg !5677 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5679, metadata !DIExpression()), !dbg !5681
  call void @llvm.dbg.value(metadata i32 %1, metadata !5680, metadata !DIExpression()), !dbg !5681
  %3 = trunc i32 %1 to i8, !dbg !5682
  %4 = call arm_aapcscc i32 @__isl29023_write_reg(%struct.i2c_client* %0, i32 0, i8 zeroext 4, i8 zeroext 2, i8 zeroext %3) #9, !dbg !5683
  ret i32 %4, !dbg !5684
}

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #5

; Function Attrs: norecurse nounwind readonly uwtable
define internal arm_aapcscc i32 @isl29023_get_int_flag(%struct.i2c_client* nocapture readonly %0) unnamed_addr #3 !dbg !5685 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5687, metadata !DIExpression()), !dbg !5688
  %2 = call arm_aapcscc i32 @__isl29023_read_reg(%struct.i2c_client* %0, i32 0, i8 zeroext 4, i8 zeroext 2) #9, !dbg !5689
  ret i32 %2, !dbg !5690
}

; Function Attrs: nofree nounwind
declare dso_local arm_aapcscc i32 @sprintf(i8* noalias nocapture, i8* nocapture readonly, ...) local_unnamed_addr #6

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_show_int_ht(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* nocapture %2) #0 !dbg !5691 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5693, metadata !DIExpression()), !dbg !5701
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !5694, metadata !DIExpression()), !dbg !5701
  call void @llvm.dbg.value(metadata i8* %2, metadata !5695, metadata !DIExpression()), !dbg !5701
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5697, metadata !DIExpression()), !dbg !5702
  %4 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !5703
  %5 = bitcast %struct.list_head** %4 to %struct.i2c_client*, !dbg !5703
  call void @llvm.dbg.value(metadata %struct.i2c_client* %5, metadata !5696, metadata !DIExpression()), !dbg !5701
  %6 = call arm_aapcscc i32 @isl29023_get_int_ht(%struct.i2c_client* %5) #9, !dbg !5704
  %7 = call arm_aapcscc i32 (i8*, i8*, ...) @sprintf(i8* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.13, i32 0, i32 0), i32 %6) #9, !dbg !5705
  ret i32 %7, !dbg !5706
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_store_int_ht(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* %2, i32 %3) #0 !dbg !5707 {
  %5 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5709, metadata !DIExpression()), !dbg !5720
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !5710, metadata !DIExpression()), !dbg !5720
  call void @llvm.dbg.value(metadata i8* %2, metadata !5711, metadata !DIExpression()), !dbg !5720
  call void @llvm.dbg.value(metadata i32 %3, metadata !5712, metadata !DIExpression()), !dbg !5720
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5714, metadata !DIExpression()), !dbg !5721
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5713, metadata !DIExpression(DW_OP_constu, 32, DW_OP_minus, DW_OP_stack_value)), !dbg !5720
  %6 = bitcast i32* %5 to i8*, !dbg !5722
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %6) #8, !dbg !5722
  call void @llvm.dbg.value(metadata i32* %5, metadata !5718, metadata !DIExpression(DW_OP_deref)), !dbg !5720
  call void @llvm.dbg.value(metadata i8* %2, metadata !5658, metadata !DIExpression()) #8, !dbg !5723
  call void @llvm.dbg.value(metadata i32 16, metadata !5661, metadata !DIExpression()) #8, !dbg !5723
  call void @llvm.dbg.value(metadata i32* %5, metadata !5662, metadata !DIExpression()) #8, !dbg !5723
  %7 = call arm_aapcscc i32 @_kstrtoul(i8* %2, i32 16, i32* nonnull %5) #7, !dbg !5726
  %8 = icmp slt i32 %7, 0, !dbg !5727
  %9 = load i32, i32* %5, align 4, !dbg !5728
  call void @llvm.dbg.value(metadata i32 %9, metadata !5718, metadata !DIExpression()), !dbg !5720
  %10 = icmp ugt i32 %9, 65535, !dbg !5729
  %11 = or i1 %8, %10, !dbg !5730
  br i1 %11, label %18, label %12, !dbg !5730

12:                                               ; preds = %4
  %13 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !5731
  call void @llvm.dbg.value(metadata %struct.list_head** %13, metadata !5713, metadata !DIExpression()), !dbg !5720
  %14 = bitcast %struct.list_head** %13 to %struct.i2c_client*, !dbg !5731
  call void @llvm.dbg.value(metadata %struct.i2c_client* %14, metadata !5713, metadata !DIExpression()), !dbg !5720
  %15 = call arm_aapcscc i32 @isl29023_set_int_ht(%struct.i2c_client* %14, i32 %9) #9, !dbg !5732
  call void @llvm.dbg.value(metadata i32 %15, metadata !5719, metadata !DIExpression()), !dbg !5720
  %16 = icmp slt i32 %15, 0, !dbg !5733
  %17 = select i1 %16, i32 %15, i32 %3, !dbg !5720
  br label %18, !dbg !5720

18:                                               ; preds = %12, %4
  %19 = phi i32 [ -22, %4 ], [ %17, %12 ], !dbg !5720
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %6) #8, !dbg !5735
  ret i32 %19, !dbg !5735
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_set_int_ht(%struct.i2c_client* %0, i32 %1) unnamed_addr #0 !dbg !5736 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5738, metadata !DIExpression()), !dbg !5742
  call void @llvm.dbg.value(metadata i32 %1, metadata !5739, metadata !DIExpression()), !dbg !5742
  call void @llvm.dbg.value(metadata i32 0, metadata !5740, metadata !DIExpression()), !dbg !5742
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5451, metadata !DIExpression()), !dbg !5743
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5745
  %3 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 9, !dbg !5747
  %4 = load i8*, i8** %3, align 4, !dbg !5747
  call void @llvm.dbg.value(metadata i8* %4, metadata !5741, metadata !DIExpression()), !dbg !5742
  %5 = getelementptr inbounds i8, i8* %4, i32 4, !dbg !5748
  %6 = bitcast i8* %5 to %struct.mutex*, !dbg !5748
  call arm_aapcscc void @mutex_lock(%struct.mutex* %6) #7, !dbg !5749
  %7 = trunc i32 %1 to i8, !dbg !5750
  %8 = call arm_aapcscc i32 @i2c_smbus_write_byte_data(%struct.i2c_client* %0, i8 zeroext 6, i8 zeroext %7) #7, !dbg !5751
  call void @llvm.dbg.value(metadata i32 %8, metadata !5740, metadata !DIExpression()), !dbg !5742
  %9 = icmp slt i32 %8, 0, !dbg !5752
  br i1 %9, label %18, label %10, !dbg !5754

10:                                               ; preds = %2
  %11 = lshr i32 %1, 8, !dbg !5755
  %12 = trunc i32 %11 to i8, !dbg !5756
  %13 = call arm_aapcscc i32 @i2c_smbus_write_byte_data(%struct.i2c_client* %0, i8 zeroext 7, i8 zeroext %12) #7, !dbg !5757
  call void @llvm.dbg.value(metadata i32 %13, metadata !5740, metadata !DIExpression()), !dbg !5742
  %14 = icmp slt i32 %13, 0, !dbg !5758
  br i1 %14, label %18, label %15, !dbg !5760

15:                                               ; preds = %10
  %16 = getelementptr i8, i8* %4, i32 87, !dbg !5761
  store i8 %12, i8* %16, align 1, !dbg !5762
  %17 = getelementptr i8, i8* %4, i32 86, !dbg !5763
  store i8 %7, i8* %17, align 2, !dbg !5764
  br label %18, !dbg !5765

18:                                               ; preds = %10, %2, %15
  %19 = phi i32 [ %13, %15 ], [ %8, %2 ], [ %13, %10 ], !dbg !5742
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %6) #7, !dbg !5742
  ret i32 %19, !dbg !5766
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_get_int_ht(%struct.i2c_client* %0) unnamed_addr #0 !dbg !5767 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5769, metadata !DIExpression()), !dbg !5774
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5451, metadata !DIExpression()), !dbg !5775
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5777
  %2 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 9, !dbg !5779
  %3 = load i8*, i8** %2, align 4, !dbg !5779
  call void @llvm.dbg.value(metadata i8* %3, metadata !5770, metadata !DIExpression()), !dbg !5774
  %4 = getelementptr inbounds i8, i8* %3, i32 4, !dbg !5780
  %5 = bitcast i8* %4 to %struct.mutex*, !dbg !5780
  call arm_aapcscc void @mutex_lock(%struct.mutex* %5) #7, !dbg !5781
  %6 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %0, i8 zeroext 6) #7, !dbg !5782
  call void @llvm.dbg.value(metadata i32 %6, metadata !5771, metadata !DIExpression()), !dbg !5774
  %7 = icmp slt i32 %6, 0, !dbg !5783
  br i1 %7, label %8, label %9, !dbg !5785

8:                                                ; preds = %1
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %5) #7, !dbg !5786
  br label %15, !dbg !5788

9:                                                ; preds = %1
  %10 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %0, i8 zeroext 7) #7, !dbg !5789
  call void @llvm.dbg.value(metadata i32 %10, metadata !5772, metadata !DIExpression()), !dbg !5774
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %5) #7, !dbg !5790
  %11 = icmp slt i32 %10, 0, !dbg !5791
  br i1 %11, label %15, label %12, !dbg !5793

12:                                               ; preds = %9
  %13 = shl i32 %10, 8, !dbg !5794
  %14 = or i32 %13, %6, !dbg !5795
  call void @llvm.dbg.value(metadata i32 %14, metadata !5773, metadata !DIExpression()), !dbg !5774
  br label %15, !dbg !5796

15:                                               ; preds = %9, %12, %8
  %16 = phi i32 [ %6, %8 ], [ %14, %12 ], [ %10, %9 ], !dbg !5774
  ret i32 %16, !dbg !5797
}

declare !dbg !4447 dso_local arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client*, i8 zeroext) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_show_int_lt(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* nocapture %2) #0 !dbg !5798 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5800, metadata !DIExpression()), !dbg !5808
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !5801, metadata !DIExpression()), !dbg !5808
  call void @llvm.dbg.value(metadata i8* %2, metadata !5802, metadata !DIExpression()), !dbg !5808
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5804, metadata !DIExpression()), !dbg !5809
  %4 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !5810
  %5 = bitcast %struct.list_head** %4 to %struct.i2c_client*, !dbg !5810
  call void @llvm.dbg.value(metadata %struct.i2c_client* %5, metadata !5803, metadata !DIExpression()), !dbg !5808
  %6 = call arm_aapcscc i32 @isl29023_get_int_lt(%struct.i2c_client* %5) #9, !dbg !5811
  %7 = call arm_aapcscc i32 (i8*, i8*, ...) @sprintf(i8* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.13, i32 0, i32 0), i32 %6) #9, !dbg !5812
  ret i32 %7, !dbg !5813
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_store_int_lt(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* %2, i32 %3) #0 !dbg !5814 {
  %5 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5816, metadata !DIExpression()), !dbg !5827
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !5817, metadata !DIExpression()), !dbg !5827
  call void @llvm.dbg.value(metadata i8* %2, metadata !5818, metadata !DIExpression()), !dbg !5827
  call void @llvm.dbg.value(metadata i32 %3, metadata !5819, metadata !DIExpression()), !dbg !5827
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5821, metadata !DIExpression()), !dbg !5828
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5820, metadata !DIExpression(DW_OP_constu, 32, DW_OP_minus, DW_OP_stack_value)), !dbg !5827
  %6 = bitcast i32* %5 to i8*, !dbg !5829
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %6) #8, !dbg !5829
  call void @llvm.dbg.value(metadata i32* %5, metadata !5825, metadata !DIExpression(DW_OP_deref)), !dbg !5827
  call void @llvm.dbg.value(metadata i8* %2, metadata !5658, metadata !DIExpression()) #8, !dbg !5830
  call void @llvm.dbg.value(metadata i32 16, metadata !5661, metadata !DIExpression()) #8, !dbg !5830
  call void @llvm.dbg.value(metadata i32* %5, metadata !5662, metadata !DIExpression()) #8, !dbg !5830
  %7 = call arm_aapcscc i32 @_kstrtoul(i8* %2, i32 16, i32* nonnull %5) #7, !dbg !5833
  %8 = icmp slt i32 %7, 0, !dbg !5834
  %9 = load i32, i32* %5, align 4, !dbg !5835
  call void @llvm.dbg.value(metadata i32 %9, metadata !5825, metadata !DIExpression()), !dbg !5827
  %10 = icmp ugt i32 %9, 65535, !dbg !5836
  %11 = or i1 %8, %10, !dbg !5837
  br i1 %11, label %18, label %12, !dbg !5837

12:                                               ; preds = %4
  %13 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !5838
  call void @llvm.dbg.value(metadata %struct.list_head** %13, metadata !5820, metadata !DIExpression()), !dbg !5827
  %14 = bitcast %struct.list_head** %13 to %struct.i2c_client*, !dbg !5838
  call void @llvm.dbg.value(metadata %struct.i2c_client* %14, metadata !5820, metadata !DIExpression()), !dbg !5827
  %15 = call arm_aapcscc i32 @isl29023_set_int_lt(%struct.i2c_client* %14, i32 %9) #9, !dbg !5839
  call void @llvm.dbg.value(metadata i32 %15, metadata !5826, metadata !DIExpression()), !dbg !5827
  %16 = icmp slt i32 %15, 0, !dbg !5840
  %17 = select i1 %16, i32 %15, i32 %3, !dbg !5827
  br label %18, !dbg !5827

18:                                               ; preds = %12, %4
  %19 = phi i32 [ -22, %4 ], [ %17, %12 ], !dbg !5827
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %6) #8, !dbg !5842
  ret i32 %19, !dbg !5842
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_set_int_lt(%struct.i2c_client* %0, i32 %1) unnamed_addr #0 !dbg !5843 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5845, metadata !DIExpression()), !dbg !5849
  call void @llvm.dbg.value(metadata i32 %1, metadata !5846, metadata !DIExpression()), !dbg !5849
  call void @llvm.dbg.value(metadata i32 0, metadata !5847, metadata !DIExpression()), !dbg !5849
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5451, metadata !DIExpression()), !dbg !5850
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5852
  %3 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 9, !dbg !5854
  %4 = load i8*, i8** %3, align 4, !dbg !5854
  call void @llvm.dbg.value(metadata i8* %4, metadata !5848, metadata !DIExpression()), !dbg !5849
  %5 = getelementptr inbounds i8, i8* %4, i32 4, !dbg !5855
  %6 = bitcast i8* %5 to %struct.mutex*, !dbg !5855
  call arm_aapcscc void @mutex_lock(%struct.mutex* %6) #7, !dbg !5856
  %7 = trunc i32 %1 to i8, !dbg !5857
  %8 = call arm_aapcscc i32 @i2c_smbus_write_byte_data(%struct.i2c_client* %0, i8 zeroext 4, i8 zeroext %7) #7, !dbg !5858
  call void @llvm.dbg.value(metadata i32 %8, metadata !5847, metadata !DIExpression()), !dbg !5849
  %9 = icmp slt i32 %8, 0, !dbg !5859
  br i1 %9, label %18, label %10, !dbg !5861

10:                                               ; preds = %2
  %11 = lshr i32 %1, 8, !dbg !5862
  %12 = trunc i32 %11 to i8, !dbg !5863
  %13 = call arm_aapcscc i32 @i2c_smbus_write_byte_data(%struct.i2c_client* %0, i8 zeroext 5, i8 zeroext %12) #7, !dbg !5864
  call void @llvm.dbg.value(metadata i32 %13, metadata !5847, metadata !DIExpression()), !dbg !5849
  %14 = icmp slt i32 %13, 0, !dbg !5865
  br i1 %14, label %18, label %15, !dbg !5867

15:                                               ; preds = %10
  %16 = getelementptr i8, i8* %4, i32 85, !dbg !5868
  store i8 %12, i8* %16, align 1, !dbg !5869
  %17 = getelementptr i8, i8* %4, i32 84, !dbg !5870
  store i8 %7, i8* %17, align 4, !dbg !5871
  br label %18, !dbg !5872

18:                                               ; preds = %10, %2, %15
  %19 = phi i32 [ %13, %15 ], [ %8, %2 ], [ %13, %10 ], !dbg !5849
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %6) #7, !dbg !5849
  ret i32 %19, !dbg !5873
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_get_int_lt(%struct.i2c_client* %0) unnamed_addr #0 !dbg !5874 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5876, metadata !DIExpression()), !dbg !5881
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5451, metadata !DIExpression()), !dbg !5882
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5884
  %2 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 9, !dbg !5886
  %3 = load i8*, i8** %2, align 4, !dbg !5886
  call void @llvm.dbg.value(metadata i8* %3, metadata !5877, metadata !DIExpression()), !dbg !5881
  %4 = getelementptr inbounds i8, i8* %3, i32 4, !dbg !5887
  %5 = bitcast i8* %4 to %struct.mutex*, !dbg !5887
  call arm_aapcscc void @mutex_lock(%struct.mutex* %5) #7, !dbg !5888
  %6 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %0, i8 zeroext 4) #7, !dbg !5889
  call void @llvm.dbg.value(metadata i32 %6, metadata !5878, metadata !DIExpression()), !dbg !5881
  %7 = icmp slt i32 %6, 0, !dbg !5890
  br i1 %7, label %8, label %9, !dbg !5892

8:                                                ; preds = %1
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %5) #7, !dbg !5893
  br label %15, !dbg !5895

9:                                                ; preds = %1
  %10 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %0, i8 zeroext 5) #7, !dbg !5896
  call void @llvm.dbg.value(metadata i32 %10, metadata !5879, metadata !DIExpression()), !dbg !5881
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %5) #7, !dbg !5897
  %11 = icmp slt i32 %10, 0, !dbg !5898
  br i1 %11, label %15, label %12, !dbg !5900

12:                                               ; preds = %9
  %13 = shl i32 %10, 8, !dbg !5901
  %14 = or i32 %13, %6, !dbg !5902
  call void @llvm.dbg.value(metadata i32 %14, metadata !5880, metadata !DIExpression()), !dbg !5881
  br label %15, !dbg !5903

15:                                               ; preds = %9, %12, %8
  %16 = phi i32 [ %6, %8 ], [ %14, %12 ], [ %10, %9 ], !dbg !5881
  ret i32 %16, !dbg !5904
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_show_int_ht_lux(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* nocapture %2) #0 !dbg !5905 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5907, metadata !DIExpression()), !dbg !5915
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !5908, metadata !DIExpression()), !dbg !5915
  call void @llvm.dbg.value(metadata i8* %2, metadata !5909, metadata !DIExpression()), !dbg !5915
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5911, metadata !DIExpression()), !dbg !5916
  %4 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !5917
  %5 = bitcast %struct.list_head** %4 to %struct.i2c_client*, !dbg !5917
  call void @llvm.dbg.value(metadata %struct.i2c_client* %5, metadata !5910, metadata !DIExpression()), !dbg !5915
  %6 = call arm_aapcscc i32 @isl29023_get_mode(%struct.i2c_client* %5) #9, !dbg !5918
  switch i32 %6, label %10 [
    i32 1, label %7
    i32 5, label %7
  ], !dbg !5920

7:                                                ; preds = %3, %3
  %8 = call arm_aapcscc i32 @isl29023_get_int_ht_value(%struct.i2c_client* %5) #9, !dbg !5921
  %9 = call arm_aapcscc i32 (i8*, i8*, ...) @sprintf(i8* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.16, i32 0, i32 0), i32 %8) #9, !dbg !5922
  br label %10, !dbg !5923

10:                                               ; preds = %3, %7
  %11 = phi i32 [ %9, %7 ], [ -5, %3 ], !dbg !5915
  ret i32 %11, !dbg !5924
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_store_int_ht_lux(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* %2, i32 %3) #0 !dbg !5925 {
  %5 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5927, metadata !DIExpression()), !dbg !5944
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !5928, metadata !DIExpression()), !dbg !5944
  call void @llvm.dbg.value(metadata i8* %2, metadata !5929, metadata !DIExpression()), !dbg !5944
  call void @llvm.dbg.value(metadata i32 %3, metadata !5930, metadata !DIExpression()), !dbg !5944
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5932, metadata !DIExpression()), !dbg !5945
  %6 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !5946
  %7 = bitcast %struct.list_head** %6 to %struct.i2c_client*, !dbg !5946
  call void @llvm.dbg.value(metadata %struct.i2c_client* %7, metadata !5931, metadata !DIExpression()), !dbg !5944
  call void @llvm.dbg.value(metadata %struct.i2c_client* %7, metadata !5451, metadata !DIExpression()), !dbg !5947
  call void @llvm.dbg.value(metadata %struct.i2c_client* %7, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5949
  %8 = getelementptr inbounds %struct.list_head*, %struct.list_head** %6, i32 29, !dbg !5951
  %9 = bitcast %struct.list_head** %8 to i8**, !dbg !5951
  %10 = load i8*, i8** %9, align 4, !dbg !5951
  call void @llvm.dbg.value(metadata i8* %10, metadata !5936, metadata !DIExpression()), !dbg !5944
  %11 = bitcast i32* %5 to i8*, !dbg !5952
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %11) #8, !dbg !5952
  call void @llvm.dbg.value(metadata i32* %5, metadata !5937, metadata !DIExpression(DW_OP_deref)), !dbg !5944
  call void @llvm.dbg.value(metadata i8* %2, metadata !5658, metadata !DIExpression()) #8, !dbg !5953
  call void @llvm.dbg.value(metadata i32 10, metadata !5661, metadata !DIExpression()) #8, !dbg !5953
  call void @llvm.dbg.value(metadata i32* %5, metadata !5662, metadata !DIExpression()) #8, !dbg !5953
  %12 = call arm_aapcscc i32 @_kstrtoul(i8* %2, i32 10, i32* nonnull %5) #7, !dbg !5956
  %13 = icmp slt i32 %12, 0, !dbg !5957
  br i1 %13, label %49, label %14, !dbg !5958

14:                                               ; preds = %4
  %15 = call arm_aapcscc i32 @isl29023_get_mode(%struct.i2c_client* %7) #9, !dbg !5959
  switch i32 %15, label %49 [
    i32 1, label %16
    i32 5, label %16
  ], !dbg !5961

16:                                               ; preds = %14, %14
  %17 = load i32, i32* %5, align 4, !dbg !5962
  call void @llvm.dbg.value(metadata i32 %17, metadata !5937, metadata !DIExpression()), !dbg !5944
  %18 = call arm_aapcscc i32 @isl29023_get_range(%struct.i2c_client* %7) #9, !dbg !5964
  %19 = getelementptr [4 x i32], [4 x i32]* @gain_range, i32 0, i32 %18, !dbg !5965
  %20 = load i32, i32* %19, align 4, !dbg !5965
  %21 = mul i32 %20, 499, !dbg !5966
  %22 = getelementptr inbounds i8, i8* %10, i32 90, !dbg !5967
  %23 = bitcast i8* %22 to i16*, !dbg !5967
  %24 = load i16, i16* %23, align 2, !dbg !5967
  %25 = zext i16 %24 to i32, !dbg !5968
  %26 = sdiv i32 %21, %25, !dbg !5969
  %27 = icmp ugt i32 %17, %26, !dbg !5970
  br i1 %27, label %49, label %28, !dbg !5971

28:                                               ; preds = %16
  call void @llvm.dbg.value(metadata i32 %18, metadata !5939, metadata !DIExpression()), !dbg !5944
  %29 = call arm_aapcscc i32 @isl29023_get_resolution(%struct.i2c_client* %7) #9, !dbg !5972
  %30 = shl i32 %29, 2, !dbg !5973
  %31 = sub i32 16, %30, !dbg !5973
  call void @llvm.dbg.value(metadata i32 %31, metadata !5940, metadata !DIExpression()), !dbg !5944
  call void @llvm.dbg.value(metadata i32 %17, metadata !5937, metadata !DIExpression()), !dbg !5944
  %32 = shl i32 %17, %31, !dbg !5974
  %33 = udiv i32 %32, %26, !dbg !5975
  call void @llvm.dbg.value(metadata i32 %33, metadata !5938, metadata !DIExpression()), !dbg !5944
  call void @llvm.dbg.value(metadata i32 %33, metadata !5938, metadata !DIExpression(DW_OP_constu, 65535, DW_OP_and, DW_OP_stack_value)), !dbg !5944
  %34 = lshr i32 %33, 8, !dbg !5976
  %35 = trunc i32 %34 to i8, !dbg !5977
  call void @llvm.dbg.value(metadata i8 %35, metadata !5943, metadata !DIExpression()), !dbg !5944
  %36 = trunc i32 %33 to i8, !dbg !5978
  call void @llvm.dbg.value(metadata i8 %36, metadata !5942, metadata !DIExpression()), !dbg !5944
  %37 = getelementptr inbounds i8, i8* %10, i32 4, !dbg !5979
  %38 = bitcast i8* %37 to %struct.mutex*, !dbg !5979
  call arm_aapcscc void @mutex_lock(%struct.mutex* %38) #7, !dbg !5980
  %39 = call arm_aapcscc i32 @i2c_smbus_write_byte_data(%struct.i2c_client* %7, i8 zeroext 6, i8 zeroext %36) #7, !dbg !5981
  call void @llvm.dbg.value(metadata i32 %39, metadata !5941, metadata !DIExpression()), !dbg !5944
  %40 = icmp slt i32 %39, 0, !dbg !5982
  br i1 %40, label %41, label %42, !dbg !5984

41:                                               ; preds = %28
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %38) #7, !dbg !5985
  br label %49, !dbg !5987

42:                                               ; preds = %28
  %43 = call arm_aapcscc i32 @i2c_smbus_write_byte_data(%struct.i2c_client* %7, i8 zeroext 7, i8 zeroext %35) #7, !dbg !5988
  call void @llvm.dbg.value(metadata i32 %43, metadata !5941, metadata !DIExpression()), !dbg !5944
  %44 = icmp slt i32 %43, 0, !dbg !5989
  br i1 %44, label %45, label %46, !dbg !5991

45:                                               ; preds = %42
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %38) #7, !dbg !5992
  br label %49, !dbg !5994

46:                                               ; preds = %42
  %47 = getelementptr i8, i8* %10, i32 87, !dbg !5995
  store i8 %35, i8* %47, align 1, !dbg !5996
  %48 = getelementptr i8, i8* %10, i32 86, !dbg !5997
  store i8 %36, i8* %48, align 2, !dbg !5998
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %38) #7, !dbg !5999
  br label %49, !dbg !6000

49:                                               ; preds = %14, %16, %4, %46, %45, %41
  %50 = phi i32 [ %39, %41 ], [ %43, %45 ], [ %3, %46 ], [ -22, %4 ], [ -22, %16 ], [ -5, %14 ], !dbg !5944
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %11) #8, !dbg !6001
  ret i32 %50, !dbg !6001
}

; Function Attrs: norecurse nounwind readonly uwtable
define internal arm_aapcscc i32 @isl29023_get_range(%struct.i2c_client* nocapture readonly %0) unnamed_addr #3 !dbg !6002 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !6004, metadata !DIExpression()), !dbg !6005
  %2 = call arm_aapcscc i32 @__isl29023_read_reg(%struct.i2c_client* %0, i32 1, i8 zeroext 3, i8 zeroext 0) #9, !dbg !6006
  ret i32 %2, !dbg !6007
}

; Function Attrs: norecurse nounwind readonly uwtable
define internal arm_aapcscc i32 @isl29023_get_resolution(%struct.i2c_client* nocapture readonly %0) unnamed_addr #3 !dbg !6008 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !6010, metadata !DIExpression()), !dbg !6011
  %2 = call arm_aapcscc i32 @__isl29023_read_reg(%struct.i2c_client* %0, i32 1, i8 zeroext 12, i8 zeroext 2) #9, !dbg !6012
  ret i32 %2, !dbg !6013
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_get_int_ht_value(%struct.i2c_client* %0) unnamed_addr #0 !dbg !6014 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !6016, metadata !DIExpression()), !dbg !6022
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5451, metadata !DIExpression()), !dbg !6023
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !6025
  %2 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 9, !dbg !6027
  %3 = load i8*, i8** %2, align 4, !dbg !6027
  call void @llvm.dbg.value(metadata i8* %3, metadata !6017, metadata !DIExpression()), !dbg !6022
  %4 = getelementptr inbounds i8, i8* %3, i32 4, !dbg !6028
  %5 = bitcast i8* %4 to %struct.mutex*, !dbg !6028
  call arm_aapcscc void @mutex_lock(%struct.mutex* %5) #7, !dbg !6029
  %6 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %0, i8 zeroext 6) #7, !dbg !6030
  call void @llvm.dbg.value(metadata i32 %6, metadata !6018, metadata !DIExpression()), !dbg !6022
  %7 = icmp slt i32 %6, 0, !dbg !6031
  br i1 %7, label %8, label %9, !dbg !6033

8:                                                ; preds = %1
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %5) #7, !dbg !6034
  br label %29, !dbg !6036

9:                                                ; preds = %1
  %10 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %0, i8 zeroext 7) #7, !dbg !6037
  call void @llvm.dbg.value(metadata i32 %10, metadata !6019, metadata !DIExpression()), !dbg !6022
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %5) #7, !dbg !6038
  %11 = icmp slt i32 %10, 0, !dbg !6039
  br i1 %11, label %29, label %12, !dbg !6041

12:                                               ; preds = %9
  %13 = call arm_aapcscc i32 @isl29023_get_range(%struct.i2c_client* %0) #9, !dbg !6042
  call void @llvm.dbg.value(metadata i32 %13, metadata !6020, metadata !DIExpression()), !dbg !6022
  %14 = call arm_aapcscc i32 @isl29023_get_resolution(%struct.i2c_client* %0) #9, !dbg !6043
  %15 = shl i32 %14, 2, !dbg !6044
  %16 = sub i32 16, %15, !dbg !6044
  call void @llvm.dbg.value(metadata i32 %16, metadata !6021, metadata !DIExpression()), !dbg !6022
  %17 = shl i32 %10, 8, !dbg !6045
  %18 = or i32 %17, %6, !dbg !6046
  %19 = getelementptr [4 x i32], [4 x i32]* @gain_range, i32 0, i32 %13, !dbg !6047
  %20 = load i32, i32* %19, align 4, !dbg !6047
  %21 = mul i32 %20, 499, !dbg !6048
  %22 = getelementptr inbounds i8, i8* %3, i32 90, !dbg !6049
  %23 = bitcast i8* %22 to i16*, !dbg !6049
  %24 = load i16, i16* %23, align 2, !dbg !6049
  %25 = zext i16 %24 to i32, !dbg !6050
  %26 = sdiv i32 %21, %25, !dbg !6051
  %27 = mul i32 %26, %18, !dbg !6052
  %28 = ashr i32 %27, %16, !dbg !6053
  br label %29, !dbg !6054

29:                                               ; preds = %9, %12, %8
  %30 = phi i32 [ %6, %8 ], [ %28, %12 ], [ %10, %9 ], !dbg !6022
  ret i32 %30, !dbg !6055
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_show_int_lt_lux(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* nocapture %2) #0 !dbg !6056 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6058, metadata !DIExpression()), !dbg !6066
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !6059, metadata !DIExpression()), !dbg !6066
  call void @llvm.dbg.value(metadata i8* %2, metadata !6060, metadata !DIExpression()), !dbg !6066
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6062, metadata !DIExpression()), !dbg !6067
  %4 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !6068
  %5 = bitcast %struct.list_head** %4 to %struct.i2c_client*, !dbg !6068
  call void @llvm.dbg.value(metadata %struct.i2c_client* %5, metadata !6061, metadata !DIExpression()), !dbg !6066
  %6 = call arm_aapcscc i32 @isl29023_get_mode(%struct.i2c_client* %5) #9, !dbg !6069
  switch i32 %6, label %10 [
    i32 1, label %7
    i32 5, label %7
  ], !dbg !6071

7:                                                ; preds = %3, %3
  %8 = call arm_aapcscc i32 @isl29023_get_int_lt_value(%struct.i2c_client* %5) #9, !dbg !6072
  %9 = call arm_aapcscc i32 (i8*, i8*, ...) @sprintf(i8* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.16, i32 0, i32 0), i32 %8) #9, !dbg !6073
  br label %10, !dbg !6074

10:                                               ; preds = %3, %7
  %11 = phi i32 [ %9, %7 ], [ -5, %3 ], !dbg !6066
  ret i32 %11, !dbg !6075
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_store_int_lt_lux(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* %2, i32 %3) #0 !dbg !6076 {
  %5 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6078, metadata !DIExpression()), !dbg !6095
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !6079, metadata !DIExpression()), !dbg !6095
  call void @llvm.dbg.value(metadata i8* %2, metadata !6080, metadata !DIExpression()), !dbg !6095
  call void @llvm.dbg.value(metadata i32 %3, metadata !6081, metadata !DIExpression()), !dbg !6095
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6083, metadata !DIExpression()), !dbg !6096
  %6 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !6097
  %7 = bitcast %struct.list_head** %6 to %struct.i2c_client*, !dbg !6097
  call void @llvm.dbg.value(metadata %struct.i2c_client* %7, metadata !6082, metadata !DIExpression()), !dbg !6095
  call void @llvm.dbg.value(metadata %struct.i2c_client* %7, metadata !5451, metadata !DIExpression()), !dbg !6098
  call void @llvm.dbg.value(metadata %struct.i2c_client* %7, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !6100
  %8 = getelementptr inbounds %struct.list_head*, %struct.list_head** %6, i32 29, !dbg !6102
  %9 = bitcast %struct.list_head** %8 to i8**, !dbg !6102
  %10 = load i8*, i8** %9, align 4, !dbg !6102
  call void @llvm.dbg.value(metadata i8* %10, metadata !6087, metadata !DIExpression()), !dbg !6095
  %11 = bitcast i32* %5 to i8*, !dbg !6103
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %11) #8, !dbg !6103
  call void @llvm.dbg.value(metadata i32* %5, metadata !6088, metadata !DIExpression(DW_OP_deref)), !dbg !6095
  call void @llvm.dbg.value(metadata i8* %2, metadata !5658, metadata !DIExpression()) #8, !dbg !6104
  call void @llvm.dbg.value(metadata i32 10, metadata !5661, metadata !DIExpression()) #8, !dbg !6104
  call void @llvm.dbg.value(metadata i32* %5, metadata !5662, metadata !DIExpression()) #8, !dbg !6104
  %12 = call arm_aapcscc i32 @_kstrtoul(i8* %2, i32 10, i32* nonnull %5) #7, !dbg !6107
  %13 = icmp slt i32 %12, 0, !dbg !6108
  br i1 %13, label %49, label %14, !dbg !6109

14:                                               ; preds = %4
  %15 = call arm_aapcscc i32 @isl29023_get_mode(%struct.i2c_client* %7) #9, !dbg !6110
  switch i32 %15, label %49 [
    i32 1, label %16
    i32 5, label %16
  ], !dbg !6112

16:                                               ; preds = %14, %14
  %17 = load i32, i32* %5, align 4, !dbg !6113
  call void @llvm.dbg.value(metadata i32 %17, metadata !6088, metadata !DIExpression()), !dbg !6095
  %18 = call arm_aapcscc i32 @isl29023_get_range(%struct.i2c_client* %7) #9, !dbg !6115
  %19 = getelementptr [4 x i32], [4 x i32]* @gain_range, i32 0, i32 %18, !dbg !6116
  %20 = load i32, i32* %19, align 4, !dbg !6116
  %21 = mul i32 %20, 499, !dbg !6117
  %22 = getelementptr inbounds i8, i8* %10, i32 90, !dbg !6118
  %23 = bitcast i8* %22 to i16*, !dbg !6118
  %24 = load i16, i16* %23, align 2, !dbg !6118
  %25 = zext i16 %24 to i32, !dbg !6119
  %26 = sdiv i32 %21, %25, !dbg !6120
  %27 = icmp ugt i32 %17, %26, !dbg !6121
  br i1 %27, label %49, label %28, !dbg !6122

28:                                               ; preds = %16
  call void @llvm.dbg.value(metadata i32 %18, metadata !6090, metadata !DIExpression()), !dbg !6095
  %29 = call arm_aapcscc i32 @isl29023_get_resolution(%struct.i2c_client* %7) #9, !dbg !6123
  %30 = shl i32 %29, 2, !dbg !6124
  %31 = sub i32 16, %30, !dbg !6124
  call void @llvm.dbg.value(metadata i32 %31, metadata !6091, metadata !DIExpression()), !dbg !6095
  call void @llvm.dbg.value(metadata i32 %17, metadata !6088, metadata !DIExpression()), !dbg !6095
  %32 = shl i32 %17, %31, !dbg !6125
  %33 = udiv i32 %32, %26, !dbg !6126
  call void @llvm.dbg.value(metadata i32 %33, metadata !6089, metadata !DIExpression()), !dbg !6095
  call void @llvm.dbg.value(metadata i32 %33, metadata !6089, metadata !DIExpression(DW_OP_constu, 65535, DW_OP_and, DW_OP_stack_value)), !dbg !6095
  %34 = lshr i32 %33, 8, !dbg !6127
  %35 = trunc i32 %34 to i8, !dbg !6128
  call void @llvm.dbg.value(metadata i8 %35, metadata !6094, metadata !DIExpression()), !dbg !6095
  %36 = trunc i32 %33 to i8, !dbg !6129
  call void @llvm.dbg.value(metadata i8 %36, metadata !6093, metadata !DIExpression()), !dbg !6095
  %37 = getelementptr inbounds i8, i8* %10, i32 4, !dbg !6130
  %38 = bitcast i8* %37 to %struct.mutex*, !dbg !6130
  call arm_aapcscc void @mutex_lock(%struct.mutex* %38) #7, !dbg !6131
  %39 = call arm_aapcscc i32 @i2c_smbus_write_byte_data(%struct.i2c_client* %7, i8 zeroext 4, i8 zeroext %36) #7, !dbg !6132
  call void @llvm.dbg.value(metadata i32 %39, metadata !6092, metadata !DIExpression()), !dbg !6095
  %40 = icmp slt i32 %39, 0, !dbg !6133
  br i1 %40, label %41, label %42, !dbg !6135

41:                                               ; preds = %28
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %38) #7, !dbg !6136
  br label %49, !dbg !6138

42:                                               ; preds = %28
  %43 = call arm_aapcscc i32 @i2c_smbus_write_byte_data(%struct.i2c_client* %7, i8 zeroext 5, i8 zeroext %35) #7, !dbg !6139
  call void @llvm.dbg.value(metadata i32 %43, metadata !6092, metadata !DIExpression()), !dbg !6095
  %44 = icmp slt i32 %43, 0, !dbg !6140
  br i1 %44, label %45, label %46, !dbg !6142

45:                                               ; preds = %42
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %38) #7, !dbg !6143
  br label %49, !dbg !6145

46:                                               ; preds = %42
  %47 = getelementptr i8, i8* %10, i32 85, !dbg !6146
  store i8 %35, i8* %47, align 1, !dbg !6147
  %48 = getelementptr i8, i8* %10, i32 84, !dbg !6148
  store i8 %36, i8* %48, align 4, !dbg !6149
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %38) #7, !dbg !6150
  br label %49, !dbg !6151

49:                                               ; preds = %14, %16, %4, %46, %45, %41
  %50 = phi i32 [ %39, %41 ], [ %43, %45 ], [ %3, %46 ], [ -22, %4 ], [ -22, %16 ], [ -5, %14 ], !dbg !6095
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %11) #8, !dbg !6152
  ret i32 %50, !dbg !6152
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_get_int_lt_value(%struct.i2c_client* %0) unnamed_addr #0 !dbg !6153 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !6155, metadata !DIExpression()), !dbg !6161
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5451, metadata !DIExpression()), !dbg !6162
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !6164
  %2 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 9, !dbg !6166
  %3 = load i8*, i8** %2, align 4, !dbg !6166
  call void @llvm.dbg.value(metadata i8* %3, metadata !6156, metadata !DIExpression()), !dbg !6161
  %4 = getelementptr inbounds i8, i8* %3, i32 4, !dbg !6167
  %5 = bitcast i8* %4 to %struct.mutex*, !dbg !6167
  call arm_aapcscc void @mutex_lock(%struct.mutex* %5) #7, !dbg !6168
  %6 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %0, i8 zeroext 4) #7, !dbg !6169
  call void @llvm.dbg.value(metadata i32 %6, metadata !6157, metadata !DIExpression()), !dbg !6161
  %7 = icmp slt i32 %6, 0, !dbg !6170
  br i1 %7, label %8, label %9, !dbg !6172

8:                                                ; preds = %1
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %5) #7, !dbg !6173
  br label %29, !dbg !6175

9:                                                ; preds = %1
  %10 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %0, i8 zeroext 5) #7, !dbg !6176
  call void @llvm.dbg.value(metadata i32 %10, metadata !6158, metadata !DIExpression()), !dbg !6161
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %5) #7, !dbg !6177
  %11 = icmp slt i32 %10, 0, !dbg !6178
  br i1 %11, label %29, label %12, !dbg !6180

12:                                               ; preds = %9
  %13 = call arm_aapcscc i32 @isl29023_get_range(%struct.i2c_client* %0) #9, !dbg !6181
  call void @llvm.dbg.value(metadata i32 %13, metadata !6159, metadata !DIExpression()), !dbg !6161
  %14 = call arm_aapcscc i32 @isl29023_get_resolution(%struct.i2c_client* %0) #9, !dbg !6182
  %15 = shl i32 %14, 2, !dbg !6183
  %16 = sub i32 16, %15, !dbg !6183
  call void @llvm.dbg.value(metadata i32 %16, metadata !6160, metadata !DIExpression()), !dbg !6161
  %17 = shl i32 %10, 8, !dbg !6184
  %18 = or i32 %17, %6, !dbg !6185
  %19 = getelementptr [4 x i32], [4 x i32]* @gain_range, i32 0, i32 %13, !dbg !6186
  %20 = load i32, i32* %19, align 4, !dbg !6186
  %21 = mul i32 %20, 499, !dbg !6187
  %22 = getelementptr inbounds i8, i8* %3, i32 90, !dbg !6188
  %23 = bitcast i8* %22 to i16*, !dbg !6188
  %24 = load i16, i16* %23, align 2, !dbg !6188
  %25 = zext i16 %24 to i32, !dbg !6189
  %26 = sdiv i32 %21, %25, !dbg !6190
  %27 = mul i32 %26, %18, !dbg !6191
  %28 = ashr i32 %27, %16, !dbg !6192
  br label %29, !dbg !6193

29:                                               ; preds = %9, %12, %8
  %30 = phi i32 [ %6, %8 ], [ %28, %12 ], [ %10, %9 ], !dbg !6161
  ret i32 %30, !dbg !6194
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_show_lux(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* nocapture %2) #0 !dbg !6195 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6197, metadata !DIExpression()), !dbg !6205
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !6198, metadata !DIExpression()), !dbg !6205
  call void @llvm.dbg.value(metadata i8* %2, metadata !6199, metadata !DIExpression()), !dbg !6205
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6201, metadata !DIExpression()), !dbg !6206
  %4 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !6207
  %5 = bitcast %struct.list_head** %4 to %struct.i2c_client*, !dbg !6207
  call void @llvm.dbg.value(metadata %struct.i2c_client* %5, metadata !6200, metadata !DIExpression()), !dbg !6205
  %6 = call arm_aapcscc i32 @isl29023_get_power_state(%struct.i2c_client* %5) #9, !dbg !6208
  %7 = icmp eq i32 %6, 0, !dbg !6208
  br i1 %7, label %11, label %8, !dbg !6210

8:                                                ; preds = %3
  %9 = call arm_aapcscc i32 @isl29023_get_adc_value(%struct.i2c_client* %5) #9, !dbg !6211
  %10 = call arm_aapcscc i32 (i8*, i8*, ...) @sprintf(i8* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.16, i32 0, i32 0), i32 %9) #9, !dbg !6212
  br label %11, !dbg !6213

11:                                               ; preds = %3, %8
  %12 = phi i32 [ %10, %8 ], [ -16, %3 ], !dbg !6205
  ret i32 %12, !dbg !6214
}

; Function Attrs: norecurse nounwind readonly uwtable
define internal arm_aapcscc i32 @isl29023_get_power_state(%struct.i2c_client* nocapture readonly %0) unnamed_addr #3 !dbg !6215 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !6217, metadata !DIExpression()), !dbg !6220
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5451, metadata !DIExpression()), !dbg !6221
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !6223
  %2 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 9, !dbg !6225
  %3 = load i8*, i8** %2, align 4, !dbg !6225
  call void @llvm.dbg.value(metadata i8* %3, metadata !6218, metadata !DIExpression()), !dbg !6220
  %4 = getelementptr inbounds i8, i8* %3, i32 80, !dbg !6226
  %5 = load i8, i8* %4, align 4, !dbg !6227
  call void @llvm.dbg.value(metadata i8 %5, metadata !6219, metadata !DIExpression()), !dbg !6220
  %6 = icmp ugt i8 %5, 31, !dbg !6228
  %7 = zext i1 %6 to i32, !dbg !6230
  ret i32 %7, !dbg !6231
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_get_adc_value(%struct.i2c_client* %0) unnamed_addr #0 !dbg !6232 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !6234, metadata !DIExpression()), !dbg !6240
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5451, metadata !DIExpression()), !dbg !6241
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !6243
  %2 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 9, !dbg !6245
  %3 = load i8*, i8** %2, align 4, !dbg !6245
  call void @llvm.dbg.value(metadata i8* %3, metadata !6235, metadata !DIExpression()), !dbg !6240
  %4 = getelementptr inbounds i8, i8* %3, i32 4, !dbg !6246
  %5 = bitcast i8* %4 to %struct.mutex*, !dbg !6246
  call arm_aapcscc void @mutex_lock(%struct.mutex* %5) #7, !dbg !6247
  %6 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %0, i8 zeroext 2) #7, !dbg !6248
  call void @llvm.dbg.value(metadata i32 %6, metadata !6236, metadata !DIExpression()), !dbg !6240
  %7 = icmp slt i32 %6, 0, !dbg !6249
  br i1 %7, label %8, label %9, !dbg !6251

8:                                                ; preds = %1
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %5) #7, !dbg !6252
  br label %29, !dbg !6254

9:                                                ; preds = %1
  %10 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %0, i8 zeroext 3) #7, !dbg !6255
  call void @llvm.dbg.value(metadata i32 %10, metadata !6237, metadata !DIExpression()), !dbg !6240
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %5) #7, !dbg !6256
  %11 = icmp slt i32 %10, 0, !dbg !6257
  br i1 %11, label %29, label %12, !dbg !6259

12:                                               ; preds = %9
  %13 = call arm_aapcscc i32 @isl29023_get_range(%struct.i2c_client* %0) #9, !dbg !6260
  call void @llvm.dbg.value(metadata i32 %13, metadata !6238, metadata !DIExpression()), !dbg !6240
  %14 = call arm_aapcscc i32 @isl29023_get_resolution(%struct.i2c_client* %0) #9, !dbg !6261
  %15 = shl i32 %14, 2, !dbg !6262
  %16 = sub i32 16, %15, !dbg !6262
  call void @llvm.dbg.value(metadata i32 %16, metadata !6239, metadata !DIExpression()), !dbg !6240
  %17 = shl i32 %10, 8, !dbg !6263
  %18 = or i32 %17, %6, !dbg !6264
  %19 = getelementptr [4 x i32], [4 x i32]* @gain_range, i32 0, i32 %13, !dbg !6265
  %20 = load i32, i32* %19, align 4, !dbg !6265
  %21 = mul i32 %20, 499, !dbg !6266
  %22 = getelementptr inbounds i8, i8* %3, i32 90, !dbg !6267
  %23 = bitcast i8* %22 to i16*, !dbg !6267
  %24 = load i16, i16* %23, align 2, !dbg !6267
  %25 = zext i16 %24 to i32, !dbg !6268
  %26 = sdiv i32 %21, %25, !dbg !6269
  %27 = mul i32 %26, %18, !dbg !6270
  %28 = ashr i32 %27, %16, !dbg !6271
  br label %29, !dbg !6272

29:                                               ; preds = %9, %12, %8
  %30 = phi i32 [ %6, %8 ], [ %28, %12 ], [ %10, %9 ], !dbg !6240
  ret i32 %30, !dbg !6273
}

; Function Attrs: nofree nounwind uwtable
define internal arm_aapcscc i32 @isl29023_show_power_state(%struct.device* nocapture readonly %0, %struct.device_attribute* nocapture readnone %1, i8* nocapture %2) #4 !dbg !6274 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6276, metadata !DIExpression()), !dbg !6284
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !6277, metadata !DIExpression()), !dbg !6284
  call void @llvm.dbg.value(metadata i8* %2, metadata !6278, metadata !DIExpression()), !dbg !6284
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6280, metadata !DIExpression()), !dbg !6285
  %4 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !6286
  %5 = bitcast %struct.list_head** %4 to %struct.i2c_client*, !dbg !6286
  call void @llvm.dbg.value(metadata %struct.i2c_client* %5, metadata !6279, metadata !DIExpression()), !dbg !6284
  %6 = call arm_aapcscc i32 @isl29023_get_power_state(%struct.i2c_client* %5) #9, !dbg !6287
  %7 = call arm_aapcscc i32 (i8*, i8*, ...) @sprintf(i8* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.16, i32 0, i32 0), i32 %6) #9, !dbg !6288
  ret i32 %7, !dbg !6289
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_store_power_state(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* %2, i32 %3) #0 !dbg !6290 {
  %5 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6292, metadata !DIExpression()), !dbg !6303
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !6293, metadata !DIExpression()), !dbg !6303
  call void @llvm.dbg.value(metadata i8* %2, metadata !6294, metadata !DIExpression()), !dbg !6303
  call void @llvm.dbg.value(metadata i32 %3, metadata !6295, metadata !DIExpression()), !dbg !6303
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6297, metadata !DIExpression()), !dbg !6304
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6296, metadata !DIExpression(DW_OP_constu, 32, DW_OP_minus, DW_OP_stack_value)), !dbg !6303
  %6 = bitcast i32* %5 to i8*, !dbg !6305
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %6) #8, !dbg !6305
  call void @llvm.dbg.value(metadata i32* %5, metadata !6301, metadata !DIExpression(DW_OP_deref)), !dbg !6303
  call void @llvm.dbg.value(metadata i8* %2, metadata !5658, metadata !DIExpression()) #8, !dbg !6306
  call void @llvm.dbg.value(metadata i32 10, metadata !5661, metadata !DIExpression()) #8, !dbg !6306
  call void @llvm.dbg.value(metadata i32* %5, metadata !5662, metadata !DIExpression()) #8, !dbg !6306
  %7 = call arm_aapcscc i32 @_kstrtoul(i8* %2, i32 10, i32* nonnull %5) #7, !dbg !6309
  %8 = icmp slt i32 %7, 0, !dbg !6310
  %9 = load i32, i32* %5, align 4, !dbg !6311
  call void @llvm.dbg.value(metadata i32 %9, metadata !6301, metadata !DIExpression()), !dbg !6303
  %10 = icmp ugt i32 %9, 1, !dbg !6312
  %11 = or i1 %8, %10, !dbg !6313
  br i1 %11, label %18, label %12, !dbg !6313

12:                                               ; preds = %4
  %13 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !6314
  call void @llvm.dbg.value(metadata %struct.list_head** %13, metadata !6296, metadata !DIExpression()), !dbg !6303
  %14 = bitcast %struct.list_head** %13 to %struct.i2c_client*, !dbg !6314
  call void @llvm.dbg.value(metadata %struct.i2c_client* %14, metadata !6296, metadata !DIExpression()), !dbg !6303
  %15 = call arm_aapcscc i32 @isl29023_set_power_state(%struct.i2c_client* %14, i32 %9) #9, !dbg !6315
  call void @llvm.dbg.value(metadata i32 %15, metadata !6302, metadata !DIExpression()), !dbg !6303
  %16 = icmp eq i32 %15, 0, !dbg !6316
  %17 = select i1 %16, i32 %3, i32 %15, !dbg !6316
  br label %18, !dbg !6317

18:                                               ; preds = %4, %12
  %19 = phi i32 [ %17, %12 ], [ -22, %4 ], !dbg !6303
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %6) #8, !dbg !6318
  ret i32 %19, !dbg !6318
}

; Function Attrs: nofree nounwind uwtable
define internal arm_aapcscc i32 @isl29023_show_mode(%struct.device* nocapture readonly %0, %struct.device_attribute* nocapture readnone %1, i8* nocapture %2) #4 !dbg !6319 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6321, metadata !DIExpression()), !dbg !6329
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !6322, metadata !DIExpression()), !dbg !6329
  call void @llvm.dbg.value(metadata i8* %2, metadata !6323, metadata !DIExpression()), !dbg !6329
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6325, metadata !DIExpression()), !dbg !6330
  %4 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !6331
  %5 = bitcast %struct.list_head** %4 to %struct.i2c_client*, !dbg !6331
  call void @llvm.dbg.value(metadata %struct.i2c_client* %5, metadata !6324, metadata !DIExpression()), !dbg !6329
  %6 = call arm_aapcscc i32 @isl29023_get_mode(%struct.i2c_client* %5) #9, !dbg !6332
  %7 = call arm_aapcscc i32 (i8*, i8*, ...) @sprintf(i8* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.16, i32 0, i32 0), i32 %6) #9, !dbg !6333
  ret i32 %7, !dbg !6334
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_store_mode(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* %2, i32 %3) #0 !dbg !6335 {
  %5 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6337, metadata !DIExpression()), !dbg !6348
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !6338, metadata !DIExpression()), !dbg !6348
  call void @llvm.dbg.value(metadata i8* %2, metadata !6339, metadata !DIExpression()), !dbg !6348
  call void @llvm.dbg.value(metadata i32 %3, metadata !6340, metadata !DIExpression()), !dbg !6348
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6342, metadata !DIExpression()), !dbg !6349
  %6 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !6350
  %7 = bitcast %struct.list_head** %6 to %struct.i2c_client*, !dbg !6350
  call void @llvm.dbg.value(metadata %struct.i2c_client* %7, metadata !6341, metadata !DIExpression()), !dbg !6348
  %8 = bitcast i32* %5 to i8*, !dbg !6351
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %8) #8, !dbg !6351
  call void @llvm.dbg.value(metadata i32* %5, metadata !6346, metadata !DIExpression(DW_OP_deref)), !dbg !6348
  call void @llvm.dbg.value(metadata i8* %2, metadata !5658, metadata !DIExpression()) #8, !dbg !6352
  call void @llvm.dbg.value(metadata i32 10, metadata !5661, metadata !DIExpression()) #8, !dbg !6352
  call void @llvm.dbg.value(metadata i32* %5, metadata !5662, metadata !DIExpression()) #8, !dbg !6352
  %9 = call arm_aapcscc i32 @_kstrtoul(i8* %2, i32 10, i32* nonnull %5) #7, !dbg !6355
  %10 = icmp slt i32 %9, 0, !dbg !6356
  %11 = load i32, i32* %5, align 4, !dbg !6357
  call void @llvm.dbg.value(metadata i32 %11, metadata !6346, metadata !DIExpression()), !dbg !6348
  %12 = icmp ugt i32 %11, 6, !dbg !6358
  %13 = or i1 %10, %12, !dbg !6359
  br i1 %13, label %20, label %14, !dbg !6359

14:                                               ; preds = %4
  %15 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %7, i8 zeroext 0) #7, !dbg !6360
  %16 = load i32, i32* %5, align 4, !dbg !6361
  call void @llvm.dbg.value(metadata i32 %16, metadata !6346, metadata !DIExpression()), !dbg !6348
  %17 = call arm_aapcscc i32 @isl29023_set_mode(%struct.i2c_client* %7, i32 %16) #9, !dbg !6362
  call void @llvm.dbg.value(metadata i32 %17, metadata !6347, metadata !DIExpression()), !dbg !6348
  %18 = icmp slt i32 %17, 0, !dbg !6363
  %19 = select i1 %18, i32 %17, i32 %3, !dbg !6348
  br label %20, !dbg !6348

20:                                               ; preds = %14, %4
  %21 = phi i32 [ -22, %4 ], [ %19, %14 ], !dbg !6348
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %8) #8, !dbg !6365
  ret i32 %21, !dbg !6365
}

; Function Attrs: nofree nounwind uwtable
define internal arm_aapcscc i32 @isl29023_show_resolution(%struct.device* nocapture readonly %0, %struct.device_attribute* nocapture readnone %1, i8* nocapture %2) #4 !dbg !6366 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6368, metadata !DIExpression()), !dbg !6376
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !6369, metadata !DIExpression()), !dbg !6376
  call void @llvm.dbg.value(metadata i8* %2, metadata !6370, metadata !DIExpression()), !dbg !6376
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6372, metadata !DIExpression()), !dbg !6377
  %4 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !6378
  %5 = bitcast %struct.list_head** %4 to %struct.i2c_client*, !dbg !6378
  call void @llvm.dbg.value(metadata %struct.i2c_client* %5, metadata !6371, metadata !DIExpression()), !dbg !6376
  %6 = call arm_aapcscc i32 @isl29023_get_resolution(%struct.i2c_client* %5) #9, !dbg !6379
  %7 = call arm_aapcscc i32 (i8*, i8*, ...) @sprintf(i8* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.16, i32 0, i32 0), i32 %6) #9, !dbg !6380
  ret i32 %7, !dbg !6381
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_store_resolution(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* %2, i32 %3) #0 !dbg !6382 {
  %5 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6384, metadata !DIExpression()), !dbg !6395
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !6385, metadata !DIExpression()), !dbg !6395
  call void @llvm.dbg.value(metadata i8* %2, metadata !6386, metadata !DIExpression()), !dbg !6395
  call void @llvm.dbg.value(metadata i32 %3, metadata !6387, metadata !DIExpression()), !dbg !6395
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6389, metadata !DIExpression()), !dbg !6396
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6388, metadata !DIExpression(DW_OP_constu, 32, DW_OP_minus, DW_OP_stack_value)), !dbg !6395
  %6 = bitcast i32* %5 to i8*, !dbg !6397
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %6) #8, !dbg !6397
  call void @llvm.dbg.value(metadata i32* %5, metadata !6393, metadata !DIExpression(DW_OP_deref)), !dbg !6395
  call void @llvm.dbg.value(metadata i8* %2, metadata !5658, metadata !DIExpression()) #8, !dbg !6398
  call void @llvm.dbg.value(metadata i32 10, metadata !5661, metadata !DIExpression()) #8, !dbg !6398
  call void @llvm.dbg.value(metadata i32* %5, metadata !5662, metadata !DIExpression()) #8, !dbg !6398
  %7 = call arm_aapcscc i32 @_kstrtoul(i8* %2, i32 10, i32* nonnull %5) #7, !dbg !6401
  %8 = icmp slt i32 %7, 0, !dbg !6402
  %9 = load i32, i32* %5, align 4, !dbg !6403
  call void @llvm.dbg.value(metadata i32 %9, metadata !6393, metadata !DIExpression()), !dbg !6395
  %10 = icmp ugt i32 %9, 3, !dbg !6404
  %11 = or i1 %8, %10, !dbg !6405
  br i1 %11, label %18, label %12, !dbg !6405

12:                                               ; preds = %4
  %13 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !6406
  call void @llvm.dbg.value(metadata %struct.list_head** %13, metadata !6388, metadata !DIExpression()), !dbg !6395
  %14 = bitcast %struct.list_head** %13 to %struct.i2c_client*, !dbg !6406
  call void @llvm.dbg.value(metadata %struct.i2c_client* %14, metadata !6388, metadata !DIExpression()), !dbg !6395
  %15 = call arm_aapcscc i32 @isl29023_set_resolution(%struct.i2c_client* %14, i32 %9) #9, !dbg !6407
  call void @llvm.dbg.value(metadata i32 %15, metadata !6394, metadata !DIExpression()), !dbg !6395
  %16 = icmp slt i32 %15, 0, !dbg !6408
  %17 = select i1 %16, i32 %15, i32 %3, !dbg !6395
  br label %18, !dbg !6395

18:                                               ; preds = %12, %4
  %19 = phi i32 [ -22, %4 ], [ %17, %12 ], !dbg !6395
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %6) #8, !dbg !6410
  ret i32 %19, !dbg !6410
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_set_resolution(%struct.i2c_client* %0, i32 %1) unnamed_addr #0 !dbg !6411 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !6413, metadata !DIExpression()), !dbg !6415
  call void @llvm.dbg.value(metadata i32 %1, metadata !6414, metadata !DIExpression()), !dbg !6415
  %3 = trunc i32 %1 to i8, !dbg !6416
  %4 = call arm_aapcscc i32 @__isl29023_write_reg(%struct.i2c_client* %0, i32 1, i8 zeroext 12, i8 zeroext 2, i8 zeroext %3) #9, !dbg !6417
  ret i32 %4, !dbg !6418
}

; Function Attrs: nofree nounwind uwtable
define internal arm_aapcscc i32 @isl29023_show_range(%struct.device* nocapture readonly %0, %struct.device_attribute* nocapture readnone %1, i8* nocapture %2) #4 !dbg !6419 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6421, metadata !DIExpression()), !dbg !6429
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !6422, metadata !DIExpression()), !dbg !6429
  call void @llvm.dbg.value(metadata i8* %2, metadata !6423, metadata !DIExpression()), !dbg !6429
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6425, metadata !DIExpression()), !dbg !6430
  %4 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !6431
  %5 = bitcast %struct.list_head** %4 to %struct.i2c_client*, !dbg !6431
  call void @llvm.dbg.value(metadata %struct.i2c_client* %5, metadata !6424, metadata !DIExpression()), !dbg !6429
  %6 = call arm_aapcscc i32 @isl29023_get_range(%struct.i2c_client* %5) #9, !dbg !6432
  %7 = call arm_aapcscc i32 (i8*, i8*, ...) @sprintf(i8* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.13, i32 0, i32 0), i32 %6) #9, !dbg !6433
  ret i32 %7, !dbg !6434
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_store_range(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* %2, i32 %3) #0 !dbg !6435 {
  %5 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6437, metadata !DIExpression()), !dbg !6448
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !6438, metadata !DIExpression()), !dbg !6448
  call void @llvm.dbg.value(metadata i8* %2, metadata !6439, metadata !DIExpression()), !dbg !6448
  call void @llvm.dbg.value(metadata i32 %3, metadata !6440, metadata !DIExpression()), !dbg !6448
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6442, metadata !DIExpression()), !dbg !6449
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6441, metadata !DIExpression(DW_OP_constu, 32, DW_OP_minus, DW_OP_stack_value)), !dbg !6448
  %6 = bitcast i32* %5 to i8*, !dbg !6450
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %6) #8, !dbg !6450
  call void @llvm.dbg.value(metadata i32* %5, metadata !6446, metadata !DIExpression(DW_OP_deref)), !dbg !6448
  call void @llvm.dbg.value(metadata i8* %2, metadata !5658, metadata !DIExpression()) #8, !dbg !6451
  call void @llvm.dbg.value(metadata i32 10, metadata !5661, metadata !DIExpression()) #8, !dbg !6451
  call void @llvm.dbg.value(metadata i32* %5, metadata !5662, metadata !DIExpression()) #8, !dbg !6451
  %7 = call arm_aapcscc i32 @_kstrtoul(i8* %2, i32 10, i32* nonnull %5) #7, !dbg !6454
  %8 = icmp slt i32 %7, 0, !dbg !6455
  %9 = load i32, i32* %5, align 4, !dbg !6456
  call void @llvm.dbg.value(metadata i32 %9, metadata !6446, metadata !DIExpression()), !dbg !6448
  %10 = icmp ugt i32 %9, 3, !dbg !6457
  %11 = or i1 %8, %10, !dbg !6458
  br i1 %11, label %18, label %12, !dbg !6458

12:                                               ; preds = %4
  %13 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !6459
  call void @llvm.dbg.value(metadata %struct.list_head** %13, metadata !6441, metadata !DIExpression()), !dbg !6448
  %14 = bitcast %struct.list_head** %13 to %struct.i2c_client*, !dbg !6459
  call void @llvm.dbg.value(metadata %struct.i2c_client* %14, metadata !6441, metadata !DIExpression()), !dbg !6448
  %15 = call arm_aapcscc i32 @isl29023_set_range(%struct.i2c_client* %14, i32 %9) #9, !dbg !6460
  call void @llvm.dbg.value(metadata i32 %15, metadata !6447, metadata !DIExpression()), !dbg !6448
  %16 = icmp slt i32 %15, 0, !dbg !6461
  %17 = select i1 %16, i32 %15, i32 %3, !dbg !6448
  br label %18, !dbg !6448

18:                                               ; preds = %12, %4
  %19 = phi i32 [ -22, %4 ], [ %17, %12 ], !dbg !6448
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %6) #8, !dbg !6463
  ret i32 %19, !dbg !6463
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_set_range(%struct.i2c_client* %0, i32 %1) unnamed_addr #0 !dbg !6464 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !6466, metadata !DIExpression()), !dbg !6468
  call void @llvm.dbg.value(metadata i32 %1, metadata !6467, metadata !DIExpression()), !dbg !6468
  %3 = trunc i32 %1 to i8, !dbg !6469
  %4 = call arm_aapcscc i32 @__isl29023_write_reg(%struct.i2c_client* %0, i32 1, i8 zeroext 3, i8 zeroext 0, i8 zeroext %3) #9, !dbg !6470
  ret i32 %4, !dbg !6471
}

; Function Attrs: nofree nounwind uwtable
define internal arm_aapcscc i32 @isl29023_show_int_persists(%struct.device* nocapture readonly %0, %struct.device_attribute* nocapture readnone %1, i8* nocapture %2) #4 !dbg !6472 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6474, metadata !DIExpression()), !dbg !6482
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !6475, metadata !DIExpression()), !dbg !6482
  call void @llvm.dbg.value(metadata i8* %2, metadata !6476, metadata !DIExpression()), !dbg !6482
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6478, metadata !DIExpression()), !dbg !6483
  %4 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !6484
  %5 = bitcast %struct.list_head** %4 to %struct.i2c_client*, !dbg !6484
  call void @llvm.dbg.value(metadata %struct.i2c_client* %5, metadata !6477, metadata !DIExpression()), !dbg !6482
  %6 = call arm_aapcscc i32 @isl29023_get_int_persists(%struct.i2c_client* %5) #9, !dbg !6485
  %7 = call arm_aapcscc i32 (i8*, i8*, ...) @sprintf(i8* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.13, i32 0, i32 0), i32 %6) #9, !dbg !6486
  ret i32 %7, !dbg !6487
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_store_int_persists(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* %2, i32 %3) #0 !dbg !6488 {
  %5 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6490, metadata !DIExpression()), !dbg !6501
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !6491, metadata !DIExpression()), !dbg !6501
  call void @llvm.dbg.value(metadata i8* %2, metadata !6492, metadata !DIExpression()), !dbg !6501
  call void @llvm.dbg.value(metadata i32 %3, metadata !6493, metadata !DIExpression()), !dbg !6501
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6495, metadata !DIExpression()), !dbg !6502
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !6494, metadata !DIExpression(DW_OP_constu, 32, DW_OP_minus, DW_OP_stack_value)), !dbg !6501
  %6 = bitcast i32* %5 to i8*, !dbg !6503
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %6) #8, !dbg !6503
  call void @llvm.dbg.value(metadata i32* %5, metadata !6499, metadata !DIExpression(DW_OP_deref)), !dbg !6501
  call void @llvm.dbg.value(metadata i8* %2, metadata !5658, metadata !DIExpression()) #8, !dbg !6504
  call void @llvm.dbg.value(metadata i32 10, metadata !5661, metadata !DIExpression()) #8, !dbg !6504
  call void @llvm.dbg.value(metadata i32* %5, metadata !5662, metadata !DIExpression()) #8, !dbg !6504
  %7 = call arm_aapcscc i32 @_kstrtoul(i8* %2, i32 10, i32* nonnull %5) #7, !dbg !6507
  %8 = icmp slt i32 %7, 0, !dbg !6508
  %9 = load i32, i32* %5, align 4, !dbg !6509
  call void @llvm.dbg.value(metadata i32 %9, metadata !6499, metadata !DIExpression()), !dbg !6501
  %10 = icmp ugt i32 %9, 3, !dbg !6510
  %11 = or i1 %8, %10, !dbg !6511
  br i1 %11, label %18, label %12, !dbg !6511

12:                                               ; preds = %4
  %13 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !6512
  call void @llvm.dbg.value(metadata %struct.list_head** %13, metadata !6494, metadata !DIExpression()), !dbg !6501
  %14 = bitcast %struct.list_head** %13 to %struct.i2c_client*, !dbg !6512
  call void @llvm.dbg.value(metadata %struct.i2c_client* %14, metadata !6494, metadata !DIExpression()), !dbg !6501
  %15 = call arm_aapcscc i32 @isl29023_set_int_persists(%struct.i2c_client* %14, i32 %9) #9, !dbg !6513
  call void @llvm.dbg.value(metadata i32 %15, metadata !6500, metadata !DIExpression()), !dbg !6501
  %16 = icmp slt i32 %15, 0, !dbg !6514
  %17 = select i1 %16, i32 %15, i32 %3, !dbg !6501
  br label %18, !dbg !6501

18:                                               ; preds = %12, %4
  %19 = phi i32 [ -22, %4 ], [ %17, %12 ], !dbg !6501
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %6) #8, !dbg !6516
  ret i32 %19, !dbg !6516
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_set_int_persists(%struct.i2c_client* %0, i32 %1) unnamed_addr #0 !dbg !6517 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !6519, metadata !DIExpression()), !dbg !6521
  call void @llvm.dbg.value(metadata i32 %1, metadata !6520, metadata !DIExpression()), !dbg !6521
  %3 = trunc i32 %1 to i8, !dbg !6522
  %4 = call arm_aapcscc i32 @__isl29023_write_reg(%struct.i2c_client* %0, i32 0, i8 zeroext 3, i8 zeroext 0, i8 zeroext %3) #9, !dbg !6523
  ret i32 %4, !dbg !6524
}

; Function Attrs: norecurse nounwind readonly uwtable
define internal arm_aapcscc i32 @isl29023_get_int_persists(%struct.i2c_client* nocapture readonly %0) unnamed_addr #3 !dbg !6525 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !6527, metadata !DIExpression()), !dbg !6528
  %2 = call arm_aapcscc i32 @__isl29023_read_reg(%struct.i2c_client* %0, i32 0, i8 zeroext 3, i8 zeroext 0) #9, !dbg !6529
  ret i32 %2, !dbg !6530
}

declare !dbg !4118 dso_local arm_aapcscc %struct.irq_data* @irq_get_irq_data(i32) local_unnamed_addr #1

declare !dbg !4121 dso_local arm_aapcscc %struct.regulator* @devm_regulator_get(%struct.device*, i8*) local_unnamed_addr #1

declare !dbg !4127 dso_local arm_aapcscc i32 @regulator_enable(%struct.regulator*) local_unnamed_addr #1

declare !dbg !4130 dso_local arm_aapcscc void @dev_err(%struct.device*, i8*, ...) local_unnamed_addr #1

declare !dbg !4433 dso_local arm_aapcscc i32 @of_property_read_variable_u32_array(%struct.device_node*, i8*, i32*, i32, i32) local_unnamed_addr #1

declare !dbg !4438 dso_local arm_aapcscc %struct.property* @of_find_property(%struct.device_node*, i8*, i32*) local_unnamed_addr #1

declare !dbg !4444 dso_local arm_aapcscc noalias i8* @kmem_cache_alloc(%struct.kmem_cache*, i32) local_unnamed_addr #1

; Function Attrs: nofree nounwind
declare dso_local arm_aapcscc i32 @snprintf(i8* noalias nocapture, i32, i8* nocapture readonly, ...) local_unnamed_addr #6

declare dso_local arm_aapcscc void @__mutex_init(%struct.mutex*, i8*, %struct.lock_class_key*) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_init_client(%struct.i2c_client* %0) unnamed_addr #0 !dbg !6531 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !6533, metadata !DIExpression()), !dbg !6540
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5451, metadata !DIExpression()), !dbg !6541
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5458, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !6543
  %2 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 9, !dbg !6545
  %3 = load i8*, i8** %2, align 4, !dbg !6545
  call void @llvm.dbg.value(metadata i8* %3, metadata !6534, metadata !DIExpression()), !dbg !6540
  call void @llvm.dbg.value(metadata i32 0, metadata !6535, metadata !DIExpression()), !dbg !6540
  %4 = getelementptr inbounds i8, i8* %3, i32 80, !dbg !6546
  br label %5, !dbg !6547

5:                                                ; preds = %10, %1
  %6 = phi i32 [ 0, %1 ], [ %13, %10 ]
  call void @llvm.dbg.value(metadata i32 %6, metadata !6535, metadata !DIExpression()), !dbg !6540
  %7 = trunc i32 %6 to i8, !dbg !6548
  %8 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %0, i8 zeroext %7) #7, !dbg !6549
  call void @llvm.dbg.value(metadata i32 %8, metadata !6536, metadata !DIExpression()), !dbg !6546
  %9 = icmp slt i32 %8, 0, !dbg !6550
  br i1 %9, label %24, label %10, !dbg !6552

10:                                               ; preds = %5
  %11 = trunc i32 %8 to i8, !dbg !6553
  %12 = getelementptr i8, i8* %4, i32 %6, !dbg !6554
  store i8 %11, i8* %12, align 1, !dbg !6555
  %13 = add nuw nsw i32 %6, 1, !dbg !6556
  call void @llvm.dbg.value(metadata i32 %13, metadata !6535, metadata !DIExpression()), !dbg !6540
  %14 = icmp eq i32 %13, 8, !dbg !6557
  br i1 %14, label %15, label %5, !dbg !6547, !llvm.loop !6558

15:                                               ; preds = %10
  %16 = call arm_aapcscc i32 @isl29023_set_int_persists(%struct.i2c_client* %0, i32 2) #9, !dbg !6560
  %17 = call arm_aapcscc i32 @isl29023_set_int_ht(%struct.i2c_client* %0, i32 65535) #9, !dbg !6561
  %18 = call arm_aapcscc i32 @isl29023_set_int_lt(%struct.i2c_client* %0, i32 0) #9, !dbg !6562
  %19 = call arm_aapcscc i32 @isl29023_set_range(%struct.i2c_client* %0, i32 2) #9, !dbg !6563
  %20 = call arm_aapcscc i32 @isl29023_set_resolution(%struct.i2c_client* %0, i32 0) #9, !dbg !6564
  %21 = call arm_aapcscc i32 @isl29023_set_mode(%struct.i2c_client* %0, i32 1) #9, !dbg !6565
  %22 = call arm_aapcscc i32 @isl29023_set_int_flag(%struct.i2c_client* %0, i32 0) #9, !dbg !6566
  %23 = call arm_aapcscc i32 @isl29023_set_power_state(%struct.i2c_client* %0, i32 0) #9, !dbg !6567
  br label %24, !dbg !6568

24:                                               ; preds = %5, %15
  %25 = phi i32 [ 0, %15 ], [ -19, %5 ], !dbg !6540
  ret i32 %25, !dbg !6569
}

declare !dbg !4135 dso_local arm_aapcscc i32 @sysfs_create_group(%struct.kobject*, %struct.attribute_group*) local_unnamed_addr #1

declare !dbg !4138 dso_local arm_aapcscc %struct.input_dev* @input_allocate_device() local_unnamed_addr #1

declare !dbg !4415 dso_local arm_aapcscc void @input_set_abs_params(%struct.input_dev*, i32, i32, i32, i32, i32) local_unnamed_addr #1

declare !dbg !4418 dso_local arm_aapcscc i32 @input_register_device(%struct.input_dev*) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @isl29023_irq_handler(i32 %0, i8* %1) #0 !dbg !6570 {
  call void @llvm.dbg.value(metadata i32 %0, metadata !6572, metadata !DIExpression()), !dbg !6576
  call void @llvm.dbg.value(metadata i8* %1, metadata !6573, metadata !DIExpression()), !dbg !6576
  call void @llvm.dbg.value(metadata i8* %1, metadata !6574, metadata !DIExpression()), !dbg !6576
  %3 = bitcast i8* %1 to %struct.i2c_client**, !dbg !6577
  %4 = load %struct.i2c_client*, %struct.i2c_client** %3, align 4, !dbg !6577
  %5 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %4, i8 zeroext 0) #7, !dbg !6578
  call void @llvm.dbg.value(metadata i32 %5, metadata !6575, metadata !DIExpression()), !dbg !6576
  %6 = and i32 %5, 4, !dbg !6579
  %7 = icmp eq i32 %6, 0, !dbg !6579
  br i1 %7, label %15, label %8, !dbg !6581

8:                                                ; preds = %2
  call void @llvm.dbg.value(metadata i8* %1, metadata !6574, metadata !DIExpression()), !dbg !6576
  %9 = getelementptr inbounds i8, i8* %1, i32 44, !dbg !6582
  %10 = bitcast i8* %9 to %struct.workqueue_struct**, !dbg !6582
  %11 = load %struct.workqueue_struct*, %struct.workqueue_struct** %10, align 4, !dbg !6582
  %12 = getelementptr inbounds i8, i8* %1, i32 28, !dbg !6583
  %13 = bitcast i8* %12 to %struct.work_struct*, !dbg !6583
  call void @llvm.dbg.value(metadata %struct.workqueue_struct* %11, metadata !6584, metadata !DIExpression()) #8, !dbg !6590
  call void @llvm.dbg.value(metadata %struct.work_struct* %13, metadata !6589, metadata !DIExpression()) #8, !dbg !6590
  %14 = call arm_aapcscc zeroext i1 @queue_work_on(i32 4, %struct.workqueue_struct* %11, %struct.work_struct* %13) #7, !dbg !6592
  br label %15, !dbg !6593

15:                                               ; preds = %2, %8
  %16 = phi i32 [ 1, %8 ], [ 0, %2 ], !dbg !6576
  ret i32 %16, !dbg !6594
}

declare !dbg !4419 dso_local arm_aapcscc i32 @request_threaded_irq(i32, i32 (i32, i8*)*, i32 (i32, i8*)*, i32, i8*, i8*) local_unnamed_addr #1

declare dso_local arm_aapcscc %struct.workqueue_struct* @__alloc_workqueue_key(i8*, i32, i32, %struct.lock_class_key*, i8*, ...) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc void @isl29023_work(%struct.work_struct* nocapture %0) #0 !dbg !6595 {
  call void @llvm.dbg.value(metadata %struct.work_struct* %0, metadata !6597, metadata !DIExpression()), !dbg !6605
  call void @llvm.dbg.value(metadata %struct.work_struct* %0, metadata !6599, metadata !DIExpression()), !dbg !6606
  %2 = getelementptr %struct.work_struct, %struct.work_struct* %0, i32 -2, i32 1, !dbg !6607
  %3 = bitcast %struct.list_head* %2 to %struct.isl29023_data*, !dbg !6607
  call void @llvm.dbg.value(metadata %struct.isl29023_data* %3, metadata !6598, metadata !DIExpression()), !dbg !6605
  %4 = bitcast %struct.list_head* %2 to %struct.i2c_client**, !dbg !6608
  %5 = load %struct.i2c_client*, %struct.i2c_client** %4, align 4, !dbg !6608
  call void @llvm.dbg.value(metadata %struct.i2c_client* %5, metadata !6603, metadata !DIExpression()), !dbg !6605
  %6 = call arm_aapcscc i32 @isl29023_set_int_flag(%struct.i2c_client* %5, i32 0) #9, !dbg !6609
  %7 = call arm_aapcscc i32 @isl29023_get_mode(%struct.i2c_client* %5) #9, !dbg !6610
  %8 = trunc i32 %7 to i8, !dbg !6610
  %9 = getelementptr inbounds %struct.isl29023_data, %struct.isl29023_data* %3, i32 0, i32 8, !dbg !6611
  store i8 %8, i8* %9, align 1, !dbg !6612
  %10 = call arm_aapcscc i32 @isl29023_get_adc_value(%struct.i2c_client* %5) #9, !dbg !6613
  call void @llvm.dbg.value(metadata i32 %10, metadata !6604, metadata !DIExpression()), !dbg !6605
  %11 = call arm_aapcscc i32 @isl29023_set_power_state(%struct.i2c_client* %5, i32 0) #9, !dbg !6614
  %12 = load i8, i8* %9, align 1, !dbg !6615
  %13 = zext i8 %12 to i32, !dbg !6616
  %14 = call arm_aapcscc i32 @isl29023_set_mode(%struct.i2c_client* %5, i32 %13) #9, !dbg !6617
  call arm_aapcscc void @msleep(i32 100) #7, !dbg !6618
  %15 = getelementptr inbounds %struct.list_head, %struct.list_head* %2, i32 3, !dbg !6619
  %16 = bitcast %struct.list_head* %15 to %struct.input_dev**, !dbg !6619
  %17 = load %struct.input_dev*, %struct.input_dev** %16, align 4, !dbg !6619
  call void @llvm.dbg.value(metadata %struct.input_dev* %17, metadata !6620, metadata !DIExpression()) #8, !dbg !6627
  call void @llvm.dbg.value(metadata i32 40, metadata !6625, metadata !DIExpression()) #8, !dbg !6627
  call void @llvm.dbg.value(metadata i32 %10, metadata !6626, metadata !DIExpression()) #8, !dbg !6627
  call arm_aapcscc void @input_event(%struct.input_dev* %17, i32 3, i32 40, i32 %10) #7, !dbg !6629
  %18 = load %struct.input_dev*, %struct.input_dev** %16, align 4, !dbg !6630
  call void @llvm.dbg.value(metadata %struct.input_dev* %18, metadata !6631, metadata !DIExpression()) #8, !dbg !6634
  call arm_aapcscc void @input_event(%struct.input_dev* %18, i32 0, i32 0, i32 0) #7, !dbg !6636
  ret void, !dbg !6637
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.label(metadata) #2

declare !dbg !4425 dso_local arm_aapcscc void @_dev_info(%struct.device*, i8*, ...) local_unnamed_addr #1

declare !dbg !4493 dso_local arm_aapcscc void @msleep(i32) local_unnamed_addr #1

declare !dbg !4497 dso_local arm_aapcscc void @input_event(%struct.input_dev*, i32, i32, i32) local_unnamed_addr #1

declare !dbg !4464 dso_local arm_aapcscc zeroext i1 @queue_work_on(i32, %struct.workqueue_struct*, %struct.work_struct*) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local arm_aapcscc void @cleanup_module() #0 section ".exit.text" !dbg !6638 {
  call arm_aapcscc void @i2c_del_driver(%struct.i2c_driver* nonnull @isl29023_driver) #7, !dbg !6639
  ret void, !dbg !6640
}

declare !dbg !4510 dso_local arm_aapcscc void @i2c_del_driver(%struct.i2c_driver*) local_unnamed_addr #1

attributes #0 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-builtin-bcmp" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "null-pointer-is-valid"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+soft-float,-crypto,-d32,-dotprod,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fp64,-fpregs,-fullfp16,-mve,-mve.fp,-neon,-thumb-mode,-vfp2,-vfp2sp,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" "unsafe-fp-math"="false" "use-soft-float"="true" }
attributes #1 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-builtin-bcmp" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "null-pointer-is-valid"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+soft-float,-crypto,-d32,-dotprod,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fp64,-fpregs,-fullfp16,-mve,-mve.fp,-neon,-thumb-mode,-vfp2,-vfp2sp,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" "unsafe-fp-math"="false" "use-soft-float"="true" }
attributes #2 = { nounwind readnone speculatable willreturn }
attributes #3 = { norecurse nounwind readonly uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-builtin-bcmp" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "null-pointer-is-valid"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+soft-float,-crypto,-d32,-dotprod,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fp64,-fpregs,-fullfp16,-mve,-mve.fp,-neon,-thumb-mode,-vfp2,-vfp2sp,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" "unsafe-fp-math"="false" "use-soft-float"="true" }
attributes #4 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-builtin-bcmp" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "null-pointer-is-valid"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+soft-float,-crypto,-d32,-dotprod,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fp64,-fpregs,-fullfp16,-mve,-mve.fp,-neon,-thumb-mode,-vfp2,-vfp2sp,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" "unsafe-fp-math"="false" "use-soft-float"="true" }
attributes #5 = { argmemonly nounwind willreturn }
attributes #6 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-builtin-bcmp" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "null-pointer-is-valid"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+soft-float,-crypto,-d32,-dotprod,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fp64,-fpregs,-fullfp16,-mve,-mve.fp,-neon,-thumb-mode,-vfp2,-vfp2sp,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" "unsafe-fp-math"="false" "use-soft-float"="true" }
attributes #7 = { nounwind "no-builtin-bcmp" }
attributes #8 = { nounwind }
attributes #9 = { "no-builtin-bcmp" }

!llvm.dbg.cu = !{!2, !4602}
!llvm.ident = !{!5145, !5145}
!llvm.module.flags = !{!5146, !5147, !5148, !5149}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_author8", scope: !2, file: !4480, line: 1069, type: !4597, isLocal: true, isDefinition: true, align: 8)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "clang version 10.0.1 ", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !202, globals: !4513, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/home/swb/pdg/arm_drivers/isl29023.c", directory: "/home/swb/ldr-linux")
!4 = !{!5, !13, !19, !25, !30, !35, !44, !51, !57, !65, !71, !77, !85, !91, !101, !108, !116, !122, !127, !144, !176, !181}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "module_state", file: !6, line: 277, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "./include/linux/module.h", directory: "/home/swb/ldr-linux")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12}
!9 = !DIEnumerator(name: "MODULE_STATE_LIVE", value: 0, isUnsigned: true)
!10 = !DIEnumerator(name: "MODULE_STATE_COMING", value: 1, isUnsigned: true)
!11 = !DIEnumerator(name: "MODULE_STATE_GOING", value: 2, isUnsigned: true)
!12 = !DIEnumerator(name: "MODULE_STATE_UNFORMED", value: 3, isUnsigned: true)
!13 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "kobj_ns_type", file: !14, line: 27, baseType: !7, size: 32, elements: !15)
!14 = !DIFile(filename: "./include/linux/kobject_ns.h", directory: "/home/swb/ldr-linux")
!15 = !{!16, !17, !18}
!16 = !DIEnumerator(name: "KOBJ_NS_TYPE_NONE", value: 0, isUnsigned: true)
!17 = !DIEnumerator(name: "KOBJ_NS_TYPE_NET", value: 1, isUnsigned: true)
!18 = !DIEnumerator(name: "KOBJ_NS_TYPES", value: 2, isUnsigned: true)
!19 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "quota_type", file: !20, line: 54, baseType: !7, size: 32, elements: !21)
!20 = !DIFile(filename: "./include/linux/quota.h", directory: "/home/swb/ldr-linux")
!21 = !{!22, !23, !24}
!22 = !DIEnumerator(name: "USRQUOTA", value: 0, isUnsigned: true)
!23 = !DIEnumerator(name: "GRPQUOTA", value: 1, isUnsigned: true)
!24 = !DIEnumerator(name: "PRJQUOTA", value: 2, isUnsigned: true)
!25 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "hrtimer_restart", file: !26, line: 43, baseType: !7, size: 32, elements: !27)
!26 = !DIFile(filename: "./include/linux/hrtimer.h", directory: "/home/swb/ldr-linux")
!27 = !{!28, !29}
!28 = !DIEnumerator(name: "HRTIMER_NORESTART", value: 0, isUnsigned: true)
!29 = !DIEnumerator(name: "HRTIMER_RESTART", value: 1, isUnsigned: true)
!30 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "timespec_type", file: !31, line: 15, baseType: !7, size: 32, elements: !32)
!31 = !DIFile(filename: "./include/linux/restart_block.h", directory: "/home/swb/ldr-linux")
!32 = !{!33, !34}
!33 = !DIEnumerator(name: "TT_NONE", value: 0, isUnsigned: true)
!34 = !DIEnumerator(name: "TT_NATIVE", value: 1, isUnsigned: true)
!35 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "rw_hint", file: !36, line: 279, baseType: !7, size: 32, elements: !37)
!36 = !DIFile(filename: "./include/linux/fs.h", directory: "/home/swb/ldr-linux")
!37 = !{!38, !39, !40, !41, !42, !43}
!38 = !DIEnumerator(name: "WRITE_LIFE_NOT_SET", value: 0, isUnsigned: true)
!39 = !DIEnumerator(name: "WRITE_LIFE_NONE", value: 1, isUnsigned: true)
!40 = !DIEnumerator(name: "WRITE_LIFE_SHORT", value: 2, isUnsigned: true)
!41 = !DIEnumerator(name: "WRITE_LIFE_MEDIUM", value: 3, isUnsigned: true)
!42 = !DIEnumerator(name: "WRITE_LIFE_LONG", value: 4, isUnsigned: true)
!43 = !DIEnumerator(name: "WRITE_LIFE_EXTREME", value: 5, isUnsigned: true)
!44 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "migrate_mode", file: !45, line: 15, baseType: !7, size: 32, elements: !46)
!45 = !DIFile(filename: "./include/linux/migrate_mode.h", directory: "/home/swb/ldr-linux")
!46 = !{!47, !48, !49, !50}
!47 = !DIEnumerator(name: "MIGRATE_ASYNC", value: 0, isUnsigned: true)
!48 = !DIEnumerator(name: "MIGRATE_SYNC_LIGHT", value: 1, isUnsigned: true)
!49 = !DIEnumerator(name: "MIGRATE_SYNC", value: 2, isUnsigned: true)
!50 = !DIEnumerator(name: "MIGRATE_SYNC_NO_COPY", value: 3, isUnsigned: true)
!51 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "rcu_sync_type", file: !52, line: 29, baseType: !7, size: 32, elements: !53)
!52 = !DIFile(filename: "./include/linux/rcu_sync.h", directory: "/home/swb/ldr-linux")
!53 = !{!54, !55, !56}
!54 = !DIEnumerator(name: "RCU_SYNC", value: 0, isUnsigned: true)
!55 = !DIEnumerator(name: "RCU_SCHED_SYNC", value: 1, isUnsigned: true)
!56 = !DIEnumerator(name: "RCU_BH_SYNC", value: 2, isUnsigned: true)
!57 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "pid_type", file: !58, line: 7, baseType: !7, size: 32, elements: !59)
!58 = !DIFile(filename: "./include/linux/pid.h", directory: "/home/swb/ldr-linux")
!59 = !{!60, !61, !62, !63, !64}
!60 = !DIEnumerator(name: "PIDTYPE_PID", value: 0, isUnsigned: true)
!61 = !DIEnumerator(name: "PIDTYPE_PGID", value: 1, isUnsigned: true)
!62 = !DIEnumerator(name: "PIDTYPE_SID", value: 2, isUnsigned: true)
!63 = !DIEnumerator(name: "PIDTYPE_MAX", value: 3, isUnsigned: true)
!64 = !DIEnumerator(name: "__PIDTYPE_TGID", value: 4, isUnsigned: true)
!65 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "probe_type", file: !66, line: 227, baseType: !7, size: 32, elements: !67)
!66 = !DIFile(filename: "./include/linux/device.h", directory: "/home/swb/ldr-linux")
!67 = !{!68, !69, !70}
!68 = !DIEnumerator(name: "PROBE_DEFAULT_STRATEGY", value: 0, isUnsigned: true)
!69 = !DIEnumerator(name: "PROBE_PREFER_ASYNCHRONOUS", value: 1, isUnsigned: true)
!70 = !DIEnumerator(name: "PROBE_FORCE_SYNCHRONOUS", value: 2, isUnsigned: true)
!71 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "dl_dev_state", file: !66, line: 793, baseType: !7, size: 32, elements: !72)
!72 = !{!73, !74, !75, !76}
!73 = !DIEnumerator(name: "DL_DEV_NO_DRIVER", value: 0, isUnsigned: true)
!74 = !DIEnumerator(name: "DL_DEV_PROBING", value: 1, isUnsigned: true)
!75 = !DIEnumerator(name: "DL_DEV_DRIVER_BOUND", value: 2, isUnsigned: true)
!76 = !DIEnumerator(name: "DL_DEV_UNBINDING", value: 3, isUnsigned: true)
!77 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "rpm_request", file: !78, line: 530, baseType: !7, size: 32, elements: !79)
!78 = !DIFile(filename: "./include/linux/pm.h", directory: "/home/swb/ldr-linux")
!79 = !{!80, !81, !82, !83, !84}
!80 = !DIEnumerator(name: "RPM_REQ_NONE", value: 0, isUnsigned: true)
!81 = !DIEnumerator(name: "RPM_REQ_IDLE", value: 1, isUnsigned: true)
!82 = !DIEnumerator(name: "RPM_REQ_SUSPEND", value: 2, isUnsigned: true)
!83 = !DIEnumerator(name: "RPM_REQ_AUTOSUSPEND", value: 3, isUnsigned: true)
!84 = !DIEnumerator(name: "RPM_REQ_RESUME", value: 4, isUnsigned: true)
!85 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "rpm_status", file: !78, line: 508, baseType: !7, size: 32, elements: !86)
!86 = !{!87, !88, !89, !90}
!87 = !DIEnumerator(name: "RPM_ACTIVE", value: 0, isUnsigned: true)
!88 = !DIEnumerator(name: "RPM_RESUMING", value: 1, isUnsigned: true)
!89 = !DIEnumerator(name: "RPM_SUSPENDED", value: 2, isUnsigned: true)
!90 = !DIEnumerator(name: "RPM_SUSPENDING", value: 3, isUnsigned: true)
!91 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "irq_domain_bus_token", file: !92, line: 73, baseType: !7, size: 32, elements: !93)
!92 = !DIFile(filename: "./include/linux/irqdomain.h", directory: "/home/swb/ldr-linux")
!93 = !{!94, !95, !96, !97, !98, !99, !100}
!94 = !DIEnumerator(name: "DOMAIN_BUS_ANY", value: 0, isUnsigned: true)
!95 = !DIEnumerator(name: "DOMAIN_BUS_WIRED", value: 1, isUnsigned: true)
!96 = !DIEnumerator(name: "DOMAIN_BUS_PCI_MSI", value: 2, isUnsigned: true)
!97 = !DIEnumerator(name: "DOMAIN_BUS_PLATFORM_MSI", value: 3, isUnsigned: true)
!98 = !DIEnumerator(name: "DOMAIN_BUS_NEXUS", value: 4, isUnsigned: true)
!99 = !DIEnumerator(name: "DOMAIN_BUS_IPI", value: 5, isUnsigned: true)
!100 = !DIEnumerator(name: "DOMAIN_BUS_FSL_MC_MSI", value: 6, isUnsigned: true)
!101 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "irqchip_irq_state", file: !102, line: 419, baseType: !7, size: 32, elements: !103)
!102 = !DIFile(filename: "./include/linux/interrupt.h", directory: "/home/swb/ldr-linux")
!103 = !{!104, !105, !106, !107}
!104 = !DIEnumerator(name: "IRQCHIP_STATE_PENDING", value: 0, isUnsigned: true)
!105 = !DIEnumerator(name: "IRQCHIP_STATE_ACTIVE", value: 1, isUnsigned: true)
!106 = !DIEnumerator(name: "IRQCHIP_STATE_MASKED", value: 2, isUnsigned: true)
!107 = !DIEnumerator(name: "IRQCHIP_STATE_LINE_LEVEL", value: 3, isUnsigned: true)
!108 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "irq_gc_flags", file: !109, line: 988, baseType: !7, size: 32, elements: !110)
!109 = !DIFile(filename: "./include/linux/irq.h", directory: "/home/swb/ldr-linux")
!110 = !{!111, !112, !113, !114, !115}
!111 = !DIEnumerator(name: "IRQ_GC_INIT_MASK_CACHE", value: 1, isUnsigned: true)
!112 = !DIEnumerator(name: "IRQ_GC_INIT_NESTED_LOCK", value: 2, isUnsigned: true)
!113 = !DIEnumerator(name: "IRQ_GC_MASK_CACHE_PER_TYPE", value: 4, isUnsigned: true)
!114 = !DIEnumerator(name: "IRQ_GC_NO_MASK", value: 8, isUnsigned: true)
!115 = !DIEnumerator(name: "IRQ_GC_BE_IO", value: 16, isUnsigned: true)
!116 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "irqreturn", file: !117, line: 11, baseType: !7, size: 32, elements: !118)
!117 = !DIFile(filename: "./include/linux/irqreturn.h", directory: "/home/swb/ldr-linux")
!118 = !{!119, !120, !121}
!119 = !DIEnumerator(name: "IRQ_NONE", value: 0, isUnsigned: true)
!120 = !DIEnumerator(name: "IRQ_HANDLED", value: 1, isUnsigned: true)
!121 = !DIEnumerator(name: "IRQ_WAKE_THREAD", value: 2, isUnsigned: true)
!122 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "i2c_alert_protocol", file: !123, line: 133, baseType: !7, size: 32, elements: !124)
!123 = !DIFile(filename: "./include/linux/i2c.h", directory: "/home/swb/ldr-linux")
!124 = !{!125, !126}
!125 = !DIEnumerator(name: "I2C_PROTOCOL_SMBUS_ALERT", value: 0, isUnsigned: true)
!126 = !DIEnumerator(name: "I2C_PROTOCOL_SMBUS_HOST_NOTIFY", value: 1, isUnsigned: true)
!127 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !128, line: 290, baseType: !7, size: 32, elements: !129)
!128 = !DIFile(filename: "./include/linux/workqueue.h", directory: "/home/swb/ldr-linux")
!129 = !{!130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143}
!130 = !DIEnumerator(name: "WQ_UNBOUND", value: 2, isUnsigned: true)
!131 = !DIEnumerator(name: "WQ_FREEZABLE", value: 4, isUnsigned: true)
!132 = !DIEnumerator(name: "WQ_MEM_RECLAIM", value: 8, isUnsigned: true)
!133 = !DIEnumerator(name: "WQ_HIGHPRI", value: 16, isUnsigned: true)
!134 = !DIEnumerator(name: "WQ_CPU_INTENSIVE", value: 32, isUnsigned: true)
!135 = !DIEnumerator(name: "WQ_SYSFS", value: 64, isUnsigned: true)
!136 = !DIEnumerator(name: "WQ_POWER_EFFICIENT", value: 128, isUnsigned: true)
!137 = !DIEnumerator(name: "__WQ_DRAINING", value: 65536, isUnsigned: true)
!138 = !DIEnumerator(name: "__WQ_ORDERED", value: 131072, isUnsigned: true)
!139 = !DIEnumerator(name: "__WQ_LEGACY", value: 262144, isUnsigned: true)
!140 = !DIEnumerator(name: "__WQ_ORDERED_EXPLICIT", value: 524288, isUnsigned: true)
!141 = !DIEnumerator(name: "WQ_MAX_ACTIVE", value: 512, isUnsigned: true)
!142 = !DIEnumerator(name: "WQ_MAX_UNBOUND_PER_CPU", value: 4, isUnsigned: true)
!143 = !DIEnumerator(name: "WQ_DFL_ACTIVE", value: 256, isUnsigned: true)
!144 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !128, line: 29, baseType: !145, size: 64, elements: !146)
!145 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!146 = !{!147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175}
!147 = !DIEnumerator(name: "WORK_STRUCT_PENDING_BIT", value: 0)
!148 = !DIEnumerator(name: "WORK_STRUCT_DELAYED_BIT", value: 1)
!149 = !DIEnumerator(name: "WORK_STRUCT_PWQ_BIT", value: 2)
!150 = !DIEnumerator(name: "WORK_STRUCT_LINKED_BIT", value: 3)
!151 = !DIEnumerator(name: "WORK_STRUCT_COLOR_SHIFT", value: 4)
!152 = !DIEnumerator(name: "WORK_STRUCT_COLOR_BITS", value: 4)
!153 = !DIEnumerator(name: "WORK_STRUCT_PENDING", value: 1)
!154 = !DIEnumerator(name: "WORK_STRUCT_DELAYED", value: 2)
!155 = !DIEnumerator(name: "WORK_STRUCT_PWQ", value: 4)
!156 = !DIEnumerator(name: "WORK_STRUCT_LINKED", value: 8)
!157 = !DIEnumerator(name: "WORK_STRUCT_STATIC", value: 0)
!158 = !DIEnumerator(name: "WORK_NR_COLORS", value: 15)
!159 = !DIEnumerator(name: "WORK_NO_COLOR", value: 15)
!160 = !DIEnumerator(name: "WORK_CPU_UNBOUND", value: 4)
!161 = !DIEnumerator(name: "WORK_STRUCT_FLAG_BITS", value: 8)
!162 = !DIEnumerator(name: "WORK_OFFQ_FLAG_BASE", value: 4)
!163 = !DIEnumerator(name: "__WORK_OFFQ_CANCELING", value: 4)
!164 = !DIEnumerator(name: "WORK_OFFQ_CANCELING", value: 16)
!165 = !DIEnumerator(name: "WORK_OFFQ_FLAG_BITS", value: 1)
!166 = !DIEnumerator(name: "WORK_OFFQ_POOL_SHIFT", value: 5)
!167 = !DIEnumerator(name: "WORK_OFFQ_LEFT", value: 27)
!168 = !DIEnumerator(name: "WORK_OFFQ_POOL_BITS", value: 27)
!169 = !DIEnumerator(name: "WORK_OFFQ_POOL_NONE", value: 134217727)
!170 = !DIEnumerator(name: "WORK_STRUCT_FLAG_MASK", value: 255)
!171 = !DIEnumerator(name: "WORK_STRUCT_WQ_DATA_MASK", value: -256)
!172 = !DIEnumerator(name: "WORK_STRUCT_NO_POOL", value: 4294967264)
!173 = !DIEnumerator(name: "WORK_BUSY_PENDING", value: 1)
!174 = !DIEnumerator(name: "WORK_BUSY_RUNNING", value: 2)
!175 = !DIEnumerator(name: "WORKER_DESC_LEN", value: 24)
!176 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !177, line: 10, baseType: !7, size: 32, elements: !178)
!177 = !DIFile(filename: "./include/linux/stddef.h", directory: "/home/swb/ldr-linux")
!178 = !{!179, !180}
!179 = !DIEnumerator(name: "false", value: 0, isUnsigned: true)
!180 = !DIEnumerator(name: "true", value: 1, isUnsigned: true)
!181 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !109, line: 216, baseType: !7, size: 32, elements: !182)
!182 = !{!183, !184, !185, !186, !187, !188, !189, !190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201}
!183 = !DIEnumerator(name: "IRQD_TRIGGER_MASK", value: 15, isUnsigned: true)
!184 = !DIEnumerator(name: "IRQD_SETAFFINITY_PENDING", value: 256, isUnsigned: true)
!185 = !DIEnumerator(name: "IRQD_ACTIVATED", value: 512, isUnsigned: true)
!186 = !DIEnumerator(name: "IRQD_NO_BALANCING", value: 1024, isUnsigned: true)
!187 = !DIEnumerator(name: "IRQD_PER_CPU", value: 2048, isUnsigned: true)
!188 = !DIEnumerator(name: "IRQD_AFFINITY_SET", value: 4096, isUnsigned: true)
!189 = !DIEnumerator(name: "IRQD_LEVEL", value: 8192, isUnsigned: true)
!190 = !DIEnumerator(name: "IRQD_WAKEUP_STATE", value: 16384, isUnsigned: true)
!191 = !DIEnumerator(name: "IRQD_MOVE_PCNTXT", value: 32768, isUnsigned: true)
!192 = !DIEnumerator(name: "IRQD_IRQ_DISABLED", value: 65536, isUnsigned: true)
!193 = !DIEnumerator(name: "IRQD_IRQ_MASKED", value: 131072, isUnsigned: true)
!194 = !DIEnumerator(name: "IRQD_IRQ_INPROGRESS", value: 262144, isUnsigned: true)
!195 = !DIEnumerator(name: "IRQD_WAKEUP_ARMED", value: 524288, isUnsigned: true)
!196 = !DIEnumerator(name: "IRQD_FORWARDED_TO_VCPU", value: 1048576, isUnsigned: true)
!197 = !DIEnumerator(name: "IRQD_AFFINITY_MANAGED", value: 2097152, isUnsigned: true)
!198 = !DIEnumerator(name: "IRQD_IRQ_STARTED", value: 4194304, isUnsigned: true)
!199 = !DIEnumerator(name: "IRQD_MANAGED_SHUTDOWN", value: 8388608, isUnsigned: true)
!200 = !DIEnumerator(name: "IRQD_SINGLE_TARGET", value: 16777216, isUnsigned: true)
!201 = !DIEnumerator(name: "IRQD_DEFAULT_TRIGGER_SET", value: 33554432, isUnsigned: true)
!202 = !{!203, !363, !3084, !4118, !4121, !4127, !4130, !434, !267, !4135, !4138, !4415, !4418, !4419, !402, !4425, !4426, !4429, !4430, !4433, !4438, !4441, !4444, !4447, !4452, !4456, !4459, !4003, !4460, !3725, !4464, !216, !3106, !4467, !4469, !4470, !4472, !4473, !4475, !4476, !368, !4478, !4493, !4497, !4500, !4503, !4506, !4507, !4510}
!203 = !DISubprogram(name: "i2c_register_driver", scope: !123, file: !123, line: 712, type: !204, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!204 = !DISubroutineType(types: !205)
!205 = !{!206, !207, !3076}
!206 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!207 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !208, size: 32)
!208 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module", file: !6, line: 328, size: 4096, align: 512, elements: !209)
!209 = !{!210, !211, !218, !223, !2889, !2915, !2916, !2917, !2918, !2926, !2930, !2931, !2932, !2983, !2984, !2985, !2986, !2987, !2988, !2989, !2990, !2991, !2992, !2995, !2999, !3017, !3018, !3028, !3029, !3030, !3031, !3038, !3059, !3060, !3063, !3066, !3067, !3068, !3069, !3070, !3071, !3075}
!210 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !208, file: !6, line: 329, baseType: !5, size: 32)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !208, file: !6, line: 332, baseType: !212, size: 64, offset: 32)
!212 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_head", file: !213, line: 185, size: 64, elements: !214)
!213 = !DIFile(filename: "./include/linux/types.h", directory: "/home/swb/ldr-linux")
!214 = !{!215, !217}
!215 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !212, file: !213, line: 186, baseType: !216, size: 32)
!216 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !212, size: 32)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !212, file: !213, line: 186, baseType: !216, size: 32, offset: 32)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !208, file: !6, line: 335, baseType: !219, size: 480, offset: 96)
!219 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 480, elements: !221)
!220 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!221 = !{!222}
!222 = !DISubrange(count: 60)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "mkobj", scope: !208, file: !6, line: 338, baseType: !224, size: 416, offset: 576)
!224 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_kobject", file: !6, line: 42, size: 416, elements: !225)
!225 = !{!226, !2883, !2884, !2885, !2888}
!226 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !224, file: !6, line: 43, baseType: !227, size: 288)
!227 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobject", file: !228, line: 65, size: 288, elements: !229)
!228 = !DIFile(filename: "./include/linux/kobject.h", directory: "/home/swb/ldr-linux")
!229 = !{!230, !233, !234, !236, !309, !384, !2873, !2878, !2879, !2880, !2881, !2882}
!230 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !227, file: !228, line: 66, baseType: !231, size: 32)
!231 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !232, size: 32)
!232 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !220)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !227, file: !228, line: 67, baseType: !212, size: 64, offset: 32)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !227, file: !228, line: 68, baseType: !235, size: 32, offset: 96)
!235 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !227, size: 32)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "kset", scope: !227, file: !228, line: 69, baseType: !237, size: 32, offset: 128)
!237 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !238, size: 32)
!238 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kset", file: !228, line: 189, size: 416, elements: !239)
!239 = !{!240, !241, !270, !271}
!240 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !238, file: !228, line: 190, baseType: !212, size: 64)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "list_lock", scope: !238, file: !228, line: 191, baseType: !242, size: 32, offset: 64)
!242 = !DIDerivedType(tag: DW_TAG_typedef, name: "spinlock_t", file: !243, line: 76, baseType: !244)
!243 = !DIFile(filename: "./include/linux/spinlock_types.h", directory: "/home/swb/ldr-linux")
!244 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "spinlock", file: !243, line: 64, size: 32, elements: !245)
!245 = !{!246}
!246 = !DIDerivedType(tag: DW_TAG_member, scope: !244, file: !243, line: 65, baseType: !247, size: 32)
!247 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !244, file: !243, line: 65, size: 32, elements: !248)
!248 = !{!249}
!249 = !DIDerivedType(tag: DW_TAG_member, name: "rlock", scope: !247, file: !243, line: 66, baseType: !250, size: 32)
!250 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "raw_spinlock", file: !243, line: 20, size: 32, elements: !251)
!251 = !{!252}
!252 = !DIDerivedType(tag: DW_TAG_member, name: "raw_lock", scope: !250, file: !243, line: 21, baseType: !253, size: 32)
!253 = !DIDerivedType(tag: DW_TAG_typedef, name: "arch_spinlock_t", file: !254, line: 24, baseType: !255)
!254 = !DIFile(filename: "./arch/arm/include/asm/spinlock_types.h", directory: "/home/swb/ldr-linux")
!255 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !254, line: 11, size: 32, elements: !256)
!256 = !{!257}
!257 = !DIDerivedType(tag: DW_TAG_member, scope: !255, file: !254, line: 12, baseType: !258, size: 32)
!258 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !255, file: !254, line: 12, size: 32, elements: !259)
!259 = !{!260, !263}
!260 = !DIDerivedType(tag: DW_TAG_member, name: "slock", scope: !258, file: !254, line: 13, baseType: !261, size: 32)
!261 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !262, line: 23, baseType: !7)
!262 = !DIFile(filename: "./include/asm-generic/int-ll64.h", directory: "/home/swb/ldr-linux")
!263 = !DIDerivedType(tag: DW_TAG_member, name: "tickets", scope: !258, file: !254, line: 22, baseType: !264, size: 32)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__raw_tickets", file: !254, line: 14, size: 32, elements: !265)
!265 = !{!266, !269}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !264, file: !254, line: 19, baseType: !267, size: 16)
!267 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !262, line: 20, baseType: !268)
!268 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !264, file: !254, line: 20, baseType: !267, size: 16, offset: 16)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !238, file: !228, line: 192, baseType: !227, size: 288, offset: 96)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "uevent_ops", scope: !238, file: !228, line: 193, baseType: !272, size: 32, offset: 384)
!272 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !273, size: 32)
!273 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !274)
!274 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kset_uevent_ops", file: !228, line: 153, size: 96, elements: !275)
!275 = !{!276, !281, !286}
!276 = !DIDerivedType(tag: DW_TAG_member, name: "filter", scope: !274, file: !228, line: 154, baseType: !277, size: 32)
!277 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !278)
!278 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !279, size: 32)
!279 = !DISubroutineType(types: !280)
!280 = !{!206, !237, !235}
!281 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !274, file: !228, line: 155, baseType: !282, size: 32, offset: 32)
!282 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !283)
!283 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !284, size: 32)
!284 = !DISubroutineType(types: !285)
!285 = !{!231, !237, !235}
!286 = !DIDerivedType(tag: DW_TAG_member, name: "uevent", scope: !274, file: !228, line: 156, baseType: !287, size: 32, offset: 64)
!287 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !288)
!288 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !289, size: 32)
!289 = !DISubroutineType(types: !290)
!290 = !{!206, !237, !235, !291}
!291 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !292, size: 32)
!292 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_uevent_env", file: !228, line: 145, size: 17568, elements: !293)
!293 = !{!294, !299, !303, !304, !308}
!294 = !DIDerivedType(tag: DW_TAG_member, name: "argv", scope: !292, file: !228, line: 146, baseType: !295, size: 96)
!295 = !DICompositeType(tag: DW_TAG_array_type, baseType: !296, size: 96, elements: !297)
!296 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !220, size: 32)
!297 = !{!298}
!298 = !DISubrange(count: 3)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "envp", scope: !292, file: !228, line: 147, baseType: !300, size: 1024, offset: 96)
!300 = !DICompositeType(tag: DW_TAG_array_type, baseType: !296, size: 1024, elements: !301)
!301 = !{!302}
!302 = !DISubrange(count: 32)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "envp_idx", scope: !292, file: !228, line: 148, baseType: !206, size: 32, offset: 1120)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !292, file: !228, line: 149, baseType: !305, size: 16384, offset: 1152)
!305 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 16384, elements: !306)
!306 = !{!307}
!307 = !DISubrange(count: 2048)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "buflen", scope: !292, file: !228, line: 150, baseType: !206, size: 32, offset: 17536)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "ktype", scope: !227, file: !228, line: 70, baseType: !310, size: 32, offset: 160)
!310 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !311, size: 32)
!311 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_type", file: !228, line: 137, size: 160, elements: !312)
!312 = !{!313, !317, !342, !344, !380}
!313 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !311, file: !228, line: 138, baseType: !314, size: 32)
!314 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !315, size: 32)
!315 = !DISubroutineType(types: !316)
!316 = !{null, !235}
!317 = !DIDerivedType(tag: DW_TAG_member, name: "sysfs_ops", scope: !311, file: !228, line: 139, baseType: !318, size: 32, offset: 32)
!318 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !319, size: 32)
!319 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !320)
!320 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sysfs_ops", file: !321, line: 216, size: 64, elements: !322)
!321 = !DIFile(filename: "./include/linux/sysfs.h", directory: "/home/swb/ldr-linux")
!322 = !{!323, !336}
!323 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !320, file: !321, line: 217, baseType: !324, size: 32)
!324 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !325, size: 32)
!325 = !DISubroutineType(types: !326)
!326 = !{!327, !235, !330, !296}
!327 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !213, line: 60, baseType: !328)
!328 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_ssize_t", file: !329, line: 69, baseType: !206)
!329 = !DIFile(filename: "./include/uapi/asm-generic/posix_types.h", directory: "/home/swb/ldr-linux")
!330 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !331, size: 32)
!331 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "attribute", file: !321, line: 30, size: 64, elements: !332)
!332 = !{!333, !334}
!333 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !331, file: !321, line: 31, baseType: !231, size: 32)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !331, file: !321, line: 32, baseType: !335, size: 16, offset: 32)
!335 = !DIDerivedType(tag: DW_TAG_typedef, name: "umode_t", file: !213, line: 19, baseType: !268)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "store", scope: !320, file: !321, line: 218, baseType: !337, size: 32, offset: 32)
!337 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !338, size: 32)
!338 = !DISubroutineType(types: !339)
!339 = !{!327, !235, !330, !231, !340}
!340 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !213, line: 55, baseType: !341)
!341 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_size_t", file: !329, line: 68, baseType: !7)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "default_attrs", scope: !311, file: !228, line: 140, baseType: !343, size: 32, offset: 64)
!343 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !330, size: 32)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "child_ns_type", scope: !311, file: !228, line: 141, baseType: !345, size: 32, offset: 96)
!345 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !346, size: 32)
!346 = !DISubroutineType(types: !347)
!347 = !{!348, !235}
!348 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !349, size: 32)
!349 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !350)
!350 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_ns_type_operations", file: !14, line: 40, size: 192, elements: !351)
!351 = !{!352, !353, !359, !364, !372, !376}
!352 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !350, file: !14, line: 41, baseType: !13, size: 32)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "current_may_mount", scope: !350, file: !14, line: 42, baseType: !354, size: 32, offset: 32)
!354 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !355, size: 32)
!355 = !DISubroutineType(types: !356)
!356 = !{!357}
!357 = !DIDerivedType(tag: DW_TAG_typedef, name: "bool", file: !213, line: 30, baseType: !358)
!358 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "grab_current_ns", scope: !350, file: !14, line: 43, baseType: !360, size: 32, offset: 64)
!360 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !361, size: 32)
!361 = !DISubroutineType(types: !362)
!362 = !{!363}
!363 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "netlink_ns", scope: !350, file: !14, line: 44, baseType: !365, size: 32, offset: 96)
!365 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !366, size: 32)
!366 = !DISubroutineType(types: !367)
!367 = !{!368, !370}
!368 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !369, size: 32)
!369 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!370 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !371, size: 32)
!371 = !DICompositeType(tag: DW_TAG_structure_type, name: "sock", file: !14, line: 20, flags: DIFlagFwdDecl)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "initial_ns", scope: !350, file: !14, line: 45, baseType: !373, size: 32, offset: 128)
!373 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !374, size: 32)
!374 = !DISubroutineType(types: !375)
!375 = !{!368}
!376 = !DIDerivedType(tag: DW_TAG_member, name: "drop_ns", scope: !350, file: !14, line: 46, baseType: !377, size: 32, offset: 160)
!377 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !378, size: 32)
!378 = !DISubroutineType(types: !379)
!379 = !{null, !363}
!380 = !DIDerivedType(tag: DW_TAG_member, name: "namespace", scope: !311, file: !228, line: 142, baseType: !381, size: 32, offset: 128)
!381 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !382, size: 32)
!382 = !DISubroutineType(types: !383)
!383 = !{!368, !235}
!384 = !DIDerivedType(tag: DW_TAG_member, name: "sd", scope: !227, file: !228, line: 71, baseType: !385, size: 32, offset: 192)
!385 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !386, size: 32)
!386 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_node", file: !387, line: 128, size: 704, elements: !388)
!387 = !DIFile(filename: "./include/linux/kernfs.h", directory: "/home/swb/ldr-linux")
!388 = !{!389, !394, !395, !396, !397, !406, !407, !408, !2858, !2859, !2868, !2869, !2870}
!389 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !386, file: !387, line: 129, baseType: !390, size: 32)
!390 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_t", file: !213, line: 177, baseType: !391)
!391 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !213, line: 175, size: 32, elements: !392)
!392 = !{!393}
!393 = !DIDerivedType(tag: DW_TAG_member, name: "counter", scope: !391, file: !213, line: 176, baseType: !206, size: 32)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !386, file: !387, line: 130, baseType: !390, size: 32, offset: 32)
!395 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !386, file: !387, line: 140, baseType: !385, size: 32, offset: 64)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !386, file: !387, line: 141, baseType: !231, size: 32, offset: 96)
!397 = !DIDerivedType(tag: DW_TAG_member, name: "rb", scope: !386, file: !387, line: 143, baseType: !398, size: 96, align: 32, offset: 128)
!398 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rb_node", file: !399, line: 36, size: 96, align: 32, elements: !400)
!399 = !DIFile(filename: "./include/linux/rbtree.h", directory: "/home/swb/ldr-linux")
!400 = !{!401, !403, !405}
!401 = !DIDerivedType(tag: DW_TAG_member, name: "__rb_parent_color", scope: !398, file: !399, line: 37, baseType: !402, size: 32)
!402 = !DIBasicType(name: "long unsigned int", size: 32, encoding: DW_ATE_unsigned)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "rb_right", scope: !398, file: !399, line: 38, baseType: !404, size: 32, offset: 32)
!404 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !398, size: 32)
!405 = !DIDerivedType(tag: DW_TAG_member, name: "rb_left", scope: !398, file: !399, line: 39, baseType: !404, size: 32, offset: 64)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "ns", scope: !386, file: !387, line: 145, baseType: !368, size: 32, offset: 224)
!407 = !DIDerivedType(tag: DW_TAG_member, name: "hash", scope: !386, file: !387, line: 146, baseType: !7, size: 32, offset: 256)
!408 = !DIDerivedType(tag: DW_TAG_member, scope: !386, file: !387, line: 147, baseType: !409, size: 192, offset: 320)
!409 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !386, file: !387, line: 147, size: 192, elements: !410)
!410 = !{!411, !2802, !2806}
!411 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !409, file: !387, line: 148, baseType: !412, size: 96)
!412 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_dir", file: !387, line: 81, size: 96, elements: !413)
!413 = !{!414, !415, !419}
!414 = !DIDerivedType(tag: DW_TAG_member, name: "subdirs", scope: !412, file: !387, line: 82, baseType: !402, size: 32)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !412, file: !387, line: 84, baseType: !416, size: 32, offset: 32)
!416 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rb_root", file: !399, line: 43, size: 32, elements: !417)
!417 = !{!418}
!418 = !DIDerivedType(tag: DW_TAG_member, name: "rb_node", scope: !416, file: !399, line: 44, baseType: !404, size: 32)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !412, file: !387, line: 90, baseType: !420, size: 32, offset: 64)
!420 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !421, size: 32)
!421 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_root", file: !387, line: 181, size: 384, elements: !422)
!422 = !{!423, !424, !425, !469, !470, !2800, !2801}
!423 = !DIDerivedType(tag: DW_TAG_member, name: "kn", scope: !421, file: !387, line: 183, baseType: !385, size: 32)
!424 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !421, file: !387, line: 184, baseType: !7, size: 32, offset: 32)
!425 = !DIDerivedType(tag: DW_TAG_member, name: "ino_idr", scope: !421, file: !387, line: 187, baseType: !426, size: 96, offset: 64)
!426 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "idr", file: !427, line: 19, size: 96, elements: !428)
!427 = !DIFile(filename: "./include/linux/idr.h", directory: "/home/swb/ldr-linux")
!428 = !{!429, !468}
!429 = !DIDerivedType(tag: DW_TAG_member, name: "idr_rt", scope: !426, file: !427, line: 20, baseType: !430, size: 64)
!430 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "radix_tree_root", file: !431, line: 112, size: 64, elements: !432)
!431 = !DIFile(filename: "./include/linux/radix-tree.h", directory: "/home/swb/ldr-linux")
!432 = !{!433, !435}
!433 = !DIDerivedType(tag: DW_TAG_member, name: "gfp_mask", scope: !430, file: !431, line: 113, baseType: !434, size: 32)
!434 = !DIDerivedType(tag: DW_TAG_typedef, name: "gfp_t", file: !213, line: 158, baseType: !7)
!435 = !DIDerivedType(tag: DW_TAG_member, name: "rnode", scope: !430, file: !431, line: 114, baseType: !436, size: 32, offset: 32)
!436 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !437, size: 32)
!437 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "radix_tree_node", file: !431, line: 93, size: 2400, elements: !438)
!438 = !{!439, !441, !442, !443, !444, !445, !447, !460, !464}
!439 = !DIDerivedType(tag: DW_TAG_member, name: "shift", scope: !437, file: !431, line: 94, baseType: !440, size: 8)
!440 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!441 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !437, file: !431, line: 95, baseType: !440, size: 8, offset: 8)
!442 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !437, file: !431, line: 96, baseType: !440, size: 8, offset: 16)
!443 = !DIDerivedType(tag: DW_TAG_member, name: "exceptional", scope: !437, file: !431, line: 97, baseType: !440, size: 8, offset: 24)
!444 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !437, file: !431, line: 98, baseType: !436, size: 32, offset: 32)
!445 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !437, file: !431, line: 99, baseType: !446, size: 32, offset: 64)
!446 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !430, size: 32)
!447 = !DIDerivedType(tag: DW_TAG_member, scope: !437, file: !431, line: 100, baseType: !448, size: 64, offset: 96)
!448 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !437, file: !431, line: 100, size: 64, elements: !449)
!449 = !{!450, !451}
!450 = !DIDerivedType(tag: DW_TAG_member, name: "private_list", scope: !448, file: !431, line: 101, baseType: !212, size: 64)
!451 = !DIDerivedType(tag: DW_TAG_member, name: "callback_head", scope: !448, file: !431, line: 102, baseType: !452, size: 64, align: 32)
!452 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "callback_head", file: !213, line: 223, size: 64, align: 32, elements: !453)
!453 = !{!454, !456}
!454 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !452, file: !213, line: 224, baseType: !455, size: 32)
!455 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !452, size: 32)
!456 = !DIDerivedType(tag: DW_TAG_member, name: "func", scope: !452, file: !213, line: 225, baseType: !457, size: 32, offset: 32)
!457 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !458, size: 32)
!458 = !DISubroutineType(types: !459)
!459 = !{null, !455}
!460 = !DIDerivedType(tag: DW_TAG_member, name: "slots", scope: !437, file: !431, line: 104, baseType: !461, size: 2048, offset: 160)
!461 = !DICompositeType(tag: DW_TAG_array_type, baseType: !363, size: 2048, elements: !462)
!462 = !{!463}
!463 = !DISubrange(count: 64)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "tags", scope: !437, file: !431, line: 105, baseType: !465, size: 192, offset: 2208)
!465 = !DICompositeType(tag: DW_TAG_array_type, baseType: !402, size: 192, elements: !466)
!466 = !{!298, !467}
!467 = !DISubrange(count: 2)
!468 = !DIDerivedType(tag: DW_TAG_member, name: "idr_next", scope: !426, file: !427, line: 21, baseType: !7, size: 32, offset: 64)
!469 = !DIDerivedType(tag: DW_TAG_member, name: "next_generation", scope: !421, file: !387, line: 188, baseType: !261, size: 32, offset: 160)
!470 = !DIDerivedType(tag: DW_TAG_member, name: "syscall_ops", scope: !421, file: !387, line: 189, baseType: !471, size: 32, offset: 192)
!471 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !472, size: 32)
!472 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_syscall_ops", file: !387, line: 168, size: 192, elements: !473)
!473 = !{!474, !479, !2784, !2788, !2792, !2796}
!474 = !DIDerivedType(tag: DW_TAG_member, name: "remount_fs", scope: !472, file: !387, line: 169, baseType: !475, size: 32)
!475 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !476, size: 32)
!476 = !DISubroutineType(types: !477)
!477 = !{!206, !420, !478, !296}
!478 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !206, size: 32)
!479 = !DIDerivedType(tag: DW_TAG_member, name: "show_options", scope: !472, file: !387, line: 170, baseType: !480, size: 32, offset: 32)
!480 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !481, size: 32)
!481 = !DISubroutineType(types: !482)
!482 = !{!206, !483, !420}
!483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !484, size: 32)
!484 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seq_file", file: !485, line: 16, size: 704, elements: !486)
!485 = !DIFile(filename: "./include/linux/seq_file.h", directory: "/home/swb/ldr-linux")
!486 = !{!487, !488, !489, !490, !491, !492, !495, !496, !499, !513, !535, !536, !2783}
!487 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !484, file: !485, line: 17, baseType: !296, size: 32)
!488 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !484, file: !485, line: 18, baseType: !340, size: 32, offset: 32)
!489 = !DIDerivedType(tag: DW_TAG_member, name: "from", scope: !484, file: !485, line: 19, baseType: !340, size: 32, offset: 64)
!490 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !484, file: !485, line: 20, baseType: !340, size: 32, offset: 96)
!491 = !DIDerivedType(tag: DW_TAG_member, name: "pad_until", scope: !484, file: !485, line: 21, baseType: !340, size: 32, offset: 128)
!492 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !484, file: !485, line: 22, baseType: !493, size: 64, offset: 192)
!493 = !DIDerivedType(tag: DW_TAG_typedef, name: "loff_t", file: !213, line: 46, baseType: !494)
!494 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_loff_t", file: !329, line: 88, baseType: !145)
!495 = !DIDerivedType(tag: DW_TAG_member, name: "read_pos", scope: !484, file: !485, line: 23, baseType: !493, size: 64, offset: 256)
!496 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !484, file: !485, line: 24, baseType: !497, size: 64, offset: 320)
!497 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !262, line: 26, baseType: !498)
!498 = !DIBasicType(name: "long long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !484, file: !485, line: 25, baseType: !500, size: 160, offset: 384)
!500 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mutex", file: !501, line: 54, size: 160, elements: !502)
!501 = !DIFile(filename: "./include/linux/mutex.h", directory: "/home/swb/ldr-linux")
!502 = !{!503, !506, !507, !512}
!503 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !500, file: !501, line: 55, baseType: !504, size: 32)
!504 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_long_t", file: !505, line: 31, baseType: !390)
!505 = !DIFile(filename: "./include/asm-generic/atomic-long.h", directory: "/home/swb/ldr-linux")
!506 = !DIDerivedType(tag: DW_TAG_member, name: "wait_lock", scope: !500, file: !501, line: 56, baseType: !242, size: 32, offset: 32)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "osq", scope: !500, file: !501, line: 58, baseType: !508, size: 32, offset: 64)
!508 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "optimistic_spin_queue", file: !509, line: 15, size: 32, elements: !510)
!509 = !DIFile(filename: "./include/linux/osq_lock.h", directory: "/home/swb/ldr-linux")
!510 = !{!511}
!511 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !508, file: !509, line: 20, baseType: !390, size: 32)
!512 = !DIDerivedType(tag: DW_TAG_member, name: "wait_list", scope: !500, file: !501, line: 60, baseType: !212, size: 64, offset: 96)
!513 = !DIDerivedType(tag: DW_TAG_member, name: "op", scope: !484, file: !485, line: 26, baseType: !514, size: 32, offset: 544)
!514 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !515, size: 32)
!515 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !516)
!516 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seq_operations", file: !485, line: 32, size: 128, elements: !517)
!517 = !{!518, !523, !527, !531}
!518 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !516, file: !485, line: 33, baseType: !519, size: 32)
!519 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !520, size: 32)
!520 = !DISubroutineType(types: !521)
!521 = !{!363, !483, !522}
!522 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !493, size: 32)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "stop", scope: !516, file: !485, line: 34, baseType: !524, size: 32, offset: 32)
!524 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !525, size: 32)
!525 = !DISubroutineType(types: !526)
!526 = !{null, !483, !363}
!527 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !516, file: !485, line: 35, baseType: !528, size: 32, offset: 64)
!528 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !529, size: 32)
!529 = !DISubroutineType(types: !530)
!530 = !{!363, !483, !363, !522}
!531 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !516, file: !485, line: 36, baseType: !532, size: 32, offset: 96)
!532 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !533, size: 32)
!533 = !DISubroutineType(types: !534)
!534 = !{!206, !483, !363}
!535 = !DIDerivedType(tag: DW_TAG_member, name: "poll_event", scope: !484, file: !485, line: 27, baseType: !206, size: 32, offset: 576)
!536 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !484, file: !485, line: 28, baseType: !537, size: 32, offset: 608)
!537 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !538, size: 32)
!538 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !539)
!539 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file", file: !36, line: 854, size: 1408, align: 32, elements: !540)
!540 = !{!541, !551, !2740, !2741, !2742, !2743, !2744, !2745, !2746, !2747, !2748, !2749, !2767, !2768, !2777, !2778, !2779, !2780, !2781, !2782}
!541 = !DIDerivedType(tag: DW_TAG_member, name: "f_u", scope: !539, file: !36, line: 858, baseType: !542, size: 64)
!542 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !539, file: !36, line: 855, size: 64, elements: !543)
!543 = !{!544, !550}
!544 = !DIDerivedType(tag: DW_TAG_member, name: "fu_llist", scope: !542, file: !36, line: 856, baseType: !545, size: 32)
!545 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "llist_node", file: !546, line: 70, size: 32, elements: !547)
!546 = !DIFile(filename: "./include/linux/llist.h", directory: "/home/swb/ldr-linux")
!547 = !{!548}
!548 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !545, file: !546, line: 71, baseType: !549, size: 32)
!549 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !545, size: 32)
!550 = !DIDerivedType(tag: DW_TAG_member, name: "fu_rcuhead", scope: !542, file: !36, line: 857, baseType: !452, size: 64, align: 32)
!551 = !DIDerivedType(tag: DW_TAG_member, name: "f_path", scope: !539, file: !36, line: 859, baseType: !552, size: 64, offset: 64)
!552 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "path", file: !553, line: 8, size: 64, elements: !554)
!553 = !DIFile(filename: "./include/linux/path.h", directory: "/home/swb/ldr-linux")
!554 = !{!555, !559}
!555 = !DIDerivedType(tag: DW_TAG_member, name: "mnt", scope: !552, file: !553, line: 9, baseType: !556, size: 32)
!556 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !557, size: 32)
!557 = !DICompositeType(tag: DW_TAG_structure_type, name: "vfsmount", file: !558, line: 18, flags: DIFlagFwdDecl)
!558 = !DIFile(filename: "./include/linux/dcache.h", directory: "/home/swb/ldr-linux")
!559 = !DIDerivedType(tag: DW_TAG_member, name: "dentry", scope: !552, file: !553, line: 10, baseType: !560, size: 32, offset: 32)
!560 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !561, size: 32)
!561 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dentry", file: !558, line: 90, size: 1088, elements: !562)
!562 = !{!563, !564, !570, !578, !579, !594, !2705, !2709, !2722, !2723, !2724, !2725, !2726, !2732, !2733, !2734}
!563 = !DIDerivedType(tag: DW_TAG_member, name: "d_flags", scope: !561, file: !558, line: 92, baseType: !7, size: 32)
!564 = !DIDerivedType(tag: DW_TAG_member, name: "d_seq", scope: !561, file: !558, line: 93, baseType: !565, size: 32, offset: 32)
!565 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqcount_t", file: !566, line: 53, baseType: !567)
!566 = !DIFile(filename: "./include/linux/seqlock.h", directory: "/home/swb/ldr-linux")
!567 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seqcount", file: !566, line: 48, size: 32, elements: !568)
!568 = !{!569}
!569 = !DIDerivedType(tag: DW_TAG_member, name: "sequence", scope: !567, file: !566, line: 49, baseType: !7, size: 32)
!570 = !DIDerivedType(tag: DW_TAG_member, name: "d_hash", scope: !561, file: !558, line: 94, baseType: !571, size: 64, offset: 64)
!571 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hlist_bl_node", file: !572, line: 38, size: 64, elements: !573)
!572 = !DIFile(filename: "./include/linux/list_bl.h", directory: "/home/swb/ldr-linux")
!573 = !{!574, !576}
!574 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !571, file: !572, line: 39, baseType: !575, size: 32)
!575 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !571, size: 32)
!576 = !DIDerivedType(tag: DW_TAG_member, name: "pprev", scope: !571, file: !572, line: 39, baseType: !577, size: 32, offset: 32)
!577 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !575, size: 32)
!578 = !DIDerivedType(tag: DW_TAG_member, name: "d_parent", scope: !561, file: !558, line: 95, baseType: !560, size: 32, offset: 128)
!579 = !DIDerivedType(tag: DW_TAG_member, name: "d_name", scope: !561, file: !558, line: 96, baseType: !580, size: 128, offset: 192)
!580 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "qstr", file: !558, line: 47, size: 128, elements: !581)
!581 = !{!582, !591}
!582 = !DIDerivedType(tag: DW_TAG_member, scope: !580, file: !558, line: 48, baseType: !583, size: 64)
!583 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !580, file: !558, line: 48, size: 64, elements: !584)
!584 = !{!585, !590}
!585 = !DIDerivedType(tag: DW_TAG_member, scope: !583, file: !558, line: 49, baseType: !586, size: 64)
!586 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !583, file: !558, line: 49, size: 64, elements: !587)
!587 = !{!588, !589}
!588 = !DIDerivedType(tag: DW_TAG_member, name: "hash", scope: !586, file: !558, line: 50, baseType: !261, size: 32)
!589 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !586, file: !558, line: 50, baseType: !261, size: 32, offset: 32)
!590 = !DIDerivedType(tag: DW_TAG_member, name: "hash_len", scope: !583, file: !558, line: 52, baseType: !497, size: 64)
!591 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !580, file: !558, line: 54, baseType: !592, size: 32, offset: 64)
!592 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !593, size: 32)
!593 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !440)
!594 = !DIDerivedType(tag: DW_TAG_member, name: "d_inode", scope: !561, file: !558, line: 97, baseType: !595, size: 32, offset: 320)
!595 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !596, size: 32)
!596 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "inode", file: !36, line: 572, size: 2752, elements: !597)
!597 = !{!598, !599, !600, !608, !615, !616, !619, !620, !780, !2425, !2426, !2427, !2433, !2434, !2435, !2436, !2437, !2438, !2439, !2440, !2441, !2442, !2443, !2444, !2445, !2446, !2447, !2448, !2449, !2450, !2451, !2452, !2453, !2458, !2459, !2460, !2461, !2462, !2679, !2687, !2688, !2689, !2699, !2700, !2701, !2704}
!598 = !DIDerivedType(tag: DW_TAG_member, name: "i_mode", scope: !596, file: !36, line: 573, baseType: !335, size: 16)
!599 = !DIDerivedType(tag: DW_TAG_member, name: "i_opflags", scope: !596, file: !36, line: 574, baseType: !268, size: 16, offset: 16)
!600 = !DIDerivedType(tag: DW_TAG_member, name: "i_uid", scope: !596, file: !36, line: 575, baseType: !601, size: 32, offset: 32)
!601 = !DIDerivedType(tag: DW_TAG_typedef, name: "kuid_t", file: !602, line: 23, baseType: !603)
!602 = !DIFile(filename: "./include/linux/uidgid.h", directory: "/home/swb/ldr-linux")
!603 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !602, line: 21, size: 32, elements: !604)
!604 = !{!605}
!605 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !603, file: !602, line: 22, baseType: !606, size: 32)
!606 = !DIDerivedType(tag: DW_TAG_typedef, name: "uid_t", file: !213, line: 32, baseType: !607)
!607 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_uid32_t", file: !329, line: 49, baseType: !7)
!608 = !DIDerivedType(tag: DW_TAG_member, name: "i_gid", scope: !596, file: !36, line: 576, baseType: !609, size: 32, offset: 64)
!609 = !DIDerivedType(tag: DW_TAG_typedef, name: "kgid_t", file: !602, line: 28, baseType: !610)
!610 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !602, line: 26, size: 32, elements: !611)
!611 = !{!612}
!612 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !610, file: !602, line: 27, baseType: !613, size: 32)
!613 = !DIDerivedType(tag: DW_TAG_typedef, name: "gid_t", file: !213, line: 33, baseType: !614)
!614 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_gid32_t", file: !329, line: 50, baseType: !7)
!615 = !DIDerivedType(tag: DW_TAG_member, name: "i_flags", scope: !596, file: !36, line: 577, baseType: !7, size: 32, offset: 96)
!616 = !DIDerivedType(tag: DW_TAG_member, name: "i_acl", scope: !596, file: !36, line: 580, baseType: !617, size: 32, offset: 128)
!617 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !618, size: 32)
!618 = !DICompositeType(tag: DW_TAG_structure_type, name: "posix_acl", file: !36, line: 543, flags: DIFlagFwdDecl)
!619 = !DIDerivedType(tag: DW_TAG_member, name: "i_default_acl", scope: !596, file: !36, line: 581, baseType: !617, size: 32, offset: 160)
!620 = !DIDerivedType(tag: DW_TAG_member, name: "i_op", scope: !596, file: !36, line: 584, baseType: !621, size: 32, offset: 192)
!621 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !622, size: 32)
!622 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !623)
!623 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "inode_operations", file: !36, line: 1735, size: 1024, align: 512, elements: !624)
!624 = !{!625, !629, !639, !643, !647, !651, !655, !659, !663, !667, !671, !672, !680, !684, !709, !737, !741, !766, !771, !775, !776}
!625 = !DIDerivedType(tag: DW_TAG_member, name: "lookup", scope: !623, file: !36, line: 1736, baseType: !626, size: 32)
!626 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !627, size: 32)
!627 = !DISubroutineType(types: !628)
!628 = !{!560, !595, !560, !7}
!629 = !DIDerivedType(tag: DW_TAG_member, name: "get_link", scope: !623, file: !36, line: 1737, baseType: !630, size: 32, offset: 32)
!630 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !631, size: 32)
!631 = !DISubroutineType(types: !632)
!632 = !{!231, !560, !595, !633}
!633 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !634, size: 32)
!634 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "delayed_call", file: !635, line: 10, size: 64, elements: !636)
!635 = !DIFile(filename: "./include/linux/delayed_call.h", directory: "/home/swb/ldr-linux")
!636 = !{!637, !638}
!637 = !DIDerivedType(tag: DW_TAG_member, name: "fn", scope: !634, file: !635, line: 11, baseType: !377, size: 32)
!638 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !634, file: !635, line: 12, baseType: !363, size: 32, offset: 32)
!639 = !DIDerivedType(tag: DW_TAG_member, name: "permission", scope: !623, file: !36, line: 1738, baseType: !640, size: 32, offset: 64)
!640 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !641, size: 32)
!641 = !DISubroutineType(types: !642)
!642 = !{!206, !595, !206}
!643 = !DIDerivedType(tag: DW_TAG_member, name: "get_acl", scope: !623, file: !36, line: 1739, baseType: !644, size: 32, offset: 96)
!644 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !645, size: 32)
!645 = !DISubroutineType(types: !646)
!646 = !{!617, !595, !206}
!647 = !DIDerivedType(tag: DW_TAG_member, name: "readlink", scope: !623, file: !36, line: 1741, baseType: !648, size: 32, offset: 128)
!648 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !649, size: 32)
!649 = !DISubroutineType(types: !650)
!650 = !{!206, !560, !296, !206}
!651 = !DIDerivedType(tag: DW_TAG_member, name: "create", scope: !623, file: !36, line: 1743, baseType: !652, size: 32, offset: 160)
!652 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !653, size: 32)
!653 = !DISubroutineType(types: !654)
!654 = !{!206, !595, !560, !335, !357}
!655 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !623, file: !36, line: 1744, baseType: !656, size: 32, offset: 192)
!656 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !657, size: 32)
!657 = !DISubroutineType(types: !658)
!658 = !{!206, !560, !595, !560}
!659 = !DIDerivedType(tag: DW_TAG_member, name: "unlink", scope: !623, file: !36, line: 1745, baseType: !660, size: 32, offset: 224)
!660 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !661, size: 32)
!661 = !DISubroutineType(types: !662)
!662 = !{!206, !595, !560}
!663 = !DIDerivedType(tag: DW_TAG_member, name: "symlink", scope: !623, file: !36, line: 1746, baseType: !664, size: 32, offset: 256)
!664 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !665, size: 32)
!665 = !DISubroutineType(types: !666)
!666 = !{!206, !595, !560, !231}
!667 = !DIDerivedType(tag: DW_TAG_member, name: "mkdir", scope: !623, file: !36, line: 1747, baseType: !668, size: 32, offset: 288)
!668 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !669, size: 32)
!669 = !DISubroutineType(types: !670)
!670 = !{!206, !595, !560, !335}
!671 = !DIDerivedType(tag: DW_TAG_member, name: "rmdir", scope: !623, file: !36, line: 1748, baseType: !660, size: 32, offset: 320)
!672 = !DIDerivedType(tag: DW_TAG_member, name: "mknod", scope: !623, file: !36, line: 1749, baseType: !673, size: 32, offset: 352)
!673 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !674, size: 32)
!674 = !DISubroutineType(types: !675)
!675 = !{!206, !595, !560, !335, !676}
!676 = !DIDerivedType(tag: DW_TAG_typedef, name: "dev_t", file: !213, line: 16, baseType: !677)
!677 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_dev_t", file: !213, line: 13, baseType: !678)
!678 = !DIDerivedType(tag: DW_TAG_typedef, name: "__u32", file: !679, line: 27, baseType: !7)
!679 = !DIFile(filename: "./include/uapi/asm-generic/int-ll64.h", directory: "/home/swb/ldr-linux")
!680 = !DIDerivedType(tag: DW_TAG_member, name: "rename", scope: !623, file: !36, line: 1750, baseType: !681, size: 32, offset: 384)
!681 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !682, size: 32)
!682 = !DISubroutineType(types: !683)
!683 = !{!206, !595, !560, !595, !560, !7}
!684 = !DIDerivedType(tag: DW_TAG_member, name: "setattr", scope: !623, file: !36, line: 1752, baseType: !685, size: 32, offset: 416)
!685 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !686, size: 32)
!686 = !DISubroutineType(types: !687)
!687 = !{!206, !560, !688}
!688 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !689, size: 32)
!689 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "iattr", file: !36, line: 204, size: 448, elements: !690)
!690 = !{!691, !692, !693, !694, !695, !696, !705, !706, !707}
!691 = !DIDerivedType(tag: DW_TAG_member, name: "ia_valid", scope: !689, file: !36, line: 205, baseType: !7, size: 32)
!692 = !DIDerivedType(tag: DW_TAG_member, name: "ia_mode", scope: !689, file: !36, line: 206, baseType: !335, size: 16, offset: 32)
!693 = !DIDerivedType(tag: DW_TAG_member, name: "ia_uid", scope: !689, file: !36, line: 207, baseType: !601, size: 32, offset: 64)
!694 = !DIDerivedType(tag: DW_TAG_member, name: "ia_gid", scope: !689, file: !36, line: 208, baseType: !609, size: 32, offset: 96)
!695 = !DIDerivedType(tag: DW_TAG_member, name: "ia_size", scope: !689, file: !36, line: 209, baseType: !493, size: 64, offset: 128)
!696 = !DIDerivedType(tag: DW_TAG_member, name: "ia_atime", scope: !689, file: !36, line: 210, baseType: !697, size: 64, offset: 192)
!697 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timespec", file: !698, line: 10, size: 64, elements: !699)
!698 = !DIFile(filename: "./include/uapi/linux/time.h", directory: "/home/swb/ldr-linux")
!699 = !{!700, !704}
!700 = !DIDerivedType(tag: DW_TAG_member, name: "tv_sec", scope: !697, file: !698, line: 11, baseType: !701, size: 32)
!701 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_time_t", file: !329, line: 89, baseType: !702)
!702 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_long_t", file: !329, line: 15, baseType: !703)
!703 = !DIBasicType(name: "long int", size: 32, encoding: DW_ATE_signed)
!704 = !DIDerivedType(tag: DW_TAG_member, name: "tv_nsec", scope: !697, file: !698, line: 12, baseType: !703, size: 32, offset: 32)
!705 = !DIDerivedType(tag: DW_TAG_member, name: "ia_mtime", scope: !689, file: !36, line: 211, baseType: !697, size: 64, offset: 256)
!706 = !DIDerivedType(tag: DW_TAG_member, name: "ia_ctime", scope: !689, file: !36, line: 212, baseType: !697, size: 64, offset: 320)
!707 = !DIDerivedType(tag: DW_TAG_member, name: "ia_file", scope: !689, file: !36, line: 219, baseType: !708, size: 32, offset: 384)
!708 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !539, size: 32)
!709 = !DIDerivedType(tag: DW_TAG_member, name: "getattr", scope: !623, file: !36, line: 1753, baseType: !710, size: 32, offset: 448)
!710 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !711, size: 32)
!711 = !DISubroutineType(types: !712)
!712 = !{!206, !713, !715, !261, !7}
!713 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !714, size: 32)
!714 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !552)
!715 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !716, size: 32)
!716 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kstat", file: !717, line: 24, size: 832, elements: !718)
!717 = !DIFile(filename: "./include/linux/stat.h", directory: "/home/swb/ldr-linux")
!718 = !{!719, !720, !721, !722, !724, !725, !726, !727, !728, !729, !730, !731, !732, !733, !734, !735, !736}
!719 = !DIDerivedType(tag: DW_TAG_member, name: "result_mask", scope: !716, file: !717, line: 25, baseType: !261, size: 32)
!720 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !716, file: !717, line: 26, baseType: !335, size: 16, offset: 32)
!721 = !DIDerivedType(tag: DW_TAG_member, name: "nlink", scope: !716, file: !717, line: 27, baseType: !7, size: 32, offset: 64)
!722 = !DIDerivedType(tag: DW_TAG_member, name: "blksize", scope: !716, file: !717, line: 28, baseType: !723, size: 32, offset: 96)
!723 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !213, line: 109, baseType: !678)
!724 = !DIDerivedType(tag: DW_TAG_member, name: "attributes", scope: !716, file: !717, line: 29, baseType: !497, size: 64, offset: 128)
!725 = !DIDerivedType(tag: DW_TAG_member, name: "attributes_mask", scope: !716, file: !717, line: 30, baseType: !497, size: 64, offset: 192)
!726 = !DIDerivedType(tag: DW_TAG_member, name: "ino", scope: !716, file: !717, line: 38, baseType: !497, size: 64, offset: 256)
!727 = !DIDerivedType(tag: DW_TAG_member, name: "dev", scope: !716, file: !717, line: 39, baseType: !676, size: 32, offset: 320)
!728 = !DIDerivedType(tag: DW_TAG_member, name: "rdev", scope: !716, file: !717, line: 40, baseType: !676, size: 32, offset: 352)
!729 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !716, file: !717, line: 41, baseType: !601, size: 32, offset: 384)
!730 = !DIDerivedType(tag: DW_TAG_member, name: "gid", scope: !716, file: !717, line: 42, baseType: !609, size: 32, offset: 416)
!731 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !716, file: !717, line: 43, baseType: !493, size: 64, offset: 448)
!732 = !DIDerivedType(tag: DW_TAG_member, name: "atime", scope: !716, file: !717, line: 44, baseType: !697, size: 64, offset: 512)
!733 = !DIDerivedType(tag: DW_TAG_member, name: "mtime", scope: !716, file: !717, line: 45, baseType: !697, size: 64, offset: 576)
!734 = !DIDerivedType(tag: DW_TAG_member, name: "ctime", scope: !716, file: !717, line: 46, baseType: !697, size: 64, offset: 640)
!735 = !DIDerivedType(tag: DW_TAG_member, name: "btime", scope: !716, file: !717, line: 47, baseType: !697, size: 64, offset: 704)
!736 = !DIDerivedType(tag: DW_TAG_member, name: "blocks", scope: !716, file: !717, line: 48, baseType: !497, size: 64, offset: 768)
!737 = !DIDerivedType(tag: DW_TAG_member, name: "listxattr", scope: !623, file: !36, line: 1754, baseType: !738, size: 32, offset: 480)
!738 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !739, size: 32)
!739 = !DISubroutineType(types: !740)
!740 = !{!327, !560, !296, !340}
!741 = !DIDerivedType(tag: DW_TAG_member, name: "fiemap", scope: !623, file: !36, line: 1755, baseType: !742, size: 32, offset: 512)
!742 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !743, size: 32)
!743 = !DISubroutineType(types: !744)
!744 = !{!206, !595, !745, !497, !497}
!745 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !746, size: 32)
!746 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fiemap_extent_info", file: !36, line: 1623, size: 128, elements: !747)
!747 = !{!748, !749, !750, !751}
!748 = !DIDerivedType(tag: DW_TAG_member, name: "fi_flags", scope: !746, file: !36, line: 1624, baseType: !7, size: 32)
!749 = !DIDerivedType(tag: DW_TAG_member, name: "fi_extents_mapped", scope: !746, file: !36, line: 1625, baseType: !7, size: 32, offset: 32)
!750 = !DIDerivedType(tag: DW_TAG_member, name: "fi_extents_max", scope: !746, file: !36, line: 1626, baseType: !7, size: 32, offset: 64)
!751 = !DIDerivedType(tag: DW_TAG_member, name: "fi_extents_start", scope: !746, file: !36, line: 1627, baseType: !752, size: 32, offset: 96)
!752 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !753, size: 32)
!753 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fiemap_extent", file: !754, line: 17, size: 448, elements: !755)
!754 = !DIFile(filename: "./include/uapi/linux/fiemap.h", directory: "/home/swb/ldr-linux")
!755 = !{!756, !758, !759, !760, !763, !764}
!756 = !DIDerivedType(tag: DW_TAG_member, name: "fe_logical", scope: !753, file: !754, line: 18, baseType: !757, size: 64)
!757 = !DIDerivedType(tag: DW_TAG_typedef, name: "__u64", file: !679, line: 31, baseType: !498)
!758 = !DIDerivedType(tag: DW_TAG_member, name: "fe_physical", scope: !753, file: !754, line: 20, baseType: !757, size: 64, offset: 64)
!759 = !DIDerivedType(tag: DW_TAG_member, name: "fe_length", scope: !753, file: !754, line: 22, baseType: !757, size: 64, offset: 128)
!760 = !DIDerivedType(tag: DW_TAG_member, name: "fe_reserved64", scope: !753, file: !754, line: 23, baseType: !761, size: 128, offset: 192)
!761 = !DICompositeType(tag: DW_TAG_array_type, baseType: !757, size: 128, elements: !762)
!762 = !{!467}
!763 = !DIDerivedType(tag: DW_TAG_member, name: "fe_flags", scope: !753, file: !754, line: 24, baseType: !678, size: 32, offset: 320)
!764 = !DIDerivedType(tag: DW_TAG_member, name: "fe_reserved", scope: !753, file: !754, line: 25, baseType: !765, size: 96, offset: 352)
!765 = !DICompositeType(tag: DW_TAG_array_type, baseType: !678, size: 96, elements: !297)
!766 = !DIDerivedType(tag: DW_TAG_member, name: "update_time", scope: !623, file: !36, line: 1757, baseType: !767, size: 32, offset: 544)
!767 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !768, size: 32)
!768 = !DISubroutineType(types: !769)
!769 = !{!206, !595, !770, !206}
!770 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !697, size: 32)
!771 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_open", scope: !623, file: !36, line: 1758, baseType: !772, size: 32, offset: 576)
!772 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !773, size: 32)
!773 = !DISubroutineType(types: !774)
!774 = !{!206, !595, !560, !708, !7, !335, !478}
!775 = !DIDerivedType(tag: DW_TAG_member, name: "tmpfile", scope: !623, file: !36, line: 1761, baseType: !668, size: 32, offset: 608)
!776 = !DIDerivedType(tag: DW_TAG_member, name: "set_acl", scope: !623, file: !36, line: 1762, baseType: !777, size: 32, offset: 640)
!777 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !778, size: 32)
!778 = !DISubroutineType(types: !779)
!779 = !{!206, !595, !617, !206}
!780 = !DIDerivedType(tag: DW_TAG_member, name: "i_sb", scope: !596, file: !36, line: 585, baseType: !781, size: 32, offset: 224)
!781 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !782, size: 32)
!782 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "super_block", file: !36, line: 1340, size: 7680, elements: !783)
!783 = !{!784, !785, !786, !787, !788, !789, !826, !2038, !2078, !2161, !2165, !2166, !2167, !2168, !2169, !2170, !2171, !2172, !2177, !2181, !2185, !2186, !2219, !2220, !2223, !2224, !2225, !2266, !2294, !2296, !2304, !2305, !2306, !2308, !2309, !2310, !2311, !2370, !2371, !2386, !2387, !2388, !2391, !2392, !2393, !2416, !2417, !2418, !2419, !2420, !2421, !2422, !2423, !2424}
!784 = !DIDerivedType(tag: DW_TAG_member, name: "s_list", scope: !782, file: !36, line: 1341, baseType: !212, size: 64)
!785 = !DIDerivedType(tag: DW_TAG_member, name: "s_dev", scope: !782, file: !36, line: 1342, baseType: !676, size: 32, offset: 64)
!786 = !DIDerivedType(tag: DW_TAG_member, name: "s_blocksize_bits", scope: !782, file: !36, line: 1343, baseType: !440, size: 8, offset: 96)
!787 = !DIDerivedType(tag: DW_TAG_member, name: "s_blocksize", scope: !782, file: !36, line: 1344, baseType: !402, size: 32, offset: 128)
!788 = !DIDerivedType(tag: DW_TAG_member, name: "s_maxbytes", scope: !782, file: !36, line: 1345, baseType: !493, size: 64, offset: 192)
!789 = !DIDerivedType(tag: DW_TAG_member, name: "s_type", scope: !782, file: !36, line: 1346, baseType: !790, size: 32, offset: 256)
!790 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !791, size: 32)
!791 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_system_type", file: !36, line: 2073, size: 224, elements: !792)
!792 = !{!793, !794, !795, !799, !803, !804, !805, !815, !819, !820, !821, !823, !824, !825}
!793 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !791, file: !36, line: 2074, baseType: !231, size: 32)
!794 = !DIDerivedType(tag: DW_TAG_member, name: "fs_flags", scope: !791, file: !36, line: 2075, baseType: !206, size: 32, offset: 32)
!795 = !DIDerivedType(tag: DW_TAG_member, name: "mount", scope: !791, file: !36, line: 2081, baseType: !796, size: 32, offset: 64)
!796 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !797, size: 32)
!797 = !DISubroutineType(types: !798)
!798 = !{!560, !790, !206, !231, !363}
!799 = !DIDerivedType(tag: DW_TAG_member, name: "kill_sb", scope: !791, file: !36, line: 2083, baseType: !800, size: 32, offset: 96)
!800 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !801, size: 32)
!801 = !DISubroutineType(types: !802)
!802 = !{null, !781}
!803 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !791, file: !36, line: 2084, baseType: !207, size: 32, offset: 128)
!804 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !791, file: !36, line: 2085, baseType: !790, size: 32, offset: 160)
!805 = !DIDerivedType(tag: DW_TAG_member, name: "fs_supers", scope: !791, file: !36, line: 2086, baseType: !806, size: 32, offset: 192)
!806 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hlist_head", file: !213, line: 189, size: 32, elements: !807)
!807 = !{!808}
!808 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !806, file: !213, line: 190, baseType: !809, size: 32)
!809 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !810, size: 32)
!810 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hlist_node", file: !213, line: 193, size: 64, elements: !811)
!811 = !{!812, !813}
!812 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !810, file: !213, line: 194, baseType: !809, size: 32)
!813 = !DIDerivedType(tag: DW_TAG_member, name: "pprev", scope: !810, file: !213, line: 194, baseType: !814, size: 32, offset: 32)
!814 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !809, size: 32)
!815 = !DIDerivedType(tag: DW_TAG_member, name: "s_lock_key", scope: !791, file: !36, line: 2088, baseType: !816, offset: 224)
!816 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "lock_class_key", file: !817, line: 529, elements: !818)
!817 = !DIFile(filename: "./include/linux/lockdep.h", directory: "/home/swb/ldr-linux")
!818 = !{}
!819 = !DIDerivedType(tag: DW_TAG_member, name: "s_umount_key", scope: !791, file: !36, line: 2089, baseType: !816, offset: 224)
!820 = !DIDerivedType(tag: DW_TAG_member, name: "s_vfs_rename_key", scope: !791, file: !36, line: 2090, baseType: !816, offset: 224)
!821 = !DIDerivedType(tag: DW_TAG_member, name: "s_writers_key", scope: !791, file: !36, line: 2091, baseType: !822, offset: 224)
!822 = !DICompositeType(tag: DW_TAG_array_type, baseType: !816, elements: !297)
!823 = !DIDerivedType(tag: DW_TAG_member, name: "i_lock_key", scope: !791, file: !36, line: 2093, baseType: !816, offset: 224)
!824 = !DIDerivedType(tag: DW_TAG_member, name: "i_mutex_key", scope: !791, file: !36, line: 2094, baseType: !816, offset: 224)
!825 = !DIDerivedType(tag: DW_TAG_member, name: "i_mutex_dir_key", scope: !791, file: !36, line: 2095, baseType: !816, offset: 224)
!826 = !DIDerivedType(tag: DW_TAG_member, name: "s_op", scope: !782, file: !36, line: 1347, baseType: !827, size: 32, offset: 288)
!827 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !828, size: 32)
!828 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !829)
!829 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "super_operations", file: !36, line: 1807, size: 800, elements: !830)
!830 = !{!831, !835, !839, !843, !849, !853, !854, !855, !859, !863, !864, !865, !866, !872, !876, !877, !881, !882, !883, !884, !888, !892, !942, !2024, !2037}
!831 = !DIDerivedType(tag: DW_TAG_member, name: "alloc_inode", scope: !829, file: !36, line: 1808, baseType: !832, size: 32)
!832 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !833, size: 32)
!833 = !DISubroutineType(types: !834)
!834 = !{!595, !781}
!835 = !DIDerivedType(tag: DW_TAG_member, name: "destroy_inode", scope: !829, file: !36, line: 1809, baseType: !836, size: 32, offset: 32)
!836 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !837, size: 32)
!837 = !DISubroutineType(types: !838)
!838 = !{null, !595}
!839 = !DIDerivedType(tag: DW_TAG_member, name: "dirty_inode", scope: !829, file: !36, line: 1811, baseType: !840, size: 32, offset: 64)
!840 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !841, size: 32)
!841 = !DISubroutineType(types: !842)
!842 = !{null, !595, !206}
!843 = !DIDerivedType(tag: DW_TAG_member, name: "write_inode", scope: !829, file: !36, line: 1812, baseType: !844, size: 32, offset: 96)
!844 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !845, size: 32)
!845 = !DISubroutineType(types: !846)
!846 = !{!206, !595, !847}
!847 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !848, size: 32)
!848 = !DICompositeType(tag: DW_TAG_structure_type, name: "writeback_control", file: !36, line: 274, flags: DIFlagFwdDecl)
!849 = !DIDerivedType(tag: DW_TAG_member, name: "drop_inode", scope: !829, file: !36, line: 1813, baseType: !850, size: 32, offset: 128)
!850 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !851, size: 32)
!851 = !DISubroutineType(types: !852)
!852 = !{!206, !595}
!853 = !DIDerivedType(tag: DW_TAG_member, name: "evict_inode", scope: !829, file: !36, line: 1814, baseType: !836, size: 32, offset: 160)
!854 = !DIDerivedType(tag: DW_TAG_member, name: "put_super", scope: !829, file: !36, line: 1815, baseType: !800, size: 32, offset: 192)
!855 = !DIDerivedType(tag: DW_TAG_member, name: "sync_fs", scope: !829, file: !36, line: 1816, baseType: !856, size: 32, offset: 224)
!856 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !857, size: 32)
!857 = !DISubroutineType(types: !858)
!858 = !{!206, !781, !206}
!859 = !DIDerivedType(tag: DW_TAG_member, name: "freeze_super", scope: !829, file: !36, line: 1817, baseType: !860, size: 32, offset: 256)
!860 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !861, size: 32)
!861 = !DISubroutineType(types: !862)
!862 = !{!206, !781}
!863 = !DIDerivedType(tag: DW_TAG_member, name: "freeze_fs", scope: !829, file: !36, line: 1818, baseType: !860, size: 32, offset: 288)
!864 = !DIDerivedType(tag: DW_TAG_member, name: "thaw_super", scope: !829, file: !36, line: 1819, baseType: !860, size: 32, offset: 320)
!865 = !DIDerivedType(tag: DW_TAG_member, name: "unfreeze_fs", scope: !829, file: !36, line: 1820, baseType: !860, size: 32, offset: 352)
!866 = !DIDerivedType(tag: DW_TAG_member, name: "statfs", scope: !829, file: !36, line: 1821, baseType: !867, size: 32, offset: 384)
!867 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !868, size: 32)
!868 = !DISubroutineType(types: !869)
!869 = !{!206, !560, !870}
!870 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !871, size: 32)
!871 = !DICompositeType(tag: DW_TAG_structure_type, name: "kstatfs", file: !36, line: 52, flags: DIFlagFwdDecl)
!872 = !DIDerivedType(tag: DW_TAG_member, name: "remount_fs", scope: !829, file: !36, line: 1822, baseType: !873, size: 32, offset: 416)
!873 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !874, size: 32)
!874 = !DISubroutineType(types: !875)
!875 = !{!206, !781, !478, !296}
!876 = !DIDerivedType(tag: DW_TAG_member, name: "umount_begin", scope: !829, file: !36, line: 1823, baseType: !800, size: 32, offset: 448)
!877 = !DIDerivedType(tag: DW_TAG_member, name: "show_options", scope: !829, file: !36, line: 1825, baseType: !878, size: 32, offset: 480)
!878 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !879, size: 32)
!879 = !DISubroutineType(types: !880)
!880 = !{!206, !483, !560}
!881 = !DIDerivedType(tag: DW_TAG_member, name: "show_devname", scope: !829, file: !36, line: 1826, baseType: !878, size: 32, offset: 512)
!882 = !DIDerivedType(tag: DW_TAG_member, name: "show_path", scope: !829, file: !36, line: 1827, baseType: !878, size: 32, offset: 544)
!883 = !DIDerivedType(tag: DW_TAG_member, name: "show_stats", scope: !829, file: !36, line: 1828, baseType: !878, size: 32, offset: 576)
!884 = !DIDerivedType(tag: DW_TAG_member, name: "quota_read", scope: !829, file: !36, line: 1830, baseType: !885, size: 32, offset: 608)
!885 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !886, size: 32)
!886 = !DISubroutineType(types: !887)
!887 = !{!327, !781, !206, !296, !340, !493}
!888 = !DIDerivedType(tag: DW_TAG_member, name: "quota_write", scope: !829, file: !36, line: 1831, baseType: !889, size: 32, offset: 640)
!889 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !890, size: 32)
!890 = !DISubroutineType(types: !891)
!891 = !{!327, !781, !206, !231, !340, !493}
!892 = !DIDerivedType(tag: DW_TAG_member, name: "get_dquots", scope: !829, file: !36, line: 1832, baseType: !893, size: 32, offset: 672)
!893 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !894, size: 32)
!894 = !DISubroutineType(types: !895)
!895 = !{!896, !595}
!896 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !897, size: 32)
!897 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !898, size: 32)
!898 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dquot", file: !20, line: 295, size: 1280, elements: !899)
!899 = !{!900, !901, !902, !903, !904, !905, !906, !907, !908, !924, !925, !926}
!900 = !DIDerivedType(tag: DW_TAG_member, name: "dq_hash", scope: !898, file: !20, line: 296, baseType: !810, size: 64)
!901 = !DIDerivedType(tag: DW_TAG_member, name: "dq_inuse", scope: !898, file: !20, line: 297, baseType: !212, size: 64, offset: 64)
!902 = !DIDerivedType(tag: DW_TAG_member, name: "dq_free", scope: !898, file: !20, line: 298, baseType: !212, size: 64, offset: 128)
!903 = !DIDerivedType(tag: DW_TAG_member, name: "dq_dirty", scope: !898, file: !20, line: 299, baseType: !212, size: 64, offset: 192)
!904 = !DIDerivedType(tag: DW_TAG_member, name: "dq_lock", scope: !898, file: !20, line: 300, baseType: !500, size: 160, offset: 256)
!905 = !DIDerivedType(tag: DW_TAG_member, name: "dq_dqb_lock", scope: !898, file: !20, line: 301, baseType: !242, size: 32, offset: 416)
!906 = !DIDerivedType(tag: DW_TAG_member, name: "dq_count", scope: !898, file: !20, line: 302, baseType: !390, size: 32, offset: 448)
!907 = !DIDerivedType(tag: DW_TAG_member, name: "dq_sb", scope: !898, file: !20, line: 303, baseType: !781, size: 32, offset: 480)
!908 = !DIDerivedType(tag: DW_TAG_member, name: "dq_id", scope: !898, file: !20, line: 304, baseType: !909, size: 64, offset: 512)
!909 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kqid", file: !20, line: 68, size: 64, elements: !910)
!910 = !{!911, !923}
!911 = !DIDerivedType(tag: DW_TAG_member, scope: !909, file: !20, line: 69, baseType: !912, size: 32)
!912 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !909, file: !20, line: 69, size: 32, elements: !913)
!913 = !{!914, !915, !916}
!914 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !912, file: !20, line: 70, baseType: !601, size: 32)
!915 = !DIDerivedType(tag: DW_TAG_member, name: "gid", scope: !912, file: !20, line: 71, baseType: !609, size: 32)
!916 = !DIDerivedType(tag: DW_TAG_member, name: "projid", scope: !912, file: !20, line: 72, baseType: !917, size: 32)
!917 = !DIDerivedType(tag: DW_TAG_typedef, name: "kprojid_t", file: !918, line: 24, baseType: !919)
!918 = !DIFile(filename: "./include/linux/projid.h", directory: "/home/swb/ldr-linux")
!919 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !918, line: 22, size: 32, elements: !920)
!920 = !{!921}
!921 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !919, file: !918, line: 23, baseType: !922, size: 32)
!922 = !DIDerivedType(tag: DW_TAG_typedef, name: "projid_t", file: !918, line: 20, baseType: !607)
!923 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !909, file: !20, line: 74, baseType: !19, size: 32, offset: 32)
!924 = !DIDerivedType(tag: DW_TAG_member, name: "dq_off", scope: !898, file: !20, line: 305, baseType: !493, size: 64, offset: 576)
!925 = !DIDerivedType(tag: DW_TAG_member, name: "dq_flags", scope: !898, file: !20, line: 306, baseType: !402, size: 32, offset: 640)
!926 = !DIDerivedType(tag: DW_TAG_member, name: "dq_dqb", scope: !898, file: !20, line: 307, baseType: !927, size: 576, offset: 704)
!927 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mem_dqblk", file: !20, line: 205, size: 576, elements: !928)
!928 = !{!929, !931, !932, !933, !934, !935, !936, !937, !941}
!929 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_bhardlimit", scope: !927, file: !20, line: 206, baseType: !930, size: 64)
!930 = !DIDerivedType(tag: DW_TAG_typedef, name: "qsize_t", file: !20, line: 66, baseType: !145)
!931 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_bsoftlimit", scope: !927, file: !20, line: 207, baseType: !930, size: 64, offset: 64)
!932 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_curspace", scope: !927, file: !20, line: 208, baseType: !930, size: 64, offset: 128)
!933 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_rsvspace", scope: !927, file: !20, line: 209, baseType: !930, size: 64, offset: 192)
!934 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_ihardlimit", scope: !927, file: !20, line: 210, baseType: !930, size: 64, offset: 256)
!935 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_isoftlimit", scope: !927, file: !20, line: 211, baseType: !930, size: 64, offset: 320)
!936 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_curinodes", scope: !927, file: !20, line: 212, baseType: !930, size: 64, offset: 384)
!937 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_btime", scope: !927, file: !20, line: 213, baseType: !938, size: 64, offset: 448)
!938 = !DIDerivedType(tag: DW_TAG_typedef, name: "time64_t", file: !939, line: 8, baseType: !940)
!939 = !DIFile(filename: "./include/linux/time64.h", directory: "/home/swb/ldr-linux")
!940 = !DIDerivedType(tag: DW_TAG_typedef, name: "__s64", file: !679, line: 30, baseType: !145)
!941 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_itime", scope: !927, file: !20, line: 214, baseType: !938, size: 64, offset: 512)
!942 = !DIDerivedType(tag: DW_TAG_member, name: "bdev_try_to_free_page", scope: !829, file: !36, line: 1834, baseType: !943, size: 32, offset: 704)
!943 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !944, size: 32)
!944 = !DISubroutineType(types: !945)
!945 = !{!206, !781, !946, !434}
!946 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !947, size: 32)
!947 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "page", file: !948, line: 42, size: 288, elements: !949)
!948 = !DIFile(filename: "./include/linux/mm_types.h", directory: "/home/swb/ldr-linux")
!949 = !{!950, !951, !1969, !1974, !1994, !2014, !2023}
!950 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !947, file: !948, line: 44, baseType: !402, size: 32)
!951 = !DIDerivedType(tag: DW_TAG_member, scope: !947, file: !948, line: 46, baseType: !952, size: 32, offset: 32)
!952 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !947, file: !948, line: 46, size: 32, elements: !953)
!953 = !{!954, !1967, !1968}
!954 = !DIDerivedType(tag: DW_TAG_member, name: "mapping", scope: !952, file: !948, line: 47, baseType: !955, size: 32)
!955 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !956, size: 32)
!956 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "address_space", file: !36, line: 393, size: 768, align: 32, elements: !957)
!957 = !{!958, !959, !960, !961, !962, !967, !1850, !1851, !1852, !1853, !1959, !1960, !1961, !1962, !1963, !1964}
!958 = !DIDerivedType(tag: DW_TAG_member, name: "host", scope: !956, file: !36, line: 394, baseType: !595, size: 32)
!959 = !DIDerivedType(tag: DW_TAG_member, name: "page_tree", scope: !956, file: !36, line: 395, baseType: !430, size: 64, offset: 32)
!960 = !DIDerivedType(tag: DW_TAG_member, name: "tree_lock", scope: !956, file: !36, line: 396, baseType: !242, size: 32, offset: 96)
!961 = !DIDerivedType(tag: DW_TAG_member, name: "i_mmap_writable", scope: !956, file: !36, line: 397, baseType: !390, size: 32, offset: 128)
!962 = !DIDerivedType(tag: DW_TAG_member, name: "i_mmap", scope: !956, file: !36, line: 398, baseType: !963, size: 64, offset: 160)
!963 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rb_root_cached", file: !399, line: 57, size: 64, elements: !964)
!964 = !{!965, !966}
!965 = !DIDerivedType(tag: DW_TAG_member, name: "rb_root", scope: !963, file: !399, line: 58, baseType: !416, size: 32)
!966 = !DIDerivedType(tag: DW_TAG_member, name: "rb_leftmost", scope: !963, file: !399, line: 59, baseType: !404, size: 32, offset: 32)
!967 = !DIDerivedType(tag: DW_TAG_member, name: "i_mmap_rwsem", scope: !956, file: !36, line: 399, baseType: !968, size: 192, offset: 224)
!968 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rw_semaphore", file: !969, line: 30, size: 192, elements: !970)
!969 = !DIFile(filename: "./include/linux/rwsem.h", directory: "/home/swb/ldr-linux")
!970 = !{!971, !972, !973, !975, !976}
!971 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !968, file: !969, line: 31, baseType: !504, size: 32)
!972 = !DIDerivedType(tag: DW_TAG_member, name: "wait_list", scope: !968, file: !969, line: 32, baseType: !212, size: 64, offset: 32)
!973 = !DIDerivedType(tag: DW_TAG_member, name: "wait_lock", scope: !968, file: !969, line: 33, baseType: !974, size: 32, offset: 96)
!974 = !DIDerivedType(tag: DW_TAG_typedef, name: "raw_spinlock_t", file: !243, line: 32, baseType: !250)
!975 = !DIDerivedType(tag: DW_TAG_member, name: "osq", scope: !968, file: !969, line: 35, baseType: !508, size: 32, offset: 128)
!976 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !968, file: !969, line: 40, baseType: !977, size: 32, offset: 160)
!977 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !978, size: 32)
!978 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "task_struct", file: !979, line: 559, size: 12288, elements: !980)
!979 = !DIFile(filename: "./include/linux/sched.h", directory: "/home/swb/ldr-linux")
!980 = !{!981, !983, !984, !985, !986, !987, !988, !989, !990, !991, !992, !993, !994, !995, !996, !997, !998, !1002, !1029, !1040, !1122, !1123, !1124, !1133, !1134, !1145, !1146, !1149, !1150, !1151, !1152, !1153, !1154, !1156, !1157, !1164, !1165, !1325, !1326, !1332, !1338, !1339, !1340, !1341, !1342, !1343, !1344, !1345, !1346, !1347, !1348, !1349, !1350, !1351, !1352, !1353, !1354, !1395, !1398, !1399, !1400, !1401, !1402, !1403, !1404, !1405, !1406, !1429, !1430, !1431, !1433, !1434, !1435, !1436, !1437, !1438, !1444, !1445, !1446, !1447, !1448, !1449, !1450, !1456, !1458, !1612, !1613, !1614, !1618, !1621, !1628, !1633, !1636, !1639, !1643, !1646, !1649, !1656, !1657, !1658, !1664, !1665, !1666, !1667, !1668, !1672, !1680, !1681, !1682, !1683, !1684, !1689, !1690, !1691, !1694, !1695, !1698, !1701, !1704, !1707, !1710, !1711, !1787, !1790, !1793, !1794, !1797, !1798, !1801, !1805, !1806, !1807, !1808, !1810, !1811, !1814, !1821, !1822, !1823, !1824, !1825, !1826, !1830, !1831, !1832, !1833, !1834, !1835}
!981 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !978, file: !979, line: 568, baseType: !982, size: 32)
!982 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !703)
!983 = !DIDerivedType(tag: DW_TAG_member, name: "stack", scope: !978, file: !979, line: 576, baseType: !363, size: 32, offset: 32)
!984 = !DIDerivedType(tag: DW_TAG_member, name: "usage", scope: !978, file: !979, line: 577, baseType: !390, size: 32, offset: 64)
!985 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !978, file: !979, line: 579, baseType: !7, size: 32, offset: 96)
!986 = !DIDerivedType(tag: DW_TAG_member, name: "ptrace", scope: !978, file: !979, line: 580, baseType: !7, size: 32, offset: 128)
!987 = !DIDerivedType(tag: DW_TAG_member, name: "wake_entry", scope: !978, file: !979, line: 583, baseType: !545, size: 32, offset: 160)
!988 = !DIDerivedType(tag: DW_TAG_member, name: "on_cpu", scope: !978, file: !979, line: 584, baseType: !206, size: 32, offset: 192)
!989 = !DIDerivedType(tag: DW_TAG_member, name: "wakee_flips", scope: !978, file: !979, line: 589, baseType: !7, size: 32, offset: 224)
!990 = !DIDerivedType(tag: DW_TAG_member, name: "wakee_flip_decay_ts", scope: !978, file: !979, line: 590, baseType: !402, size: 32, offset: 256)
!991 = !DIDerivedType(tag: DW_TAG_member, name: "last_wakee", scope: !978, file: !979, line: 591, baseType: !977, size: 32, offset: 288)
!992 = !DIDerivedType(tag: DW_TAG_member, name: "wake_cpu", scope: !978, file: !979, line: 593, baseType: !206, size: 32, offset: 320)
!993 = !DIDerivedType(tag: DW_TAG_member, name: "on_rq", scope: !978, file: !979, line: 595, baseType: !206, size: 32, offset: 352)
!994 = !DIDerivedType(tag: DW_TAG_member, name: "prio", scope: !978, file: !979, line: 597, baseType: !206, size: 32, offset: 384)
!995 = !DIDerivedType(tag: DW_TAG_member, name: "static_prio", scope: !978, file: !979, line: 598, baseType: !206, size: 32, offset: 416)
!996 = !DIDerivedType(tag: DW_TAG_member, name: "normal_prio", scope: !978, file: !979, line: 599, baseType: !206, size: 32, offset: 448)
!997 = !DIDerivedType(tag: DW_TAG_member, name: "rt_priority", scope: !978, file: !979, line: 600, baseType: !7, size: 32, offset: 480)
!998 = !DIDerivedType(tag: DW_TAG_member, name: "sched_class", scope: !978, file: !979, line: 602, baseType: !999, size: 32, offset: 512)
!999 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1000, size: 32)
!1000 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1001)
!1001 = !DICompositeType(tag: DW_TAG_structure_type, name: "sched_class", file: !979, line: 602, flags: DIFlagFwdDecl)
!1002 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !978, file: !979, line: 603, baseType: !1003, size: 1536, offset: 1024)
!1003 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_entity", file: !979, line: 417, size: 1536, elements: !1004)
!1004 = !{!1005, !1010, !1011, !1012, !1013, !1014, !1015, !1016, !1017, !1018, !1020}
!1005 = !DIDerivedType(tag: DW_TAG_member, name: "load", scope: !1003, file: !979, line: 419, baseType: !1006, size: 64)
!1006 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "load_weight", file: !979, line: 315, size: 64, elements: !1007)
!1007 = !{!1008, !1009}
!1008 = !DIDerivedType(tag: DW_TAG_member, name: "weight", scope: !1006, file: !979, line: 316, baseType: !402, size: 32)
!1009 = !DIDerivedType(tag: DW_TAG_member, name: "inv_weight", scope: !1006, file: !979, line: 317, baseType: !261, size: 32, offset: 32)
!1010 = !DIDerivedType(tag: DW_TAG_member, name: "run_node", scope: !1003, file: !979, line: 420, baseType: !398, size: 96, align: 32, offset: 64)
!1011 = !DIDerivedType(tag: DW_TAG_member, name: "group_node", scope: !1003, file: !979, line: 421, baseType: !212, size: 64, offset: 160)
!1012 = !DIDerivedType(tag: DW_TAG_member, name: "on_rq", scope: !1003, file: !979, line: 422, baseType: !7, size: 32, offset: 224)
!1013 = !DIDerivedType(tag: DW_TAG_member, name: "exec_start", scope: !1003, file: !979, line: 424, baseType: !497, size: 64, offset: 256)
!1014 = !DIDerivedType(tag: DW_TAG_member, name: "sum_exec_runtime", scope: !1003, file: !979, line: 425, baseType: !497, size: 64, offset: 320)
!1015 = !DIDerivedType(tag: DW_TAG_member, name: "vruntime", scope: !1003, file: !979, line: 426, baseType: !497, size: 64, offset: 384)
!1016 = !DIDerivedType(tag: DW_TAG_member, name: "prev_sum_exec_runtime", scope: !1003, file: !979, line: 427, baseType: !497, size: 64, offset: 448)
!1017 = !DIDerivedType(tag: DW_TAG_member, name: "nr_migrations", scope: !1003, file: !979, line: 429, baseType: !497, size: 64, offset: 512)
!1018 = !DIDerivedType(tag: DW_TAG_member, name: "statistics", scope: !1003, file: !979, line: 431, baseType: !1019, offset: 576)
!1019 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_statistics", file: !979, line: 381, elements: !818)
!1020 = !DIDerivedType(tag: DW_TAG_member, name: "avg", scope: !1003, file: !979, line: 449, baseType: !1021, size: 256, align: 512, offset: 1024)
!1021 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_avg", file: !979, line: 372, size: 256, elements: !1022)
!1022 = !{!1023, !1024, !1025, !1026, !1027, !1028}
!1023 = !DIDerivedType(tag: DW_TAG_member, name: "last_update_time", scope: !1021, file: !979, line: 373, baseType: !497, size: 64)
!1024 = !DIDerivedType(tag: DW_TAG_member, name: "load_sum", scope: !1021, file: !979, line: 374, baseType: !497, size: 64, offset: 64)
!1025 = !DIDerivedType(tag: DW_TAG_member, name: "util_sum", scope: !1021, file: !979, line: 375, baseType: !261, size: 32, offset: 128)
!1026 = !DIDerivedType(tag: DW_TAG_member, name: "period_contrib", scope: !1021, file: !979, line: 376, baseType: !261, size: 32, offset: 160)
!1027 = !DIDerivedType(tag: DW_TAG_member, name: "load_avg", scope: !1021, file: !979, line: 377, baseType: !402, size: 32, offset: 192)
!1028 = !DIDerivedType(tag: DW_TAG_member, name: "util_avg", scope: !1021, file: !979, line: 378, baseType: !402, size: 32, offset: 224)
!1029 = !DIDerivedType(tag: DW_TAG_member, name: "rt", scope: !978, file: !979, line: 604, baseType: !1030, size: 224, offset: 2560)
!1030 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_rt_entity", file: !979, line: 453, size: 224, elements: !1031)
!1031 = !{!1032, !1033, !1034, !1035, !1036, !1037, !1038}
!1032 = !DIDerivedType(tag: DW_TAG_member, name: "run_list", scope: !1030, file: !979, line: 454, baseType: !212, size: 64)
!1033 = !DIDerivedType(tag: DW_TAG_member, name: "timeout", scope: !1030, file: !979, line: 455, baseType: !402, size: 32, offset: 64)
!1034 = !DIDerivedType(tag: DW_TAG_member, name: "watchdog_stamp", scope: !1030, file: !979, line: 456, baseType: !402, size: 32, offset: 96)
!1035 = !DIDerivedType(tag: DW_TAG_member, name: "time_slice", scope: !1030, file: !979, line: 457, baseType: !7, size: 32, offset: 128)
!1036 = !DIDerivedType(tag: DW_TAG_member, name: "on_rq", scope: !1030, file: !979, line: 458, baseType: !268, size: 16, offset: 160)
!1037 = !DIDerivedType(tag: DW_TAG_member, name: "on_list", scope: !1030, file: !979, line: 459, baseType: !268, size: 16, offset: 176)
!1038 = !DIDerivedType(tag: DW_TAG_member, name: "back", scope: !1030, file: !979, line: 461, baseType: !1039, size: 32, offset: 192)
!1039 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1030, size: 32)
!1040 = !DIDerivedType(tag: DW_TAG_member, name: "dl", scope: !978, file: !979, line: 608, baseType: !1041, size: 1536, offset: 2816)
!1041 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_dl_entity", file: !979, line: 471, size: 1536, elements: !1042)
!1042 = !{!1043, !1044, !1045, !1046, !1047, !1048, !1049, !1051, !1052, !1053, !1054, !1055, !1056, !1057, !1121}
!1043 = !DIDerivedType(tag: DW_TAG_member, name: "rb_node", scope: !1041, file: !979, line: 472, baseType: !398, size: 96, align: 32)
!1044 = !DIDerivedType(tag: DW_TAG_member, name: "dl_runtime", scope: !1041, file: !979, line: 479, baseType: !497, size: 64, offset: 128)
!1045 = !DIDerivedType(tag: DW_TAG_member, name: "dl_deadline", scope: !1041, file: !979, line: 480, baseType: !497, size: 64, offset: 192)
!1046 = !DIDerivedType(tag: DW_TAG_member, name: "dl_period", scope: !1041, file: !979, line: 481, baseType: !497, size: 64, offset: 256)
!1047 = !DIDerivedType(tag: DW_TAG_member, name: "dl_bw", scope: !1041, file: !979, line: 482, baseType: !497, size: 64, offset: 320)
!1048 = !DIDerivedType(tag: DW_TAG_member, name: "dl_density", scope: !1041, file: !979, line: 483, baseType: !497, size: 64, offset: 384)
!1049 = !DIDerivedType(tag: DW_TAG_member, name: "runtime", scope: !1041, file: !979, line: 490, baseType: !1050, size: 64, offset: 448)
!1050 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !262, line: 25, baseType: !145)
!1051 = !DIDerivedType(tag: DW_TAG_member, name: "deadline", scope: !1041, file: !979, line: 491, baseType: !497, size: 64, offset: 512)
!1052 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1041, file: !979, line: 492, baseType: !7, size: 32, offset: 576)
!1053 = !DIDerivedType(tag: DW_TAG_member, name: "dl_throttled", scope: !1041, file: !979, line: 515, baseType: !206, size: 32, offset: 608)
!1054 = !DIDerivedType(tag: DW_TAG_member, name: "dl_boosted", scope: !1041, file: !979, line: 516, baseType: !206, size: 32, offset: 640)
!1055 = !DIDerivedType(tag: DW_TAG_member, name: "dl_yielded", scope: !1041, file: !979, line: 517, baseType: !206, size: 32, offset: 672)
!1056 = !DIDerivedType(tag: DW_TAG_member, name: "dl_non_contending", scope: !1041, file: !979, line: 518, baseType: !206, size: 32, offset: 704)
!1057 = !DIDerivedType(tag: DW_TAG_member, name: "dl_timer", scope: !1041, file: !979, line: 524, baseType: !1058, size: 384, offset: 768)
!1058 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hrtimer", file: !26, line: 93, size: 384, elements: !1059)
!1059 = !{!1060, !1068, !1069, !1074, !1118, !1120}
!1060 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !1058, file: !26, line: 94, baseType: !1061, size: 192)
!1061 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timerqueue_node", file: !1062, line: 9, size: 192, elements: !1063)
!1062 = !DIFile(filename: "./include/linux/timerqueue.h", directory: "/home/swb/ldr-linux")
!1063 = !{!1064, !1065}
!1064 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !1061, file: !1062, line: 10, baseType: !398, size: 96, align: 32)
!1065 = !DIDerivedType(tag: DW_TAG_member, name: "expires", scope: !1061, file: !1062, line: 11, baseType: !1066, size: 64, offset: 128)
!1066 = !DIDerivedType(tag: DW_TAG_typedef, name: "ktime_t", file: !1067, line: 28, baseType: !1050)
!1067 = !DIFile(filename: "./include/linux/ktime.h", directory: "/home/swb/ldr-linux")
!1068 = !DIDerivedType(tag: DW_TAG_member, name: "_softexpires", scope: !1058, file: !26, line: 95, baseType: !1066, size: 64, offset: 192)
!1069 = !DIDerivedType(tag: DW_TAG_member, name: "function", scope: !1058, file: !26, line: 96, baseType: !1070, size: 32, offset: 256)
!1070 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1071, size: 32)
!1071 = !DISubroutineType(types: !1072)
!1072 = !{!25, !1073}
!1073 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1058, size: 32)
!1074 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !1058, file: !26, line: 97, baseType: !1075, size: 32, offset: 288)
!1075 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1076, size: 32)
!1076 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hrtimer_clock_base", file: !26, line: 130, size: 256, align: 256, elements: !1077)
!1077 = !{!1078, !1103, !1104, !1107, !1113, !1117}
!1078 = !DIDerivedType(tag: DW_TAG_member, name: "cpu_base", scope: !1076, file: !26, line: 131, baseType: !1079, size: 32)
!1079 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1080, size: 32)
!1080 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hrtimer_cpu_base", file: !26, line: 174, size: 1536, align: 512, elements: !1081)
!1081 = !{!1082, !1083, !1084, !1085, !1086, !1087, !1088, !1089, !1090, !1091, !1092, !1093, !1094, !1095, !1096, !1097, !1098, !1099}
!1082 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !1080, file: !26, line: 175, baseType: !974, size: 32)
!1083 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !1080, file: !26, line: 176, baseType: !565, size: 32, offset: 32)
!1084 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !1080, file: !26, line: 177, baseType: !1073, size: 32, offset: 64)
!1085 = !DIDerivedType(tag: DW_TAG_member, name: "cpu", scope: !1080, file: !26, line: 178, baseType: !7, size: 32, offset: 96)
!1086 = !DIDerivedType(tag: DW_TAG_member, name: "active_bases", scope: !1080, file: !26, line: 179, baseType: !7, size: 32, offset: 128)
!1087 = !DIDerivedType(tag: DW_TAG_member, name: "clock_was_set_seq", scope: !1080, file: !26, line: 180, baseType: !7, size: 32, offset: 160)
!1088 = !DIDerivedType(tag: DW_TAG_member, name: "migration_enabled", scope: !1080, file: !26, line: 181, baseType: !357, size: 8, offset: 192)
!1089 = !DIDerivedType(tag: DW_TAG_member, name: "nohz_active", scope: !1080, file: !26, line: 182, baseType: !357, size: 8, offset: 200)
!1090 = !DIDerivedType(tag: DW_TAG_member, name: "in_hrtirq", scope: !1080, file: !26, line: 184, baseType: !7, size: 1, offset: 208, flags: DIFlagBitField, extraData: i64 208)
!1091 = !DIDerivedType(tag: DW_TAG_member, name: "hres_active", scope: !1080, file: !26, line: 185, baseType: !7, size: 1, offset: 209, flags: DIFlagBitField, extraData: i64 208)
!1092 = !DIDerivedType(tag: DW_TAG_member, name: "hang_detected", scope: !1080, file: !26, line: 186, baseType: !7, size: 1, offset: 210, flags: DIFlagBitField, extraData: i64 208)
!1093 = !DIDerivedType(tag: DW_TAG_member, name: "expires_next", scope: !1080, file: !26, line: 187, baseType: !1066, size: 64, offset: 256)
!1094 = !DIDerivedType(tag: DW_TAG_member, name: "next_timer", scope: !1080, file: !26, line: 188, baseType: !1073, size: 32, offset: 320)
!1095 = !DIDerivedType(tag: DW_TAG_member, name: "nr_events", scope: !1080, file: !26, line: 189, baseType: !7, size: 32, offset: 352)
!1096 = !DIDerivedType(tag: DW_TAG_member, name: "nr_retries", scope: !1080, file: !26, line: 190, baseType: !7, size: 32, offset: 384)
!1097 = !DIDerivedType(tag: DW_TAG_member, name: "nr_hangs", scope: !1080, file: !26, line: 191, baseType: !7, size: 32, offset: 416)
!1098 = !DIDerivedType(tag: DW_TAG_member, name: "max_hang_time", scope: !1080, file: !26, line: 192, baseType: !7, size: 32, offset: 448)
!1099 = !DIDerivedType(tag: DW_TAG_member, name: "clock_base", scope: !1080, file: !26, line: 194, baseType: !1100, size: 1024, offset: 512)
!1100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1076, size: 1024, elements: !1101)
!1101 = !{!1102}
!1102 = !DISubrange(count: 4)
!1103 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !1076, file: !26, line: 132, baseType: !206, size: 32, offset: 32)
!1104 = !DIDerivedType(tag: DW_TAG_member, name: "clockid", scope: !1076, file: !26, line: 133, baseType: !1105, size: 32, offset: 64)
!1105 = !DIDerivedType(tag: DW_TAG_typedef, name: "clockid_t", file: !213, line: 27, baseType: !1106)
!1106 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_clockid_t", file: !329, line: 92, baseType: !206)
!1107 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !1076, file: !26, line: 134, baseType: !1108, size: 64, offset: 96)
!1108 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timerqueue_head", file: !1062, line: 14, size: 64, elements: !1109)
!1109 = !{!1110, !1111}
!1110 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1108, file: !1062, line: 15, baseType: !416, size: 32)
!1111 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1108, file: !1062, line: 16, baseType: !1112, size: 32, offset: 32)
!1112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1061, size: 32)
!1113 = !DIDerivedType(tag: DW_TAG_member, name: "get_time", scope: !1076, file: !26, line: 135, baseType: !1114, size: 32, offset: 160)
!1114 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1115, size: 32)
!1115 = !DISubroutineType(types: !1116)
!1116 = !{!1066}
!1117 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !1076, file: !26, line: 136, baseType: !1066, size: 64, offset: 192)
!1118 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !1058, file: !26, line: 98, baseType: !1119, size: 8, offset: 320)
!1119 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !262, line: 17, baseType: !440)
!1120 = !DIDerivedType(tag: DW_TAG_member, name: "is_rel", scope: !1058, file: !26, line: 99, baseType: !1119, size: 8, offset: 328)
!1121 = !DIDerivedType(tag: DW_TAG_member, name: "inactive_timer", scope: !1041, file: !979, line: 533, baseType: !1058, size: 384, offset: 1152)
!1122 = !DIDerivedType(tag: DW_TAG_member, name: "policy", scope: !978, file: !979, line: 619, baseType: !7, size: 32, offset: 4352)
!1123 = !DIDerivedType(tag: DW_TAG_member, name: "nr_cpus_allowed", scope: !978, file: !979, line: 620, baseType: !206, size: 32, offset: 4384)
!1124 = !DIDerivedType(tag: DW_TAG_member, name: "cpus_allowed", scope: !978, file: !979, line: 621, baseType: !1125, size: 32, offset: 4416)
!1125 = !DIDerivedType(tag: DW_TAG_typedef, name: "cpumask_t", file: !1126, line: 16, baseType: !1127)
!1126 = !DIFile(filename: "./include/linux/cpumask.h", directory: "/home/swb/ldr-linux")
!1127 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cpumask", file: !1126, line: 16, size: 32, elements: !1128)
!1128 = !{!1129}
!1129 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !1127, file: !1126, line: 16, baseType: !1130, size: 32)
!1130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !402, size: 32, elements: !1131)
!1131 = !{!1132}
!1132 = !DISubrange(count: 1)
!1133 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_read_lock_nesting", scope: !978, file: !979, line: 624, baseType: !206, size: 32, offset: 4448)
!1134 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_read_unlock_special", scope: !978, file: !979, line: 625, baseType: !1135, size: 32, offset: 4480)
!1135 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "rcu_special", file: !979, line: 536, size: 32, elements: !1136)
!1136 = !{!1137, !1144}
!1137 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !1135, file: !979, line: 544, baseType: !1138, size: 32)
!1138 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1135, file: !979, line: 537, size: 32, elements: !1139)
!1139 = !{!1140, !1141, !1142, !1143}
!1140 = !DIDerivedType(tag: DW_TAG_member, name: "blocked", scope: !1138, file: !979, line: 538, baseType: !1119, size: 8)
!1141 = !DIDerivedType(tag: DW_TAG_member, name: "need_qs", scope: !1138, file: !979, line: 539, baseType: !1119, size: 8, offset: 8)
!1142 = !DIDerivedType(tag: DW_TAG_member, name: "exp_need_qs", scope: !1138, file: !979, line: 540, baseType: !1119, size: 8, offset: 16)
!1143 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1138, file: !979, line: 543, baseType: !1119, size: 8, offset: 24)
!1144 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !1135, file: !979, line: 545, baseType: !261, size: 32)
!1145 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_node_entry", scope: !978, file: !979, line: 626, baseType: !212, size: 64, offset: 4512)
!1146 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_blocked_node", scope: !978, file: !979, line: 627, baseType: !1147, size: 32, offset: 4576)
!1147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1148, size: 32)
!1148 = !DICompositeType(tag: DW_TAG_structure_type, name: "rcu_node", file: !979, line: 46, flags: DIFlagFwdDecl)
!1149 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_tasks_nvcsw", scope: !978, file: !979, line: 631, baseType: !402, size: 32, offset: 4608)
!1150 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_tasks_holdout", scope: !978, file: !979, line: 632, baseType: !1119, size: 8, offset: 4640)
!1151 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_tasks_idx", scope: !978, file: !979, line: 633, baseType: !1119, size: 8, offset: 4648)
!1152 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_tasks_idle_cpu", scope: !978, file: !979, line: 634, baseType: !206, size: 32, offset: 4672)
!1153 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_tasks_holdout_list", scope: !978, file: !979, line: 635, baseType: !212, size: 64, offset: 4704)
!1154 = !DIDerivedType(tag: DW_TAG_member, name: "sched_info", scope: !978, file: !979, line: 638, baseType: !1155, offset: 4768)
!1155 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_info", file: !979, line: 284, elements: !818)
!1156 = !DIDerivedType(tag: DW_TAG_member, name: "tasks", scope: !978, file: !979, line: 640, baseType: !212, size: 64, offset: 4768)
!1157 = !DIDerivedType(tag: DW_TAG_member, name: "pushable_tasks", scope: !978, file: !979, line: 642, baseType: !1158, size: 160, offset: 4832)
!1158 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "plist_node", file: !1159, line: 85, size: 160, elements: !1160)
!1159 = !DIFile(filename: "./include/linux/plist.h", directory: "/home/swb/ldr-linux")
!1160 = !{!1161, !1162, !1163}
!1161 = !DIDerivedType(tag: DW_TAG_member, name: "prio", scope: !1158, file: !1159, line: 86, baseType: !206, size: 32)
!1162 = !DIDerivedType(tag: DW_TAG_member, name: "prio_list", scope: !1158, file: !1159, line: 87, baseType: !212, size: 64, offset: 32)
!1163 = !DIDerivedType(tag: DW_TAG_member, name: "node_list", scope: !1158, file: !1159, line: 88, baseType: !212, size: 64, offset: 96)
!1164 = !DIDerivedType(tag: DW_TAG_member, name: "pushable_dl_tasks", scope: !978, file: !979, line: 643, baseType: !398, size: 96, align: 32, offset: 4992)
!1165 = !DIDerivedType(tag: DW_TAG_member, name: "mm", scope: !978, file: !979, line: 646, baseType: !1166, size: 32, offset: 5088)
!1166 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1167, size: 32)
!1167 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mm_struct", file: !948, line: 354, size: 3584, elements: !1168)
!1168 = !{!1169, !1204, !1205, !1206, !1210, !1211, !1212, !1213, !1214, !1219, !1220, !1221, !1222, !1223, !1224, !1225, !1226, !1227, !1228, !1229, !1230, !1231, !1232, !1233, !1234, !1235, !1236, !1237, !1238, !1239, !1240, !1241, !1242, !1243, !1244, !1245, !1246, !1250, !1256, !1259, !1262, !1276, !1277, !1300, !1301, !1302, !1305, !1306, !1309, !1310, !1311, !1314}
!1169 = !DIDerivedType(tag: DW_TAG_member, name: "mmap", scope: !1167, file: !948, line: 355, baseType: !1170, size: 32)
!1170 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1171, size: 32)
!1171 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vm_area_struct", file: !948, line: 278, size: 736, elements: !1172)
!1172 = !{!1173, !1174, !1175, !1176, !1177, !1178, !1179, !1180, !1184, !1185, !1190, !1191, !1194, !1198, !1199, !1200, !1201, !1202}
!1173 = !DIDerivedType(tag: DW_TAG_member, name: "vm_start", scope: !1171, file: !948, line: 281, baseType: !402, size: 32)
!1174 = !DIDerivedType(tag: DW_TAG_member, name: "vm_end", scope: !1171, file: !948, line: 282, baseType: !402, size: 32, offset: 32)
!1175 = !DIDerivedType(tag: DW_TAG_member, name: "vm_next", scope: !1171, file: !948, line: 286, baseType: !1170, size: 32, offset: 64)
!1176 = !DIDerivedType(tag: DW_TAG_member, name: "vm_prev", scope: !1171, file: !948, line: 286, baseType: !1170, size: 32, offset: 96)
!1177 = !DIDerivedType(tag: DW_TAG_member, name: "vm_rb", scope: !1171, file: !948, line: 288, baseType: !398, size: 96, align: 32, offset: 128)
!1178 = !DIDerivedType(tag: DW_TAG_member, name: "rb_subtree_gap", scope: !1171, file: !948, line: 296, baseType: !402, size: 32, offset: 224)
!1179 = !DIDerivedType(tag: DW_TAG_member, name: "vm_mm", scope: !1171, file: !948, line: 300, baseType: !1166, size: 32, offset: 256)
!1180 = !DIDerivedType(tag: DW_TAG_member, name: "vm_page_prot", scope: !1171, file: !948, line: 301, baseType: !1181, size: 32, offset: 288)
!1181 = !DIDerivedType(tag: DW_TAG_typedef, name: "pgprot_t", file: !1182, line: 54, baseType: !1183)
!1182 = !DIFile(filename: "./arch/arm/include/asm/pgtable-2level-types.h", directory: "/home/swb/ldr-linux")
!1183 = !DIDerivedType(tag: DW_TAG_typedef, name: "pteval_t", file: !1182, line: 24, baseType: !261)
!1184 = !DIDerivedType(tag: DW_TAG_member, name: "vm_flags", scope: !1171, file: !948, line: 302, baseType: !402, size: 32, offset: 320)
!1185 = !DIDerivedType(tag: DW_TAG_member, name: "shared", scope: !1171, file: !948, line: 311, baseType: !1186, size: 128, offset: 352)
!1186 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1171, file: !948, line: 308, size: 128, elements: !1187)
!1187 = !{!1188, !1189}
!1188 = !DIDerivedType(tag: DW_TAG_member, name: "rb", scope: !1186, file: !948, line: 309, baseType: !398, size: 96, align: 32)
!1189 = !DIDerivedType(tag: DW_TAG_member, name: "rb_subtree_last", scope: !1186, file: !948, line: 310, baseType: !402, size: 32, offset: 96)
!1190 = !DIDerivedType(tag: DW_TAG_member, name: "anon_vma_chain", scope: !1171, file: !948, line: 319, baseType: !212, size: 64, offset: 480)
!1191 = !DIDerivedType(tag: DW_TAG_member, name: "anon_vma", scope: !1171, file: !948, line: 321, baseType: !1192, size: 32, offset: 544)
!1192 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1193, size: 32)
!1193 = !DICompositeType(tag: DW_TAG_structure_type, name: "anon_vma", file: !948, line: 321, flags: DIFlagFwdDecl)
!1194 = !DIDerivedType(tag: DW_TAG_member, name: "vm_ops", scope: !1171, file: !948, line: 324, baseType: !1195, size: 32, offset: 576)
!1195 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1196, size: 32)
!1196 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1197)
!1197 = !DICompositeType(tag: DW_TAG_structure_type, name: "vm_operations_struct", file: !387, line: 214, flags: DIFlagFwdDecl)
!1198 = !DIDerivedType(tag: DW_TAG_member, name: "vm_pgoff", scope: !1171, file: !948, line: 327, baseType: !402, size: 32, offset: 608)
!1199 = !DIDerivedType(tag: DW_TAG_member, name: "vm_file", scope: !1171, file: !948, line: 329, baseType: !708, size: 32, offset: 640)
!1200 = !DIDerivedType(tag: DW_TAG_member, name: "vm_private_data", scope: !1171, file: !948, line: 330, baseType: !363, size: 32, offset: 672)
!1201 = !DIDerivedType(tag: DW_TAG_member, name: "swap_readahead_info", scope: !1171, file: !948, line: 332, baseType: !504, size: 32, offset: 704)
!1202 = !DIDerivedType(tag: DW_TAG_member, name: "vm_userfaultfd_ctx", scope: !1171, file: !948, line: 339, baseType: !1203, offset: 736)
!1203 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vm_userfaultfd_ctx", file: !948, line: 269, elements: !818)
!1204 = !DIDerivedType(tag: DW_TAG_member, name: "mm_rb", scope: !1167, file: !948, line: 356, baseType: !416, size: 32, offset: 32)
!1205 = !DIDerivedType(tag: DW_TAG_member, name: "vmacache_seqnum", scope: !1167, file: !948, line: 357, baseType: !497, size: 64, offset: 64)
!1206 = !DIDerivedType(tag: DW_TAG_member, name: "get_unmapped_area", scope: !1167, file: !948, line: 359, baseType: !1207, size: 32, offset: 128)
!1207 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1208, size: 32)
!1208 = !DISubroutineType(types: !1209)
!1209 = !{!402, !708, !402, !402, !402, !402}
!1210 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_base", scope: !1167, file: !948, line: 363, baseType: !402, size: 32, offset: 160)
!1211 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_legacy_base", scope: !1167, file: !948, line: 364, baseType: !402, size: 32, offset: 192)
!1212 = !DIDerivedType(tag: DW_TAG_member, name: "task_size", scope: !1167, file: !948, line: 370, baseType: !402, size: 32, offset: 224)
!1213 = !DIDerivedType(tag: DW_TAG_member, name: "highest_vm_end", scope: !1167, file: !948, line: 371, baseType: !402, size: 32, offset: 256)
!1214 = !DIDerivedType(tag: DW_TAG_member, name: "pgd", scope: !1167, file: !948, line: 372, baseType: !1215, size: 32, offset: 288)
!1215 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1216, size: 32)
!1216 = !DIDerivedType(tag: DW_TAG_typedef, name: "pgd_t", file: !1182, line: 53, baseType: !1217)
!1217 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1218, size: 64, elements: !762)
!1218 = !DIDerivedType(tag: DW_TAG_typedef, name: "pmdval_t", file: !1182, line: 25, baseType: !261)
!1219 = !DIDerivedType(tag: DW_TAG_member, name: "mm_users", scope: !1167, file: !948, line: 383, baseType: !390, size: 32, offset: 320)
!1220 = !DIDerivedType(tag: DW_TAG_member, name: "mm_count", scope: !1167, file: !948, line: 392, baseType: !390, size: 32, offset: 352)
!1221 = !DIDerivedType(tag: DW_TAG_member, name: "nr_ptes", scope: !1167, file: !948, line: 394, baseType: !504, size: 32, offset: 384)
!1222 = !DIDerivedType(tag: DW_TAG_member, name: "map_count", scope: !1167, file: !948, line: 398, baseType: !206, size: 32, offset: 416)
!1223 = !DIDerivedType(tag: DW_TAG_member, name: "page_table_lock", scope: !1167, file: !948, line: 400, baseType: !242, size: 32, offset: 448)
!1224 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_sem", scope: !1167, file: !948, line: 401, baseType: !968, size: 192, offset: 480)
!1225 = !DIDerivedType(tag: DW_TAG_member, name: "mmlist", scope: !1167, file: !948, line: 403, baseType: !212, size: 64, offset: 672)
!1226 = !DIDerivedType(tag: DW_TAG_member, name: "hiwater_rss", scope: !1167, file: !948, line: 409, baseType: !402, size: 32, offset: 736)
!1227 = !DIDerivedType(tag: DW_TAG_member, name: "hiwater_vm", scope: !1167, file: !948, line: 410, baseType: !402, size: 32, offset: 768)
!1228 = !DIDerivedType(tag: DW_TAG_member, name: "total_vm", scope: !1167, file: !948, line: 412, baseType: !402, size: 32, offset: 800)
!1229 = !DIDerivedType(tag: DW_TAG_member, name: "locked_vm", scope: !1167, file: !948, line: 413, baseType: !402, size: 32, offset: 832)
!1230 = !DIDerivedType(tag: DW_TAG_member, name: "pinned_vm", scope: !1167, file: !948, line: 414, baseType: !402, size: 32, offset: 864)
!1231 = !DIDerivedType(tag: DW_TAG_member, name: "data_vm", scope: !1167, file: !948, line: 415, baseType: !402, size: 32, offset: 896)
!1232 = !DIDerivedType(tag: DW_TAG_member, name: "exec_vm", scope: !1167, file: !948, line: 416, baseType: !402, size: 32, offset: 928)
!1233 = !DIDerivedType(tag: DW_TAG_member, name: "stack_vm", scope: !1167, file: !948, line: 417, baseType: !402, size: 32, offset: 960)
!1234 = !DIDerivedType(tag: DW_TAG_member, name: "def_flags", scope: !1167, file: !948, line: 418, baseType: !402, size: 32, offset: 992)
!1235 = !DIDerivedType(tag: DW_TAG_member, name: "start_code", scope: !1167, file: !948, line: 419, baseType: !402, size: 32, offset: 1024)
!1236 = !DIDerivedType(tag: DW_TAG_member, name: "end_code", scope: !1167, file: !948, line: 419, baseType: !402, size: 32, offset: 1056)
!1237 = !DIDerivedType(tag: DW_TAG_member, name: "start_data", scope: !1167, file: !948, line: 419, baseType: !402, size: 32, offset: 1088)
!1238 = !DIDerivedType(tag: DW_TAG_member, name: "end_data", scope: !1167, file: !948, line: 419, baseType: !402, size: 32, offset: 1120)
!1239 = !DIDerivedType(tag: DW_TAG_member, name: "start_brk", scope: !1167, file: !948, line: 420, baseType: !402, size: 32, offset: 1152)
!1240 = !DIDerivedType(tag: DW_TAG_member, name: "brk", scope: !1167, file: !948, line: 420, baseType: !402, size: 32, offset: 1184)
!1241 = !DIDerivedType(tag: DW_TAG_member, name: "start_stack", scope: !1167, file: !948, line: 420, baseType: !402, size: 32, offset: 1216)
!1242 = !DIDerivedType(tag: DW_TAG_member, name: "arg_start", scope: !1167, file: !948, line: 421, baseType: !402, size: 32, offset: 1248)
!1243 = !DIDerivedType(tag: DW_TAG_member, name: "arg_end", scope: !1167, file: !948, line: 421, baseType: !402, size: 32, offset: 1280)
!1244 = !DIDerivedType(tag: DW_TAG_member, name: "env_start", scope: !1167, file: !948, line: 421, baseType: !402, size: 32, offset: 1312)
!1245 = !DIDerivedType(tag: DW_TAG_member, name: "env_end", scope: !1167, file: !948, line: 421, baseType: !402, size: 32, offset: 1344)
!1246 = !DIDerivedType(tag: DW_TAG_member, name: "saved_auxv", scope: !1167, file: !948, line: 423, baseType: !1247, size: 1344, offset: 1376)
!1247 = !DICompositeType(tag: DW_TAG_array_type, baseType: !402, size: 1344, elements: !1248)
!1248 = !{!1249}
!1249 = !DISubrange(count: 42)
!1250 = !DIDerivedType(tag: DW_TAG_member, name: "rss_stat", scope: !1167, file: !948, line: 429, baseType: !1251, size: 128, offset: 2720)
!1251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mm_rss_stat", file: !1252, line: 56, size: 128, elements: !1253)
!1252 = !DIFile(filename: "./include/linux/mm_types_task.h", directory: "/home/swb/ldr-linux")
!1253 = !{!1254}
!1254 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1251, file: !1252, line: 57, baseType: !1255, size: 128)
!1255 = !DICompositeType(tag: DW_TAG_array_type, baseType: !504, size: 128, elements: !1101)
!1256 = !DIDerivedType(tag: DW_TAG_member, name: "binfmt", scope: !1167, file: !948, line: 431, baseType: !1257, size: 32, offset: 2848)
!1257 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1258, size: 32)
!1258 = !DICompositeType(tag: DW_TAG_structure_type, name: "linux_binfmt", file: !948, line: 431, flags: DIFlagFwdDecl)
!1259 = !DIDerivedType(tag: DW_TAG_member, name: "cpu_vm_mask_var", scope: !1167, file: !948, line: 433, baseType: !1260, size: 32, offset: 2880)
!1260 = !DIDerivedType(tag: DW_TAG_typedef, name: "cpumask_var_t", file: !1126, line: 694, baseType: !1261)
!1261 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1127, size: 32, elements: !1131)
!1262 = !DIDerivedType(tag: DW_TAG_member, name: "context", scope: !1167, file: !948, line: 436, baseType: !1263, size: 192, offset: 2944)
!1263 = !DIDerivedType(tag: DW_TAG_typedef, name: "mm_context_t", file: !1264, line: 18, baseType: !1265)
!1264 = !DIFile(filename: "./arch/arm/include/asm/mmu.h", directory: "/home/swb/ldr-linux")
!1265 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1264, line: 7, size: 192, elements: !1266)
!1266 = !{!1267, !1273, !1274, !1275}
!1267 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1265, file: !1264, line: 9, baseType: !1268, size: 64)
!1268 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic64_t", file: !1269, line: 271, baseType: !1270)
!1269 = !DIFile(filename: "./arch/arm/include/asm/atomic.h", directory: "/home/swb/ldr-linux")
!1270 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1269, line: 269, size: 64, elements: !1271)
!1271 = !{!1272}
!1272 = !DIDerivedType(tag: DW_TAG_member, name: "counter", scope: !1270, file: !1269, line: 270, baseType: !145, size: 64)
!1273 = !DIDerivedType(tag: DW_TAG_member, name: "vmalloc_seq", scope: !1265, file: !1264, line: 13, baseType: !7, size: 32, offset: 64)
!1274 = !DIDerivedType(tag: DW_TAG_member, name: "sigpage", scope: !1265, file: !1264, line: 14, baseType: !402, size: 32, offset: 96)
!1275 = !DIDerivedType(tag: DW_TAG_member, name: "vdso", scope: !1265, file: !1264, line: 16, baseType: !402, size: 32, offset: 128)
!1276 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1167, file: !948, line: 438, baseType: !402, size: 32, offset: 3136)
!1277 = !DIDerivedType(tag: DW_TAG_member, name: "core_state", scope: !1167, file: !948, line: 440, baseType: !1278, size: 32, offset: 3168)
!1278 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1279, size: 32)
!1279 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "core_state", file: !948, line: 347, size: 224, elements: !1280)
!1280 = !{!1281, !1282, !1288}
!1281 = !DIDerivedType(tag: DW_TAG_member, name: "nr_threads", scope: !1279, file: !948, line: 348, baseType: !390, size: 32)
!1282 = !DIDerivedType(tag: DW_TAG_member, name: "dumper", scope: !1279, file: !948, line: 349, baseType: !1283, size: 64, offset: 32)
!1283 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "core_thread", file: !948, line: 342, size: 64, elements: !1284)
!1284 = !{!1285, !1286}
!1285 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !1283, file: !948, line: 343, baseType: !977, size: 32)
!1286 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1283, file: !948, line: 344, baseType: !1287, size: 32, offset: 32)
!1287 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1283, size: 32)
!1288 = !DIDerivedType(tag: DW_TAG_member, name: "startup", scope: !1279, file: !948, line: 350, baseType: !1289, size: 128, offset: 96)
!1289 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "completion", file: !1290, line: 29, size: 128, elements: !1291)
!1290 = !DIFile(filename: "./include/linux/completion.h", directory: "/home/swb/ldr-linux")
!1291 = !{!1292, !1293}
!1292 = !DIDerivedType(tag: DW_TAG_member, name: "done", scope: !1289, file: !1290, line: 30, baseType: !7, size: 32)
!1293 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !1289, file: !1290, line: 31, baseType: !1294, size: 96, offset: 32)
!1294 = !DIDerivedType(tag: DW_TAG_typedef, name: "wait_queue_head_t", file: !1295, line: 38, baseType: !1296)
!1295 = !DIFile(filename: "./include/linux/wait.h", directory: "/home/swb/ldr-linux")
!1296 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "wait_queue_head", file: !1295, line: 34, size: 96, elements: !1297)
!1297 = !{!1298, !1299}
!1298 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !1296, file: !1295, line: 35, baseType: !242, size: 32)
!1299 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1296, file: !1295, line: 36, baseType: !212, size: 64, offset: 32)
!1300 = !DIDerivedType(tag: DW_TAG_member, name: "membarrier_state", scope: !1167, file: !948, line: 442, baseType: !390, size: 32, offset: 3200)
!1301 = !DIDerivedType(tag: DW_TAG_member, name: "ioctx_lock", scope: !1167, file: !948, line: 445, baseType: !242, size: 32, offset: 3232)
!1302 = !DIDerivedType(tag: DW_TAG_member, name: "ioctx_table", scope: !1167, file: !948, line: 446, baseType: !1303, size: 32, offset: 3264)
!1303 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1304, size: 32)
!1304 = !DICompositeType(tag: DW_TAG_structure_type, name: "kioctx_table", file: !948, line: 353, flags: DIFlagFwdDecl)
!1305 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !1167, file: !948, line: 459, baseType: !977, size: 32, offset: 3296)
!1306 = !DIDerivedType(tag: DW_TAG_member, name: "user_ns", scope: !1167, file: !948, line: 461, baseType: !1307, size: 32, offset: 3328)
!1307 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1308, size: 32)
!1308 = !DICompositeType(tag: DW_TAG_structure_type, name: "user_namespace", file: !602, line: 18, flags: DIFlagFwdDecl)
!1309 = !DIDerivedType(tag: DW_TAG_member, name: "exe_file", scope: !1167, file: !948, line: 464, baseType: !708, size: 32, offset: 3360)
!1310 = !DIDerivedType(tag: DW_TAG_member, name: "tlb_flush_pending", scope: !1167, file: !948, line: 493, baseType: !390, size: 32, offset: 3392)
!1311 = !DIDerivedType(tag: DW_TAG_member, name: "uprobes_state", scope: !1167, file: !948, line: 498, baseType: !1312, offset: 3424)
!1312 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "uprobes_state", file: !1313, line: 153, elements: !818)
!1313 = !DIFile(filename: "./include/linux/uprobes.h", directory: "/home/swb/ldr-linux")
!1314 = !DIDerivedType(tag: DW_TAG_member, name: "async_put_work", scope: !1167, file: !948, line: 502, baseType: !1315, size: 128, offset: 3424)
!1315 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "work_struct", file: !128, line: 101, size: 128, elements: !1316)
!1316 = !{!1317, !1318, !1319}
!1317 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1315, file: !128, line: 102, baseType: !504, size: 32)
!1318 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !1315, file: !128, line: 103, baseType: !212, size: 64, offset: 32)
!1319 = !DIDerivedType(tag: DW_TAG_member, name: "func", scope: !1315, file: !128, line: 104, baseType: !1320, size: 32, offset: 96)
!1320 = !DIDerivedType(tag: DW_TAG_typedef, name: "work_func_t", file: !128, line: 20, baseType: !1321)
!1321 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1322, size: 32)
!1322 = !DISubroutineType(types: !1323)
!1323 = !{null, !1324}
!1324 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1315, size: 32)
!1325 = !DIDerivedType(tag: DW_TAG_member, name: "active_mm", scope: !978, file: !979, line: 647, baseType: !1166, size: 32, offset: 5120)
!1326 = !DIDerivedType(tag: DW_TAG_member, name: "vmacache", scope: !978, file: !979, line: 650, baseType: !1327, size: 192, offset: 5184)
!1327 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vmacache", file: !1252, line: 34, size: 192, elements: !1328)
!1328 = !{!1329, !1330}
!1329 = !DIDerivedType(tag: DW_TAG_member, name: "seqnum", scope: !1327, file: !1252, line: 35, baseType: !497, size: 64)
!1330 = !DIDerivedType(tag: DW_TAG_member, name: "vmas", scope: !1327, file: !1252, line: 36, baseType: !1331, size: 128, offset: 64)
!1331 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1170, size: 128, elements: !1101)
!1332 = !DIDerivedType(tag: DW_TAG_member, name: "rss_stat", scope: !978, file: !979, line: 653, baseType: !1333, size: 160, offset: 5376)
!1333 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "task_rss_stat", file: !1252, line: 50, size: 160, elements: !1334)
!1334 = !{!1335, !1336}
!1335 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !1333, file: !1252, line: 51, baseType: !206, size: 32)
!1336 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1333, file: !1252, line: 52, baseType: !1337, size: 128, offset: 32)
!1337 = !DICompositeType(tag: DW_TAG_array_type, baseType: !206, size: 128, elements: !1101)
!1338 = !DIDerivedType(tag: DW_TAG_member, name: "exit_state", scope: !978, file: !979, line: 655, baseType: !206, size: 32, offset: 5536)
!1339 = !DIDerivedType(tag: DW_TAG_member, name: "exit_code", scope: !978, file: !979, line: 656, baseType: !206, size: 32, offset: 5568)
!1340 = !DIDerivedType(tag: DW_TAG_member, name: "exit_signal", scope: !978, file: !979, line: 657, baseType: !206, size: 32, offset: 5600)
!1341 = !DIDerivedType(tag: DW_TAG_member, name: "pdeath_signal", scope: !978, file: !979, line: 659, baseType: !206, size: 32, offset: 5632)
!1342 = !DIDerivedType(tag: DW_TAG_member, name: "jobctl", scope: !978, file: !979, line: 661, baseType: !402, size: 32, offset: 5664)
!1343 = !DIDerivedType(tag: DW_TAG_member, name: "personality", scope: !978, file: !979, line: 664, baseType: !7, size: 32, offset: 5696)
!1344 = !DIDerivedType(tag: DW_TAG_member, name: "sched_reset_on_fork", scope: !978, file: !979, line: 667, baseType: !7, size: 1, offset: 5728, flags: DIFlagBitField, extraData: i64 5728)
!1345 = !DIDerivedType(tag: DW_TAG_member, name: "sched_contributes_to_load", scope: !978, file: !979, line: 668, baseType: !7, size: 1, offset: 5729, flags: DIFlagBitField, extraData: i64 5728)
!1346 = !DIDerivedType(tag: DW_TAG_member, name: "sched_migrated", scope: !978, file: !979, line: 669, baseType: !7, size: 1, offset: 5730, flags: DIFlagBitField, extraData: i64 5728)
!1347 = !DIDerivedType(tag: DW_TAG_member, name: "sched_remote_wakeup", scope: !978, file: !979, line: 670, baseType: !7, size: 1, offset: 5731, flags: DIFlagBitField, extraData: i64 5728)
!1348 = !DIDerivedType(tag: DW_TAG_member, name: "in_execve", scope: !978, file: !979, line: 677, baseType: !7, size: 1, offset: 5760, flags: DIFlagBitField, extraData: i64 5760)
!1349 = !DIDerivedType(tag: DW_TAG_member, name: "in_iowait", scope: !978, file: !979, line: 678, baseType: !7, size: 1, offset: 5761, flags: DIFlagBitField, extraData: i64 5760)
!1350 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_may_oom", scope: !978, file: !979, line: 683, baseType: !7, size: 1, offset: 5762, flags: DIFlagBitField, extraData: i64 5760)
!1351 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_kmem_skip_account", scope: !978, file: !979, line: 685, baseType: !7, size: 1, offset: 5763, flags: DIFlagBitField, extraData: i64 5760)
!1352 = !DIDerivedType(tag: DW_TAG_member, name: "no_cgroup_migration", scope: !978, file: !979, line: 693, baseType: !7, size: 1, offset: 5764, flags: DIFlagBitField, extraData: i64 5760)
!1353 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_flags", scope: !978, file: !979, line: 696, baseType: !402, size: 32, offset: 5792)
!1354 = !DIDerivedType(tag: DW_TAG_member, name: "restart_block", scope: !978, file: !979, line: 698, baseType: !1355, size: 320, offset: 5824)
!1355 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "restart_block", file: !31, line: 26, size: 320, elements: !1356)
!1356 = !{!1357, !1362}
!1357 = !DIDerivedType(tag: DW_TAG_member, name: "fn", scope: !1355, file: !31, line: 27, baseType: !1358, size: 32)
!1358 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1359, size: 32)
!1359 = !DISubroutineType(types: !1360)
!1360 = !{!703, !1361}
!1361 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1355, size: 32)
!1362 = !DIDerivedType(tag: DW_TAG_member, scope: !1355, file: !31, line: 28, baseType: !1363, size: 256, offset: 64)
!1363 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1355, file: !31, line: 28, size: 256, elements: !1364)
!1364 = !{!1365, !1375, !1385}
!1365 = !DIDerivedType(tag: DW_TAG_member, name: "futex", scope: !1363, file: !31, line: 37, baseType: !1366, size: 256)
!1366 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1363, file: !31, line: 30, size: 256, elements: !1367)
!1367 = !{!1368, !1370, !1371, !1372, !1373, !1374}
!1368 = !DIDerivedType(tag: DW_TAG_member, name: "uaddr", scope: !1366, file: !31, line: 31, baseType: !1369, size: 32)
!1369 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !261, size: 32)
!1370 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !1366, file: !31, line: 32, baseType: !261, size: 32, offset: 32)
!1371 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1366, file: !31, line: 33, baseType: !261, size: 32, offset: 64)
!1372 = !DIDerivedType(tag: DW_TAG_member, name: "bitset", scope: !1366, file: !31, line: 34, baseType: !261, size: 32, offset: 96)
!1373 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !1366, file: !31, line: 35, baseType: !497, size: 64, offset: 128)
!1374 = !DIDerivedType(tag: DW_TAG_member, name: "uaddr2", scope: !1366, file: !31, line: 36, baseType: !1369, size: 32, offset: 192)
!1375 = !DIDerivedType(tag: DW_TAG_member, name: "nanosleep", scope: !1363, file: !31, line: 49, baseType: !1376, size: 192)
!1376 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1363, file: !31, line: 39, size: 192, elements: !1377)
!1377 = !{!1378, !1379, !1380, !1384}
!1378 = !DIDerivedType(tag: DW_TAG_member, name: "clockid", scope: !1376, file: !31, line: 40, baseType: !1105, size: 32)
!1379 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !1376, file: !31, line: 41, baseType: !30, size: 32, offset: 32)
!1380 = !DIDerivedType(tag: DW_TAG_member, scope: !1376, file: !31, line: 42, baseType: !1381, size: 32, offset: 64)
!1381 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1376, file: !31, line: 42, size: 32, elements: !1382)
!1382 = !{!1383}
!1383 = !DIDerivedType(tag: DW_TAG_member, name: "rmtp", scope: !1381, file: !31, line: 43, baseType: !770, size: 32)
!1384 = !DIDerivedType(tag: DW_TAG_member, name: "expires", scope: !1376, file: !31, line: 48, baseType: !497, size: 64, offset: 128)
!1385 = !DIDerivedType(tag: DW_TAG_member, name: "poll", scope: !1363, file: !31, line: 57, baseType: !1386, size: 160)
!1386 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1363, file: !31, line: 51, size: 160, elements: !1387)
!1387 = !{!1388, !1391, !1392, !1393, !1394}
!1388 = !DIDerivedType(tag: DW_TAG_member, name: "ufds", scope: !1386, file: !31, line: 52, baseType: !1389, size: 32)
!1389 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1390, size: 32)
!1390 = !DICompositeType(tag: DW_TAG_structure_type, name: "pollfd", file: !31, line: 13, flags: DIFlagFwdDecl)
!1391 = !DIDerivedType(tag: DW_TAG_member, name: "nfds", scope: !1386, file: !31, line: 53, baseType: !206, size: 32, offset: 32)
!1392 = !DIDerivedType(tag: DW_TAG_member, name: "has_timeout", scope: !1386, file: !31, line: 54, baseType: !206, size: 32, offset: 64)
!1393 = !DIDerivedType(tag: DW_TAG_member, name: "tv_sec", scope: !1386, file: !31, line: 55, baseType: !402, size: 32, offset: 96)
!1394 = !DIDerivedType(tag: DW_TAG_member, name: "tv_nsec", scope: !1386, file: !31, line: 56, baseType: !402, size: 32, offset: 128)
!1395 = !DIDerivedType(tag: DW_TAG_member, name: "pid", scope: !978, file: !979, line: 700, baseType: !1396, size: 32, offset: 6144)
!1396 = !DIDerivedType(tag: DW_TAG_typedef, name: "pid_t", file: !213, line: 22, baseType: !1397)
!1397 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_pid_t", file: !329, line: 28, baseType: !206)
!1398 = !DIDerivedType(tag: DW_TAG_member, name: "tgid", scope: !978, file: !979, line: 701, baseType: !1396, size: 32, offset: 6176)
!1399 = !DIDerivedType(tag: DW_TAG_member, name: "real_parent", scope: !978, file: !979, line: 714, baseType: !977, size: 32, offset: 6208)
!1400 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !978, file: !979, line: 717, baseType: !977, size: 32, offset: 6240)
!1401 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !978, file: !979, line: 722, baseType: !212, size: 64, offset: 6272)
!1402 = !DIDerivedType(tag: DW_TAG_member, name: "sibling", scope: !978, file: !979, line: 723, baseType: !212, size: 64, offset: 6336)
!1403 = !DIDerivedType(tag: DW_TAG_member, name: "group_leader", scope: !978, file: !979, line: 724, baseType: !977, size: 32, offset: 6400)
!1404 = !DIDerivedType(tag: DW_TAG_member, name: "ptraced", scope: !978, file: !979, line: 732, baseType: !212, size: 64, offset: 6432)
!1405 = !DIDerivedType(tag: DW_TAG_member, name: "ptrace_entry", scope: !978, file: !979, line: 733, baseType: !212, size: 64, offset: 6496)
!1406 = !DIDerivedType(tag: DW_TAG_member, name: "pids", scope: !978, file: !979, line: 736, baseType: !1407, size: 288, offset: 6560)
!1407 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1408, size: 288, elements: !297)
!1408 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "pid_link", file: !58, line: 72, size: 96, elements: !1409)
!1409 = !{!1410, !1411}
!1410 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !1408, file: !58, line: 74, baseType: !810, size: 64)
!1411 = !DIDerivedType(tag: DW_TAG_member, name: "pid", scope: !1408, file: !58, line: 75, baseType: !1412, size: 32, offset: 64)
!1412 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1413, size: 32)
!1413 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "pid", file: !58, line: 60, size: 352, elements: !1414)
!1414 = !{!1415, !1416, !1417, !1419, !1420}
!1415 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1413, file: !58, line: 62, baseType: !390, size: 32)
!1416 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !1413, file: !58, line: 63, baseType: !7, size: 32, offset: 32)
!1417 = !DIDerivedType(tag: DW_TAG_member, name: "tasks", scope: !1413, file: !58, line: 65, baseType: !1418, size: 96, offset: 64)
!1418 = !DICompositeType(tag: DW_TAG_array_type, baseType: !806, size: 96, elements: !297)
!1419 = !DIDerivedType(tag: DW_TAG_member, name: "rcu", scope: !1413, file: !58, line: 66, baseType: !452, size: 64, align: 32, offset: 160)
!1420 = !DIDerivedType(tag: DW_TAG_member, name: "numbers", scope: !1413, file: !58, line: 67, baseType: !1421, size: 128, offset: 224)
!1421 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1422, size: 128, elements: !1131)
!1422 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "upid", file: !58, line: 53, size: 128, elements: !1423)
!1423 = !{!1424, !1425, !1428}
!1424 = !DIDerivedType(tag: DW_TAG_member, name: "nr", scope: !1422, file: !58, line: 55, baseType: !206, size: 32)
!1425 = !DIDerivedType(tag: DW_TAG_member, name: "ns", scope: !1422, file: !58, line: 56, baseType: !1426, size: 32, offset: 32)
!1426 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1427, size: 32)
!1427 = !DICompositeType(tag: DW_TAG_structure_type, name: "pid_namespace", file: !58, line: 56, flags: DIFlagFwdDecl)
!1428 = !DIDerivedType(tag: DW_TAG_member, name: "pid_chain", scope: !1422, file: !58, line: 57, baseType: !810, size: 64, offset: 64)
!1429 = !DIDerivedType(tag: DW_TAG_member, name: "thread_group", scope: !978, file: !979, line: 737, baseType: !212, size: 64, offset: 6848)
!1430 = !DIDerivedType(tag: DW_TAG_member, name: "thread_node", scope: !978, file: !979, line: 738, baseType: !212, size: 64, offset: 6912)
!1431 = !DIDerivedType(tag: DW_TAG_member, name: "vfork_done", scope: !978, file: !979, line: 740, baseType: !1432, size: 32, offset: 6976)
!1432 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1289, size: 32)
!1433 = !DIDerivedType(tag: DW_TAG_member, name: "set_child_tid", scope: !978, file: !979, line: 743, baseType: !478, size: 32, offset: 7008)
!1434 = !DIDerivedType(tag: DW_TAG_member, name: "clear_child_tid", scope: !978, file: !979, line: 746, baseType: !478, size: 32, offset: 7040)
!1435 = !DIDerivedType(tag: DW_TAG_member, name: "utime", scope: !978, file: !979, line: 748, baseType: !497, size: 64, offset: 7104)
!1436 = !DIDerivedType(tag: DW_TAG_member, name: "stime", scope: !978, file: !979, line: 749, baseType: !497, size: 64, offset: 7168)
!1437 = !DIDerivedType(tag: DW_TAG_member, name: "gtime", scope: !978, file: !979, line: 754, baseType: !497, size: 64, offset: 7232)
!1438 = !DIDerivedType(tag: DW_TAG_member, name: "prev_cputime", scope: !978, file: !979, line: 755, baseType: !1439, size: 192, offset: 7296)
!1439 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "prev_cputime", file: !979, line: 237, size: 192, elements: !1440)
!1440 = !{!1441, !1442, !1443}
!1441 = !DIDerivedType(tag: DW_TAG_member, name: "utime", scope: !1439, file: !979, line: 239, baseType: !497, size: 64)
!1442 = !DIDerivedType(tag: DW_TAG_member, name: "stime", scope: !1439, file: !979, line: 240, baseType: !497, size: 64, offset: 64)
!1443 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !1439, file: !979, line: 241, baseType: !974, size: 32, offset: 128)
!1444 = !DIDerivedType(tag: DW_TAG_member, name: "nvcsw", scope: !978, file: !979, line: 764, baseType: !402, size: 32, offset: 7488)
!1445 = !DIDerivedType(tag: DW_TAG_member, name: "nivcsw", scope: !978, file: !979, line: 765, baseType: !402, size: 32, offset: 7520)
!1446 = !DIDerivedType(tag: DW_TAG_member, name: "start_time", scope: !978, file: !979, line: 768, baseType: !497, size: 64, offset: 7552)
!1447 = !DIDerivedType(tag: DW_TAG_member, name: "real_start_time", scope: !978, file: !979, line: 771, baseType: !497, size: 64, offset: 7616)
!1448 = !DIDerivedType(tag: DW_TAG_member, name: "min_flt", scope: !978, file: !979, line: 774, baseType: !402, size: 32, offset: 7680)
!1449 = !DIDerivedType(tag: DW_TAG_member, name: "maj_flt", scope: !978, file: !979, line: 775, baseType: !402, size: 32, offset: 7712)
!1450 = !DIDerivedType(tag: DW_TAG_member, name: "cputime_expires", scope: !978, file: !979, line: 778, baseType: !1451, size: 192, offset: 7744)
!1451 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "task_cputime", file: !979, line: 255, size: 192, elements: !1452)
!1452 = !{!1453, !1454, !1455}
!1453 = !DIDerivedType(tag: DW_TAG_member, name: "utime", scope: !1451, file: !979, line: 256, baseType: !497, size: 64)
!1454 = !DIDerivedType(tag: DW_TAG_member, name: "stime", scope: !1451, file: !979, line: 257, baseType: !497, size: 64, offset: 64)
!1455 = !DIDerivedType(tag: DW_TAG_member, name: "sum_exec_runtime", scope: !1451, file: !979, line: 258, baseType: !498, size: 64, offset: 128)
!1456 = !DIDerivedType(tag: DW_TAG_member, name: "cpu_timers", scope: !978, file: !979, line: 779, baseType: !1457, size: 192, offset: 7936)
!1457 = !DICompositeType(tag: DW_TAG_array_type, baseType: !212, size: 192, elements: !297)
!1458 = !DIDerivedType(tag: DW_TAG_member, name: "ptracer_cred", scope: !978, file: !979, line: 785, baseType: !1459, size: 32, offset: 8128)
!1459 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1460, size: 32)
!1460 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1461)
!1461 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cred", file: !1462, line: 111, size: 960, elements: !1463)
!1462 = !DIFile(filename: "./include/linux/cred.h", directory: "/home/swb/ldr-linux")
!1463 = !{!1464, !1465, !1466, !1467, !1468, !1469, !1470, !1471, !1472, !1473, !1474, !1481, !1482, !1483, !1484, !1485, !1486, !1579, !1580, !1581, !1582, !1600, !1601, !1611}
!1464 = !DIDerivedType(tag: DW_TAG_member, name: "usage", scope: !1461, file: !1462, line: 112, baseType: !390, size: 32)
!1465 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !1461, file: !1462, line: 120, baseType: !601, size: 32, offset: 32)
!1466 = !DIDerivedType(tag: DW_TAG_member, name: "gid", scope: !1461, file: !1462, line: 121, baseType: !609, size: 32, offset: 64)
!1467 = !DIDerivedType(tag: DW_TAG_member, name: "suid", scope: !1461, file: !1462, line: 122, baseType: !601, size: 32, offset: 96)
!1468 = !DIDerivedType(tag: DW_TAG_member, name: "sgid", scope: !1461, file: !1462, line: 123, baseType: !609, size: 32, offset: 128)
!1469 = !DIDerivedType(tag: DW_TAG_member, name: "euid", scope: !1461, file: !1462, line: 124, baseType: !601, size: 32, offset: 160)
!1470 = !DIDerivedType(tag: DW_TAG_member, name: "egid", scope: !1461, file: !1462, line: 125, baseType: !609, size: 32, offset: 192)
!1471 = !DIDerivedType(tag: DW_TAG_member, name: "fsuid", scope: !1461, file: !1462, line: 126, baseType: !601, size: 32, offset: 224)
!1472 = !DIDerivedType(tag: DW_TAG_member, name: "fsgid", scope: !1461, file: !1462, line: 127, baseType: !609, size: 32, offset: 256)
!1473 = !DIDerivedType(tag: DW_TAG_member, name: "securebits", scope: !1461, file: !1462, line: 128, baseType: !7, size: 32, offset: 288)
!1474 = !DIDerivedType(tag: DW_TAG_member, name: "cap_inheritable", scope: !1461, file: !1462, line: 129, baseType: !1475, size: 64, offset: 320)
!1475 = !DIDerivedType(tag: DW_TAG_typedef, name: "kernel_cap_t", file: !1476, line: 26, baseType: !1477)
!1476 = !DIFile(filename: "./include/linux/capability.h", directory: "/home/swb/ldr-linux")
!1477 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_cap_struct", file: !1476, line: 24, size: 64, elements: !1478)
!1478 = !{!1479}
!1479 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !1477, file: !1476, line: 25, baseType: !1480, size: 64)
!1480 = !DICompositeType(tag: DW_TAG_array_type, baseType: !678, size: 64, elements: !762)
!1481 = !DIDerivedType(tag: DW_TAG_member, name: "cap_permitted", scope: !1461, file: !1462, line: 130, baseType: !1475, size: 64, offset: 384)
!1482 = !DIDerivedType(tag: DW_TAG_member, name: "cap_effective", scope: !1461, file: !1462, line: 131, baseType: !1475, size: 64, offset: 448)
!1483 = !DIDerivedType(tag: DW_TAG_member, name: "cap_bset", scope: !1461, file: !1462, line: 132, baseType: !1475, size: 64, offset: 512)
!1484 = !DIDerivedType(tag: DW_TAG_member, name: "cap_ambient", scope: !1461, file: !1462, line: 133, baseType: !1475, size: 64, offset: 576)
!1485 = !DIDerivedType(tag: DW_TAG_member, name: "jit_keyring", scope: !1461, file: !1462, line: 135, baseType: !440, size: 8, offset: 640)
!1486 = !DIDerivedType(tag: DW_TAG_member, name: "session_keyring", scope: !1461, file: !1462, line: 137, baseType: !1487, size: 32, offset: 672)
!1487 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1488, size: 32)
!1488 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "key", file: !1489, line: 154, size: 928, elements: !1490)
!1489 = !DIFile(filename: "./include/linux/key.h", directory: "/home/swb/ldr-linux")
!1490 = !{!1491, !1497, !1501, !1506, !1507, !1510, !1511, !1517, !1518, !1519, !1520, !1522, !1523, !1524, !1526, !1527, !1543, !1564}
!1491 = !DIDerivedType(tag: DW_TAG_member, name: "usage", scope: !1488, file: !1489, line: 155, baseType: !1492, size: 32)
!1492 = !DIDerivedType(tag: DW_TAG_typedef, name: "refcount_t", file: !1493, line: 20, baseType: !1494)
!1493 = !DIFile(filename: "./include/linux/refcount.h", directory: "/home/swb/ldr-linux")
!1494 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "refcount_struct", file: !1493, line: 18, size: 32, elements: !1495)
!1495 = !{!1496}
!1496 = !DIDerivedType(tag: DW_TAG_member, name: "refs", scope: !1494, file: !1493, line: 19, baseType: !390, size: 32)
!1497 = !DIDerivedType(tag: DW_TAG_member, name: "serial", scope: !1488, file: !1489, line: 156, baseType: !1498, size: 32, offset: 32)
!1498 = !DIDerivedType(tag: DW_TAG_typedef, name: "key_serial_t", file: !1489, line: 32, baseType: !1499)
!1499 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !213, line: 103, baseType: !1500)
!1500 = !DIDerivedType(tag: DW_TAG_typedef, name: "__s32", file: !679, line: 26, baseType: !206)
!1501 = !DIDerivedType(tag: DW_TAG_member, scope: !1488, file: !1489, line: 157, baseType: !1502, size: 96, offset: 64)
!1502 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1488, file: !1489, line: 157, size: 96, elements: !1503)
!1503 = !{!1504, !1505}
!1504 = !DIDerivedType(tag: DW_TAG_member, name: "graveyard_link", scope: !1502, file: !1489, line: 158, baseType: !212, size: 64)
!1505 = !DIDerivedType(tag: DW_TAG_member, name: "serial_node", scope: !1502, file: !1489, line: 159, baseType: !398, size: 96, align: 32)
!1506 = !DIDerivedType(tag: DW_TAG_member, name: "sem", scope: !1488, file: !1489, line: 161, baseType: !968, size: 192, offset: 160)
!1507 = !DIDerivedType(tag: DW_TAG_member, name: "user", scope: !1488, file: !1489, line: 162, baseType: !1508, size: 32, offset: 352)
!1508 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1509, size: 32)
!1509 = !DICompositeType(tag: DW_TAG_structure_type, name: "key_user", file: !1489, line: 162, flags: DIFlagFwdDecl)
!1510 = !DIDerivedType(tag: DW_TAG_member, name: "security", scope: !1488, file: !1489, line: 163, baseType: !363, size: 32, offset: 384)
!1511 = !DIDerivedType(tag: DW_TAG_member, scope: !1488, file: !1489, line: 164, baseType: !1512, size: 32, offset: 416)
!1512 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1488, file: !1489, line: 164, size: 32, elements: !1513)
!1513 = !{!1514, !1516}
!1514 = !DIDerivedType(tag: DW_TAG_member, name: "expiry", scope: !1512, file: !1489, line: 165, baseType: !1515, size: 32)
!1515 = !DIDerivedType(tag: DW_TAG_typedef, name: "time_t", file: !213, line: 70, baseType: !701)
!1516 = !DIDerivedType(tag: DW_TAG_member, name: "revoked_at", scope: !1512, file: !1489, line: 166, baseType: !1515, size: 32)
!1517 = !DIDerivedType(tag: DW_TAG_member, name: "last_used_at", scope: !1488, file: !1489, line: 168, baseType: !1515, size: 32, offset: 448)
!1518 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !1488, file: !1489, line: 169, baseType: !601, size: 32, offset: 480)
!1519 = !DIDerivedType(tag: DW_TAG_member, name: "gid", scope: !1488, file: !1489, line: 170, baseType: !609, size: 32, offset: 512)
!1520 = !DIDerivedType(tag: DW_TAG_member, name: "perm", scope: !1488, file: !1489, line: 171, baseType: !1521, size: 32, offset: 544)
!1521 = !DIDerivedType(tag: DW_TAG_typedef, name: "key_perm_t", file: !1489, line: 35, baseType: !723)
!1522 = !DIDerivedType(tag: DW_TAG_member, name: "quotalen", scope: !1488, file: !1489, line: 172, baseType: !268, size: 16, offset: 576)
!1523 = !DIDerivedType(tag: DW_TAG_member, name: "datalen", scope: !1488, file: !1489, line: 173, baseType: !268, size: 16, offset: 592)
!1524 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !1488, file: !1489, line: 177, baseType: !1525, size: 16, offset: 608)
!1525 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!1526 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1488, file: !1489, line: 184, baseType: !402, size: 32, offset: 640)
!1527 = !DIDerivedType(tag: DW_TAG_member, scope: !1488, file: !1489, line: 201, baseType: !1528, size: 96, offset: 672)
!1528 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1488, file: !1489, line: 201, size: 96, elements: !1529)
!1529 = !{!1530, !1538}
!1530 = !DIDerivedType(tag: DW_TAG_member, name: "index_key", scope: !1528, file: !1489, line: 202, baseType: !1531, size: 96)
!1531 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "keyring_index_key", file: !1489, line: 87, size: 96, elements: !1532)
!1532 = !{!1533, !1536, !1537}
!1533 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !1531, file: !1489, line: 88, baseType: !1534, size: 32)
!1534 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1535, size: 32)
!1535 = !DICompositeType(tag: DW_TAG_structure_type, name: "key_type", file: !1489, line: 82, flags: DIFlagFwdDecl)
!1536 = !DIDerivedType(tag: DW_TAG_member, name: "description", scope: !1531, file: !1489, line: 89, baseType: !231, size: 32, offset: 32)
!1537 = !DIDerivedType(tag: DW_TAG_member, name: "desc_len", scope: !1531, file: !1489, line: 90, baseType: !340, size: 32, offset: 64)
!1538 = !DIDerivedType(tag: DW_TAG_member, scope: !1528, file: !1489, line: 203, baseType: !1539, size: 64)
!1539 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1528, file: !1489, line: 203, size: 64, elements: !1540)
!1540 = !{!1541, !1542}
!1541 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !1539, file: !1489, line: 204, baseType: !1534, size: 32)
!1542 = !DIDerivedType(tag: DW_TAG_member, name: "description", scope: !1539, file: !1489, line: 205, baseType: !296, size: 32, offset: 32)
!1543 = !DIDerivedType(tag: DW_TAG_member, scope: !1488, file: !1489, line: 213, baseType: !1544, size: 128, offset: 768)
!1544 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1488, file: !1489, line: 213, size: 128, elements: !1545)
!1545 = !{!1546, !1552}
!1546 = !DIDerivedType(tag: DW_TAG_member, name: "payload", scope: !1544, file: !1489, line: 214, baseType: !1547, size: 128)
!1547 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "key_payload", file: !1489, line: 93, size: 128, elements: !1548)
!1548 = !{!1549, !1550}
!1549 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_data0", scope: !1547, file: !1489, line: 94, baseType: !363, size: 32)
!1550 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1547, file: !1489, line: 95, baseType: !1551, size: 128)
!1551 = !DICompositeType(tag: DW_TAG_array_type, baseType: !363, size: 128, elements: !1101)
!1552 = !DIDerivedType(tag: DW_TAG_member, scope: !1544, file: !1489, line: 215, baseType: !1553, size: 128)
!1553 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1544, file: !1489, line: 215, size: 128, elements: !1554)
!1554 = !{!1555, !1556}
!1555 = !DIDerivedType(tag: DW_TAG_member, name: "name_link", scope: !1553, file: !1489, line: 217, baseType: !212, size: 64)
!1556 = !DIDerivedType(tag: DW_TAG_member, name: "keys", scope: !1553, file: !1489, line: 218, baseType: !1557, size: 64, offset: 64)
!1557 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "assoc_array", file: !1558, line: 26, size: 64, elements: !1559)
!1558 = !DIFile(filename: "./include/linux/assoc_array.h", directory: "/home/swb/ldr-linux")
!1559 = !{!1560, !1563}
!1560 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !1557, file: !1558, line: 27, baseType: !1561, size: 32)
!1561 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1562, size: 32)
!1562 = !DICompositeType(tag: DW_TAG_structure_type, name: "assoc_array_ptr", file: !1558, line: 27, flags: DIFlagFwdDecl)
!1563 = !DIDerivedType(tag: DW_TAG_member, name: "nr_leaves_on_tree", scope: !1557, file: !1558, line: 28, baseType: !402, size: 32, offset: 32)
!1564 = !DIDerivedType(tag: DW_TAG_member, name: "restrict_link", scope: !1488, file: !1489, line: 233, baseType: !1565, size: 32, offset: 896)
!1565 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1566, size: 32)
!1566 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "key_restriction", file: !1489, line: 135, size: 96, elements: !1567)
!1567 = !{!1568, !1577, !1578}
!1568 = !DIDerivedType(tag: DW_TAG_member, name: "check", scope: !1566, file: !1489, line: 136, baseType: !1569, size: 32)
!1569 = !DIDerivedType(tag: DW_TAG_typedef, name: "key_restrict_link_func_t", file: !1489, line: 130, baseType: !1570)
!1570 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1571, size: 32)
!1571 = !DISubroutineType(types: !1572)
!1572 = !{!206, !1487, !1573, !1575, !1487}
!1573 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1574, size: 32)
!1574 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1535)
!1575 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1576, size: 32)
!1576 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1547)
!1577 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !1566, file: !1489, line: 137, baseType: !1487, size: 32, offset: 32)
!1578 = !DIDerivedType(tag: DW_TAG_member, name: "keytype", scope: !1566, file: !1489, line: 138, baseType: !1534, size: 32, offset: 64)
!1579 = !DIDerivedType(tag: DW_TAG_member, name: "process_keyring", scope: !1461, file: !1462, line: 138, baseType: !1487, size: 32, offset: 704)
!1580 = !DIDerivedType(tag: DW_TAG_member, name: "thread_keyring", scope: !1461, file: !1462, line: 139, baseType: !1487, size: 32, offset: 736)
!1581 = !DIDerivedType(tag: DW_TAG_member, name: "request_key_auth", scope: !1461, file: !1462, line: 140, baseType: !1487, size: 32, offset: 768)
!1582 = !DIDerivedType(tag: DW_TAG_member, name: "user", scope: !1461, file: !1462, line: 145, baseType: !1583, size: 32, offset: 800)
!1583 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1584, size: 32)
!1584 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "user_struct", file: !1585, line: 13, size: 448, elements: !1586)
!1585 = !DIFile(filename: "./include/linux/sched/user.h", directory: "/home/swb/ldr-linux")
!1586 = !{!1587, !1588, !1589, !1590, !1591, !1592, !1593, !1594, !1595, !1596, !1597, !1598, !1599}
!1587 = !DIDerivedType(tag: DW_TAG_member, name: "__count", scope: !1584, file: !1585, line: 14, baseType: !390, size: 32)
!1588 = !DIDerivedType(tag: DW_TAG_member, name: "processes", scope: !1584, file: !1585, line: 15, baseType: !390, size: 32, offset: 32)
!1589 = !DIDerivedType(tag: DW_TAG_member, name: "sigpending", scope: !1584, file: !1585, line: 16, baseType: !390, size: 32, offset: 64)
!1590 = !DIDerivedType(tag: DW_TAG_member, name: "epoll_watches", scope: !1584, file: !1585, line: 21, baseType: !504, size: 32, offset: 96)
!1591 = !DIDerivedType(tag: DW_TAG_member, name: "mq_bytes", scope: !1584, file: !1585, line: 25, baseType: !402, size: 32, offset: 128)
!1592 = !DIDerivedType(tag: DW_TAG_member, name: "locked_shm", scope: !1584, file: !1585, line: 27, baseType: !402, size: 32, offset: 160)
!1593 = !DIDerivedType(tag: DW_TAG_member, name: "unix_inflight", scope: !1584, file: !1585, line: 28, baseType: !402, size: 32, offset: 192)
!1594 = !DIDerivedType(tag: DW_TAG_member, name: "pipe_bufs", scope: !1584, file: !1585, line: 29, baseType: !504, size: 32, offset: 224)
!1595 = !DIDerivedType(tag: DW_TAG_member, name: "uid_keyring", scope: !1584, file: !1585, line: 32, baseType: !1487, size: 32, offset: 256)
!1596 = !DIDerivedType(tag: DW_TAG_member, name: "session_keyring", scope: !1584, file: !1585, line: 33, baseType: !1487, size: 32, offset: 288)
!1597 = !DIDerivedType(tag: DW_TAG_member, name: "uidhash_node", scope: !1584, file: !1585, line: 37, baseType: !810, size: 64, offset: 320)
!1598 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !1584, file: !1585, line: 38, baseType: !601, size: 32, offset: 384)
!1599 = !DIDerivedType(tag: DW_TAG_member, name: "locked_vm", scope: !1584, file: !1585, line: 42, baseType: !504, size: 32, offset: 416)
!1600 = !DIDerivedType(tag: DW_TAG_member, name: "user_ns", scope: !1461, file: !1462, line: 146, baseType: !1307, size: 32, offset: 832)
!1601 = !DIDerivedType(tag: DW_TAG_member, name: "group_info", scope: !1461, file: !1462, line: 147, baseType: !1602, size: 32, offset: 864)
!1602 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1603, size: 32)
!1603 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "group_info", file: !1462, line: 30, size: 64, elements: !1604)
!1604 = !{!1605, !1606, !1607}
!1605 = !DIDerivedType(tag: DW_TAG_member, name: "usage", scope: !1603, file: !1462, line: 31, baseType: !390, size: 32)
!1606 = !DIDerivedType(tag: DW_TAG_member, name: "ngroups", scope: !1603, file: !1462, line: 32, baseType: !206, size: 32, offset: 32)
!1607 = !DIDerivedType(tag: DW_TAG_member, name: "gid", scope: !1603, file: !1462, line: 33, baseType: !1608, offset: 64)
!1608 = !DICompositeType(tag: DW_TAG_array_type, baseType: !609, elements: !1609)
!1609 = !{!1610}
!1610 = !DISubrange(count: 0)
!1611 = !DIDerivedType(tag: DW_TAG_member, name: "rcu", scope: !1461, file: !1462, line: 148, baseType: !452, size: 64, align: 32, offset: 896)
!1612 = !DIDerivedType(tag: DW_TAG_member, name: "real_cred", scope: !978, file: !979, line: 788, baseType: !1459, size: 32, offset: 8160)
!1613 = !DIDerivedType(tag: DW_TAG_member, name: "cred", scope: !978, file: !979, line: 791, baseType: !1459, size: 32, offset: 8192)
!1614 = !DIDerivedType(tag: DW_TAG_member, name: "comm", scope: !978, file: !979, line: 800, baseType: !1615, size: 128, offset: 8224)
!1615 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 128, elements: !1616)
!1616 = !{!1617}
!1617 = !DISubrange(count: 16)
!1618 = !DIDerivedType(tag: DW_TAG_member, name: "nameidata", scope: !978, file: !979, line: 802, baseType: !1619, size: 32, offset: 8352)
!1619 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1620, size: 32)
!1620 = !DICompositeType(tag: DW_TAG_structure_type, name: "nameidata", file: !979, line: 41, flags: DIFlagFwdDecl)
!1621 = !DIDerivedType(tag: DW_TAG_member, name: "sysvsem", scope: !978, file: !979, line: 805, baseType: !1622, size: 32, offset: 8384)
!1622 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sysv_sem", file: !1623, line: 50, size: 32, elements: !1624)
!1623 = !DIFile(filename: "./include/linux/sem.h", directory: "/home/swb/ldr-linux")
!1624 = !{!1625}
!1625 = !DIDerivedType(tag: DW_TAG_member, name: "undo_list", scope: !1622, file: !1623, line: 51, baseType: !1626, size: 32)
!1626 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1627, size: 32)
!1627 = !DICompositeType(tag: DW_TAG_structure_type, name: "sem_undo_list", file: !1623, line: 51, flags: DIFlagFwdDecl)
!1628 = !DIDerivedType(tag: DW_TAG_member, name: "sysvshm", scope: !978, file: !979, line: 806, baseType: !1629, size: 64, offset: 8416)
!1629 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sysv_shm", file: !1630, line: 33, size: 64, elements: !1631)
!1630 = !DIFile(filename: "./include/linux/shm.h", directory: "/home/swb/ldr-linux")
!1631 = !{!1632}
!1632 = !DIDerivedType(tag: DW_TAG_member, name: "shm_clist", scope: !1629, file: !1630, line: 34, baseType: !212, size: 64)
!1633 = !DIDerivedType(tag: DW_TAG_member, name: "fs", scope: !978, file: !979, line: 812, baseType: !1634, size: 32, offset: 8480)
!1634 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1635, size: 32)
!1635 = !DICompositeType(tag: DW_TAG_structure_type, name: "fs_struct", file: !979, line: 37, flags: DIFlagFwdDecl)
!1636 = !DIDerivedType(tag: DW_TAG_member, name: "files", scope: !978, file: !979, line: 815, baseType: !1637, size: 32, offset: 8512)
!1637 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1638, size: 32)
!1638 = !DICompositeType(tag: DW_TAG_structure_type, name: "files_struct", file: !36, line: 1095, flags: DIFlagFwdDecl)
!1639 = !DIDerivedType(tag: DW_TAG_member, name: "nsproxy", scope: !978, file: !979, line: 818, baseType: !1640, size: 32, offset: 8544)
!1640 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1641, size: 32)
!1641 = !DICompositeType(tag: DW_TAG_structure_type, name: "nsproxy", file: !1642, line: 35, flags: DIFlagFwdDecl)
!1642 = !DIFile(filename: "./include/linux/sysctl.h", directory: "/home/swb/ldr-linux")
!1643 = !DIDerivedType(tag: DW_TAG_member, name: "signal", scope: !978, file: !979, line: 821, baseType: !1644, size: 32, offset: 8576)
!1644 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1645, size: 32)
!1645 = !DICompositeType(tag: DW_TAG_structure_type, name: "signal_struct", file: !1489, line: 79, flags: DIFlagFwdDecl)
!1646 = !DIDerivedType(tag: DW_TAG_member, name: "sighand", scope: !978, file: !979, line: 822, baseType: !1647, size: 32, offset: 8608)
!1647 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1648, size: 32)
!1648 = !DICompositeType(tag: DW_TAG_structure_type, name: "sighand_struct", file: !979, line: 52, flags: DIFlagFwdDecl)
!1649 = !DIDerivedType(tag: DW_TAG_member, name: "blocked", scope: !978, file: !979, line: 823, baseType: !1650, size: 64, offset: 8640)
!1650 = !DIDerivedType(tag: DW_TAG_typedef, name: "sigset_t", file: !1651, line: 18, baseType: !1652)
!1651 = !DIFile(filename: "./arch/arm/include/asm/signal.h", directory: "/home/swb/ldr-linux")
!1652 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1651, line: 16, size: 64, elements: !1653)
!1653 = !{!1654}
!1654 = !DIDerivedType(tag: DW_TAG_member, name: "sig", scope: !1652, file: !1651, line: 17, baseType: !1655, size: 64)
!1655 = !DICompositeType(tag: DW_TAG_array_type, baseType: !402, size: 64, elements: !762)
!1656 = !DIDerivedType(tag: DW_TAG_member, name: "real_blocked", scope: !978, file: !979, line: 824, baseType: !1650, size: 64, offset: 8704)
!1657 = !DIDerivedType(tag: DW_TAG_member, name: "saved_sigmask", scope: !978, file: !979, line: 826, baseType: !1650, size: 64, offset: 8768)
!1658 = !DIDerivedType(tag: DW_TAG_member, name: "pending", scope: !978, file: !979, line: 827, baseType: !1659, size: 128, offset: 8832)
!1659 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sigpending", file: !1660, line: 26, size: 128, elements: !1661)
!1660 = !DIFile(filename: "./include/linux/signal_types.h", directory: "/home/swb/ldr-linux")
!1661 = !{!1662, !1663}
!1662 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !1659, file: !1660, line: 27, baseType: !212, size: 64)
!1663 = !DIDerivedType(tag: DW_TAG_member, name: "signal", scope: !1659, file: !1660, line: 28, baseType: !1650, size: 64, offset: 64)
!1664 = !DIDerivedType(tag: DW_TAG_member, name: "sas_ss_sp", scope: !978, file: !979, line: 828, baseType: !402, size: 32, offset: 8960)
!1665 = !DIDerivedType(tag: DW_TAG_member, name: "sas_ss_size", scope: !978, file: !979, line: 829, baseType: !340, size: 32, offset: 8992)
!1666 = !DIDerivedType(tag: DW_TAG_member, name: "sas_ss_flags", scope: !978, file: !979, line: 830, baseType: !7, size: 32, offset: 9024)
!1667 = !DIDerivedType(tag: DW_TAG_member, name: "task_works", scope: !978, file: !979, line: 832, baseType: !455, size: 32, offset: 9056)
!1668 = !DIDerivedType(tag: DW_TAG_member, name: "audit_context", scope: !978, file: !979, line: 834, baseType: !1669, size: 32, offset: 9088)
!1669 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1670, size: 32)
!1670 = !DICompositeType(tag: DW_TAG_structure_type, name: "audit_context", file: !1671, line: 18, flags: DIFlagFwdDecl)
!1671 = !DIFile(filename: "./include/linux/selinux.h", directory: "/home/swb/ldr-linux")
!1672 = !DIDerivedType(tag: DW_TAG_member, name: "seccomp", scope: !978, file: !979, line: 839, baseType: !1673, size: 64, offset: 9120)
!1673 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seccomp", file: !1674, line: 28, size: 64, elements: !1675)
!1674 = !DIFile(filename: "./include/linux/seccomp.h", directory: "/home/swb/ldr-linux")
!1675 = !{!1676, !1677}
!1676 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !1673, file: !1674, line: 29, baseType: !206, size: 32)
!1677 = !DIDerivedType(tag: DW_TAG_member, name: "filter", scope: !1673, file: !1674, line: 30, baseType: !1678, size: 32, offset: 32)
!1678 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1679, size: 32)
!1679 = !DICompositeType(tag: DW_TAG_structure_type, name: "seccomp_filter", file: !1674, line: 16, flags: DIFlagFwdDecl)
!1680 = !DIDerivedType(tag: DW_TAG_member, name: "parent_exec_id", scope: !978, file: !979, line: 842, baseType: !261, size: 32, offset: 9184)
!1681 = !DIDerivedType(tag: DW_TAG_member, name: "self_exec_id", scope: !978, file: !979, line: 843, baseType: !261, size: 32, offset: 9216)
!1682 = !DIDerivedType(tag: DW_TAG_member, name: "alloc_lock", scope: !978, file: !979, line: 846, baseType: !242, size: 32, offset: 9248)
!1683 = !DIDerivedType(tag: DW_TAG_member, name: "pi_lock", scope: !978, file: !979, line: 849, baseType: !974, size: 32, offset: 9280)
!1684 = !DIDerivedType(tag: DW_TAG_member, name: "wake_q", scope: !978, file: !979, line: 851, baseType: !1685, size: 32, offset: 9312)
!1685 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "wake_q_node", file: !979, line: 555, size: 32, elements: !1686)
!1686 = !{!1687}
!1687 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1685, file: !979, line: 556, baseType: !1688, size: 32)
!1688 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1685, size: 32)
!1689 = !DIDerivedType(tag: DW_TAG_member, name: "pi_waiters", scope: !978, file: !979, line: 855, baseType: !963, size: 64, offset: 9344)
!1690 = !DIDerivedType(tag: DW_TAG_member, name: "pi_top_task", scope: !978, file: !979, line: 857, baseType: !977, size: 32, offset: 9408)
!1691 = !DIDerivedType(tag: DW_TAG_member, name: "pi_blocked_on", scope: !978, file: !979, line: 859, baseType: !1692, size: 32, offset: 9440)
!1692 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1693, size: 32)
!1693 = !DICompositeType(tag: DW_TAG_structure_type, name: "rt_mutex_waiter", file: !979, line: 859, flags: DIFlagFwdDecl)
!1694 = !DIDerivedType(tag: DW_TAG_member, name: "journal_info", scope: !978, file: !979, line: 907, baseType: !363, size: 32, offset: 9472)
!1695 = !DIDerivedType(tag: DW_TAG_member, name: "bio_list", scope: !978, file: !979, line: 910, baseType: !1696, size: 32, offset: 9504)
!1696 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1697, size: 32)
!1697 = !DICompositeType(tag: DW_TAG_structure_type, name: "bio_list", file: !979, line: 34, flags: DIFlagFwdDecl)
!1698 = !DIDerivedType(tag: DW_TAG_member, name: "plug", scope: !978, file: !979, line: 914, baseType: !1699, size: 32, offset: 9536)
!1699 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1700, size: 32)
!1700 = !DICompositeType(tag: DW_TAG_structure_type, name: "blk_plug", file: !979, line: 35, flags: DIFlagFwdDecl)
!1701 = !DIDerivedType(tag: DW_TAG_member, name: "reclaim_state", scope: !978, file: !979, line: 918, baseType: !1702, size: 32, offset: 9568)
!1702 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1703, size: 32)
!1703 = !DICompositeType(tag: DW_TAG_structure_type, name: "reclaim_state", file: !979, line: 47, flags: DIFlagFwdDecl)
!1704 = !DIDerivedType(tag: DW_TAG_member, name: "backing_dev_info", scope: !978, file: !979, line: 920, baseType: !1705, size: 32, offset: 9600)
!1705 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1706, size: 32)
!1706 = !DICompositeType(tag: DW_TAG_structure_type, name: "backing_dev_info", file: !36, line: 42, flags: DIFlagFwdDecl)
!1707 = !DIDerivedType(tag: DW_TAG_member, name: "io_context", scope: !978, file: !979, line: 922, baseType: !1708, size: 32, offset: 9632)
!1708 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1709, size: 32)
!1709 = !DICompositeType(tag: DW_TAG_structure_type, name: "io_context", file: !979, line: 39, flags: DIFlagFwdDecl)
!1710 = !DIDerivedType(tag: DW_TAG_member, name: "ptrace_message", scope: !978, file: !979, line: 925, baseType: !402, size: 32, offset: 9664)
!1711 = !DIDerivedType(tag: DW_TAG_member, name: "last_siginfo", scope: !978, file: !979, line: 926, baseType: !1712, size: 32, offset: 9696)
!1712 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1713, size: 32)
!1713 = !DIDerivedType(tag: DW_TAG_typedef, name: "siginfo_t", file: !1714, line: 119, baseType: !1715)
!1714 = !DIFile(filename: "./include/uapi/asm-generic/siginfo.h", directory: "/home/swb/ldr-linux")
!1715 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "siginfo", file: !1714, line: 49, size: 1024, elements: !1716)
!1716 = !{!1717, !1718, !1719, !1720}
!1717 = !DIDerivedType(tag: DW_TAG_member, name: "si_signo", scope: !1715, file: !1714, line: 50, baseType: !206, size: 32)
!1718 = !DIDerivedType(tag: DW_TAG_member, name: "si_errno", scope: !1715, file: !1714, line: 51, baseType: !206, size: 32, offset: 32)
!1719 = !DIDerivedType(tag: DW_TAG_member, name: "si_code", scope: !1715, file: !1714, line: 52, baseType: !206, size: 32, offset: 64)
!1720 = !DIDerivedType(tag: DW_TAG_member, name: "_sifields", scope: !1715, file: !1714, line: 118, baseType: !1721, size: 928, offset: 96)
!1721 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1715, file: !1714, line: 54, size: 928, elements: !1722)
!1722 = !{!1723, !1727, !1732, !1747, !1753, !1762, !1776, !1781}
!1723 = !DIDerivedType(tag: DW_TAG_member, name: "_pad", scope: !1721, file: !1714, line: 55, baseType: !1724, size: 928)
!1724 = !DICompositeType(tag: DW_TAG_array_type, baseType: !206, size: 928, elements: !1725)
!1725 = !{!1726}
!1726 = !DISubrange(count: 29)
!1727 = !DIDerivedType(tag: DW_TAG_member, name: "_kill", scope: !1721, file: !1714, line: 61, baseType: !1728, size: 64)
!1728 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1721, file: !1714, line: 58, size: 64, elements: !1729)
!1729 = !{!1730, !1731}
!1730 = !DIDerivedType(tag: DW_TAG_member, name: "_pid", scope: !1728, file: !1714, line: 59, baseType: !1397, size: 32)
!1731 = !DIDerivedType(tag: DW_TAG_member, name: "_uid", scope: !1728, file: !1714, line: 60, baseType: !607, size: 32, offset: 32)
!1732 = !DIDerivedType(tag: DW_TAG_member, name: "_timer", scope: !1721, file: !1714, line: 70, baseType: !1733, size: 128)
!1733 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1721, file: !1714, line: 64, size: 128, elements: !1734)
!1734 = !{!1735, !1737, !1738, !1740, !1746}
!1735 = !DIDerivedType(tag: DW_TAG_member, name: "_tid", scope: !1733, file: !1714, line: 65, baseType: !1736, size: 32)
!1736 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_timer_t", file: !329, line: 91, baseType: !206)
!1737 = !DIDerivedType(tag: DW_TAG_member, name: "_overrun", scope: !1733, file: !1714, line: 66, baseType: !206, size: 32, offset: 32)
!1738 = !DIDerivedType(tag: DW_TAG_member, name: "_pad", scope: !1733, file: !1714, line: 67, baseType: !1739, offset: 64)
!1739 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, elements: !1609)
!1740 = !DIDerivedType(tag: DW_TAG_member, name: "_sigval", scope: !1733, file: !1714, line: 68, baseType: !1741, size: 32, offset: 64)
!1741 = !DIDerivedType(tag: DW_TAG_typedef, name: "sigval_t", file: !1714, line: 11, baseType: !1742)
!1742 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "sigval", file: !1714, line: 8, size: 32, elements: !1743)
!1743 = !{!1744, !1745}
!1744 = !DIDerivedType(tag: DW_TAG_member, name: "sival_int", scope: !1742, file: !1714, line: 9, baseType: !206, size: 32)
!1745 = !DIDerivedType(tag: DW_TAG_member, name: "sival_ptr", scope: !1742, file: !1714, line: 10, baseType: !363, size: 32)
!1746 = !DIDerivedType(tag: DW_TAG_member, name: "_sys_private", scope: !1733, file: !1714, line: 69, baseType: !206, size: 32, offset: 96)
!1747 = !DIDerivedType(tag: DW_TAG_member, name: "_rt", scope: !1721, file: !1714, line: 77, baseType: !1748, size: 96)
!1748 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1721, file: !1714, line: 73, size: 96, elements: !1749)
!1749 = !{!1750, !1751, !1752}
!1750 = !DIDerivedType(tag: DW_TAG_member, name: "_pid", scope: !1748, file: !1714, line: 74, baseType: !1397, size: 32)
!1751 = !DIDerivedType(tag: DW_TAG_member, name: "_uid", scope: !1748, file: !1714, line: 75, baseType: !607, size: 32, offset: 32)
!1752 = !DIDerivedType(tag: DW_TAG_member, name: "_sigval", scope: !1748, file: !1714, line: 76, baseType: !1741, size: 32, offset: 64)
!1753 = !DIDerivedType(tag: DW_TAG_member, name: "_sigchld", scope: !1721, file: !1714, line: 86, baseType: !1754, size: 160)
!1754 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1721, file: !1714, line: 80, size: 160, elements: !1755)
!1755 = !{!1756, !1757, !1758, !1759, !1761}
!1756 = !DIDerivedType(tag: DW_TAG_member, name: "_pid", scope: !1754, file: !1714, line: 81, baseType: !1397, size: 32)
!1757 = !DIDerivedType(tag: DW_TAG_member, name: "_uid", scope: !1754, file: !1714, line: 82, baseType: !607, size: 32, offset: 32)
!1758 = !DIDerivedType(tag: DW_TAG_member, name: "_status", scope: !1754, file: !1714, line: 83, baseType: !206, size: 32, offset: 64)
!1759 = !DIDerivedType(tag: DW_TAG_member, name: "_utime", scope: !1754, file: !1714, line: 84, baseType: !1760, size: 32, offset: 96)
!1760 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_clock_t", file: !329, line: 90, baseType: !702)
!1761 = !DIDerivedType(tag: DW_TAG_member, name: "_stime", scope: !1754, file: !1714, line: 85, baseType: !1760, size: 32, offset: 128)
!1762 = !DIDerivedType(tag: DW_TAG_member, name: "_sigfault", scope: !1721, file: !1714, line: 104, baseType: !1763, size: 128)
!1763 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1721, file: !1714, line: 89, size: 128, elements: !1764)
!1764 = !{!1765, !1766, !1767}
!1765 = !DIDerivedType(tag: DW_TAG_member, name: "_addr", scope: !1763, file: !1714, line: 90, baseType: !363, size: 32)
!1766 = !DIDerivedType(tag: DW_TAG_member, name: "_addr_lsb", scope: !1763, file: !1714, line: 94, baseType: !1525, size: 16, offset: 32)
!1767 = !DIDerivedType(tag: DW_TAG_member, scope: !1763, file: !1714, line: 95, baseType: !1768, size: 64, offset: 64)
!1768 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1763, file: !1714, line: 95, size: 64, elements: !1769)
!1769 = !{!1770, !1775}
!1770 = !DIDerivedType(tag: DW_TAG_member, name: "_addr_bnd", scope: !1768, file: !1714, line: 100, baseType: !1771, size: 64)
!1771 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1768, file: !1714, line: 97, size: 64, elements: !1772)
!1772 = !{!1773, !1774}
!1773 = !DIDerivedType(tag: DW_TAG_member, name: "_lower", scope: !1771, file: !1714, line: 98, baseType: !363, size: 32)
!1774 = !DIDerivedType(tag: DW_TAG_member, name: "_upper", scope: !1771, file: !1714, line: 99, baseType: !363, size: 32, offset: 32)
!1775 = !DIDerivedType(tag: DW_TAG_member, name: "_pkey", scope: !1768, file: !1714, line: 102, baseType: !678, size: 32)
!1776 = !DIDerivedType(tag: DW_TAG_member, name: "_sigpoll", scope: !1721, file: !1714, line: 110, baseType: !1777, size: 64)
!1777 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1721, file: !1714, line: 107, size: 64, elements: !1778)
!1778 = !{!1779, !1780}
!1779 = !DIDerivedType(tag: DW_TAG_member, name: "_band", scope: !1777, file: !1714, line: 108, baseType: !703, size: 32)
!1780 = !DIDerivedType(tag: DW_TAG_member, name: "_fd", scope: !1777, file: !1714, line: 109, baseType: !206, size: 32, offset: 32)
!1781 = !DIDerivedType(tag: DW_TAG_member, name: "_sigsys", scope: !1721, file: !1714, line: 117, baseType: !1782, size: 96)
!1782 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1721, file: !1714, line: 113, size: 96, elements: !1783)
!1783 = !{!1784, !1785, !1786}
!1784 = !DIDerivedType(tag: DW_TAG_member, name: "_call_addr", scope: !1782, file: !1714, line: 114, baseType: !363, size: 32)
!1785 = !DIDerivedType(tag: DW_TAG_member, name: "_syscall", scope: !1782, file: !1714, line: 115, baseType: !206, size: 32, offset: 32)
!1786 = !DIDerivedType(tag: DW_TAG_member, name: "_arch", scope: !1782, file: !1714, line: 116, baseType: !7, size: 32, offset: 64)
!1787 = !DIDerivedType(tag: DW_TAG_member, name: "ioac", scope: !978, file: !979, line: 928, baseType: !1788, offset: 9728)
!1788 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "task_io_accounting", file: !1789, line: 12, elements: !818)
!1789 = !DIFile(filename: "./include/linux/task_io_accounting.h", directory: "/home/swb/ldr-linux")
!1790 = !DIDerivedType(tag: DW_TAG_member, name: "cgroups", scope: !978, file: !979, line: 947, baseType: !1791, size: 32, offset: 9728)
!1791 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1792, size: 32)
!1792 = !DICompositeType(tag: DW_TAG_structure_type, name: "css_set", file: !979, line: 947, flags: DIFlagFwdDecl)
!1793 = !DIDerivedType(tag: DW_TAG_member, name: "cg_list", scope: !978, file: !979, line: 949, baseType: !212, size: 64, offset: 9760)
!1794 = !DIDerivedType(tag: DW_TAG_member, name: "robust_list", scope: !978, file: !979, line: 956, baseType: !1795, size: 32, offset: 9824)
!1795 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1796, size: 32)
!1796 = !DICompositeType(tag: DW_TAG_structure_type, name: "robust_list_head", file: !979, line: 48, flags: DIFlagFwdDecl)
!1797 = !DIDerivedType(tag: DW_TAG_member, name: "pi_state_list", scope: !978, file: !979, line: 960, baseType: !212, size: 64, offset: 9856)
!1798 = !DIDerivedType(tag: DW_TAG_member, name: "pi_state_cache", scope: !978, file: !979, line: 961, baseType: !1799, size: 32, offset: 9920)
!1799 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1800, size: 32)
!1800 = !DICompositeType(tag: DW_TAG_structure_type, name: "futex_pi_state", file: !979, line: 38, flags: DIFlagFwdDecl)
!1801 = !DIDerivedType(tag: DW_TAG_member, name: "perf_event_ctxp", scope: !978, file: !979, line: 964, baseType: !1802, size: 64, offset: 9952)
!1802 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1803, size: 64, elements: !762)
!1803 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1804, size: 32)
!1804 = !DICompositeType(tag: DW_TAG_structure_type, name: "perf_event_context", file: !979, line: 43, flags: DIFlagFwdDecl)
!1805 = !DIDerivedType(tag: DW_TAG_member, name: "perf_event_mutex", scope: !978, file: !979, line: 965, baseType: !500, size: 160, offset: 10016)
!1806 = !DIDerivedType(tag: DW_TAG_member, name: "perf_event_list", scope: !978, file: !979, line: 966, baseType: !212, size: 64, offset: 10176)
!1807 = !DIDerivedType(tag: DW_TAG_member, name: "preempt_disable_ip", scope: !978, file: !979, line: 969, baseType: !402, size: 32, offset: 10240)
!1808 = !DIDerivedType(tag: DW_TAG_member, name: "tlb_ubc", scope: !978, file: !979, line: 1020, baseType: !1809, offset: 10272)
!1809 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "tlbflush_unmap_batch", file: !1252, line: 72, elements: !818)
!1810 = !DIDerivedType(tag: DW_TAG_member, name: "rcu", scope: !978, file: !979, line: 1022, baseType: !452, size: 64, align: 32, offset: 10272)
!1811 = !DIDerivedType(tag: DW_TAG_member, name: "splice_pipe", scope: !978, file: !979, line: 1025, baseType: !1812, size: 32, offset: 10336)
!1812 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1813, size: 32)
!1813 = !DICompositeType(tag: DW_TAG_structure_type, name: "pipe_inode_info", file: !36, line: 50, flags: DIFlagFwdDecl)
!1814 = !DIDerivedType(tag: DW_TAG_member, name: "task_frag", scope: !978, file: !979, line: 1027, baseType: !1815, size: 64, offset: 10368)
!1815 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "page_frag", file: !1252, line: 60, size: 64, elements: !1816)
!1816 = !{!1817, !1818, !1820}
!1817 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !1815, file: !1252, line: 61, baseType: !946, size: 32)
!1818 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !1815, file: !1252, line: 66, baseType: !1819, size: 16, offset: 32)
!1819 = !DIDerivedType(tag: DW_TAG_typedef, name: "__u16", file: !679, line: 24, baseType: !268)
!1820 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !1815, file: !1252, line: 67, baseType: !1819, size: 16, offset: 48)
!1821 = !DIDerivedType(tag: DW_TAG_member, name: "nr_dirtied", scope: !978, file: !979, line: 1041, baseType: !206, size: 32, offset: 10432)
!1822 = !DIDerivedType(tag: DW_TAG_member, name: "nr_dirtied_pause", scope: !978, file: !979, line: 1042, baseType: !206, size: 32, offset: 10464)
!1823 = !DIDerivedType(tag: DW_TAG_member, name: "dirty_paused_when", scope: !978, file: !979, line: 1044, baseType: !402, size: 32, offset: 10496)
!1824 = !DIDerivedType(tag: DW_TAG_member, name: "timer_slack_ns", scope: !978, file: !979, line: 1054, baseType: !497, size: 64, offset: 10560)
!1825 = !DIDerivedType(tag: DW_TAG_member, name: "default_timer_slack_ns", scope: !978, file: !979, line: 1055, baseType: !497, size: 64, offset: 10624)
!1826 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_in_oom", scope: !978, file: !979, line: 1104, baseType: !1827, size: 32, offset: 10688)
!1827 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1828, size: 32)
!1828 = !DICompositeType(tag: DW_TAG_structure_type, name: "mem_cgroup", file: !1829, line: 117, flags: DIFlagFwdDecl)
!1829 = !DIFile(filename: "./include/linux/slab.h", directory: "/home/swb/ldr-linux")
!1830 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_oom_gfp_mask", scope: !978, file: !979, line: 1105, baseType: !434, size: 32, offset: 10720)
!1831 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_oom_order", scope: !978, file: !979, line: 1106, baseType: !206, size: 32, offset: 10752)
!1832 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_nr_pages_over_high", scope: !978, file: !979, line: 1109, baseType: !7, size: 32, offset: 10784)
!1833 = !DIDerivedType(tag: DW_TAG_member, name: "pagefault_disabled", scope: !978, file: !979, line: 1122, baseType: !206, size: 32, offset: 10816)
!1834 = !DIDerivedType(tag: DW_TAG_member, name: "oom_reaper_list", scope: !978, file: !979, line: 1124, baseType: !977, size: 32, offset: 10848)
!1835 = !DIDerivedType(tag: DW_TAG_member, name: "thread", scope: !978, file: !979, line: 1148, baseType: !1836, size: 1120, offset: 10880)
!1836 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "thread_struct", file: !1837, line: 39, size: 1120, elements: !1838)
!1837 = !DIFile(filename: "./arch/arm/include/asm/processor.h", directory: "/home/swb/ldr-linux")
!1838 = !{!1839, !1840, !1841, !1842}
!1839 = !DIDerivedType(tag: DW_TAG_member, name: "address", scope: !1836, file: !1837, line: 41, baseType: !402, size: 32)
!1840 = !DIDerivedType(tag: DW_TAG_member, name: "trap_no", scope: !1836, file: !1837, line: 42, baseType: !402, size: 32, offset: 32)
!1841 = !DIDerivedType(tag: DW_TAG_member, name: "error_code", scope: !1836, file: !1837, line: 43, baseType: !402, size: 32, offset: 64)
!1842 = !DIDerivedType(tag: DW_TAG_member, name: "debug", scope: !1836, file: !1837, line: 45, baseType: !1843, size: 1024, offset: 96)
!1843 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "debug_info", file: !1837, line: 33, size: 1024, elements: !1844)
!1844 = !{!1845}
!1845 = !DIDerivedType(tag: DW_TAG_member, name: "hbp", scope: !1843, file: !1837, line: 35, baseType: !1846, size: 1024)
!1846 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1847, size: 1024, elements: !301)
!1847 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1848, size: 32)
!1848 = !DICompositeType(tag: DW_TAG_structure_type, name: "perf_event", file: !1849, line: 115, flags: DIFlagFwdDecl)
!1849 = !DIFile(filename: "./arch/arm/include/asm/hw_breakpoint.h", directory: "/home/swb/ldr-linux")
!1850 = !DIDerivedType(tag: DW_TAG_member, name: "nrpages", scope: !956, file: !36, line: 401, baseType: !402, size: 32, offset: 416)
!1851 = !DIDerivedType(tag: DW_TAG_member, name: "nrexceptional", scope: !956, file: !36, line: 403, baseType: !402, size: 32, offset: 448)
!1852 = !DIDerivedType(tag: DW_TAG_member, name: "writeback_index", scope: !956, file: !36, line: 404, baseType: !402, size: 32, offset: 480)
!1853 = !DIDerivedType(tag: DW_TAG_member, name: "a_ops", scope: !956, file: !36, line: 405, baseType: !1854, size: 32, offset: 512)
!1854 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1855, size: 32)
!1855 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1856)
!1856 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "address_space_operations", file: !36, line: 333, size: 672, elements: !1857)
!1857 = !{!1858, !1862, !1866, !1870, !1874, !1878, !1884, !1888, !1893, !1897, !1901, !1905, !1923, !1927, !1933, !1934, !1935, !1939, !1944, !1948, !1955}
!1858 = !DIDerivedType(tag: DW_TAG_member, name: "writepage", scope: !1856, file: !36, line: 334, baseType: !1859, size: 32)
!1859 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1860, size: 32)
!1860 = !DISubroutineType(types: !1861)
!1861 = !{!206, !946, !847}
!1862 = !DIDerivedType(tag: DW_TAG_member, name: "readpage", scope: !1856, file: !36, line: 335, baseType: !1863, size: 32, offset: 32)
!1863 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1864, size: 32)
!1864 = !DISubroutineType(types: !1865)
!1865 = !{!206, !708, !946}
!1866 = !DIDerivedType(tag: DW_TAG_member, name: "writepages", scope: !1856, file: !36, line: 338, baseType: !1867, size: 32, offset: 64)
!1867 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1868, size: 32)
!1868 = !DISubroutineType(types: !1869)
!1869 = !{!206, !955, !847}
!1870 = !DIDerivedType(tag: DW_TAG_member, name: "set_page_dirty", scope: !1856, file: !36, line: 341, baseType: !1871, size: 32, offset: 96)
!1871 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1872, size: 32)
!1872 = !DISubroutineType(types: !1873)
!1873 = !{!206, !946}
!1874 = !DIDerivedType(tag: DW_TAG_member, name: "readpages", scope: !1856, file: !36, line: 343, baseType: !1875, size: 32, offset: 128)
!1875 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1876, size: 32)
!1876 = !DISubroutineType(types: !1877)
!1877 = !{!206, !708, !955, !216, !7}
!1878 = !DIDerivedType(tag: DW_TAG_member, name: "write_begin", scope: !1856, file: !36, line: 346, baseType: !1879, size: 32, offset: 160)
!1879 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1880, size: 32)
!1880 = !DISubroutineType(types: !1881)
!1881 = !{!206, !708, !955, !493, !7, !7, !1882, !1883}
!1882 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !946, size: 32)
!1883 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !363, size: 32)
!1884 = !DIDerivedType(tag: DW_TAG_member, name: "write_end", scope: !1856, file: !36, line: 349, baseType: !1885, size: 32, offset: 192)
!1885 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1886, size: 32)
!1886 = !DISubroutineType(types: !1887)
!1887 = !{!206, !708, !955, !493, !7, !7, !946, !363}
!1888 = !DIDerivedType(tag: DW_TAG_member, name: "bmap", scope: !1856, file: !36, line: 354, baseType: !1889, size: 32, offset: 224)
!1889 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1890, size: 32)
!1890 = !DISubroutineType(types: !1891)
!1891 = !{!1892, !955, !1892}
!1892 = !DIDerivedType(tag: DW_TAG_typedef, name: "sector_t", file: !213, line: 131, baseType: !497)
!1893 = !DIDerivedType(tag: DW_TAG_member, name: "invalidatepage", scope: !1856, file: !36, line: 355, baseType: !1894, size: 32, offset: 256)
!1894 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1895, size: 32)
!1895 = !DISubroutineType(types: !1896)
!1896 = !{null, !946, !7, !7}
!1897 = !DIDerivedType(tag: DW_TAG_member, name: "releasepage", scope: !1856, file: !36, line: 356, baseType: !1898, size: 32, offset: 288)
!1898 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1899, size: 32)
!1899 = !DISubroutineType(types: !1900)
!1900 = !{!206, !946, !434}
!1901 = !DIDerivedType(tag: DW_TAG_member, name: "freepage", scope: !1856, file: !36, line: 357, baseType: !1902, size: 32, offset: 320)
!1902 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1903, size: 32)
!1903 = !DISubroutineType(types: !1904)
!1904 = !{null, !946}
!1905 = !DIDerivedType(tag: DW_TAG_member, name: "direct_IO", scope: !1856, file: !36, line: 358, baseType: !1906, size: 32, offset: 352)
!1906 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1907, size: 32)
!1907 = !DISubroutineType(types: !1908)
!1908 = !{!327, !1909, !1921}
!1909 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1910, size: 32)
!1910 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kiocb", file: !36, line: 297, size: 256, elements: !1911)
!1911 = !{!1912, !1913, !1914, !1918, !1919, !1920}
!1912 = !DIDerivedType(tag: DW_TAG_member, name: "ki_filp", scope: !1910, file: !36, line: 298, baseType: !708, size: 32)
!1913 = !DIDerivedType(tag: DW_TAG_member, name: "ki_pos", scope: !1910, file: !36, line: 299, baseType: !493, size: 64, offset: 64)
!1914 = !DIDerivedType(tag: DW_TAG_member, name: "ki_complete", scope: !1910, file: !36, line: 300, baseType: !1915, size: 32, offset: 128)
!1915 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1916, size: 32)
!1916 = !DISubroutineType(types: !1917)
!1917 = !{null, !1909, !703, !703}
!1918 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !1910, file: !36, line: 301, baseType: !363, size: 32, offset: 160)
!1919 = !DIDerivedType(tag: DW_TAG_member, name: "ki_flags", scope: !1910, file: !36, line: 302, baseType: !206, size: 32, offset: 192)
!1920 = !DIDerivedType(tag: DW_TAG_member, name: "ki_hint", scope: !1910, file: !36, line: 303, baseType: !35, size: 32, offset: 224)
!1921 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1922, size: 32)
!1922 = !DICompositeType(tag: DW_TAG_structure_type, name: "iov_iter", file: !36, line: 59, flags: DIFlagFwdDecl)
!1923 = !DIDerivedType(tag: DW_TAG_member, name: "migratepage", scope: !1856, file: !36, line: 363, baseType: !1924, size: 32, offset: 384)
!1924 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1925, size: 32)
!1925 = !DISubroutineType(types: !1926)
!1926 = !{!206, !955, !946, !946, !44}
!1927 = !DIDerivedType(tag: DW_TAG_member, name: "isolate_page", scope: !1856, file: !36, line: 365, baseType: !1928, size: 32, offset: 416)
!1928 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1929, size: 32)
!1929 = !DISubroutineType(types: !1930)
!1930 = !{!357, !946, !1931}
!1931 = !DIDerivedType(tag: DW_TAG_typedef, name: "isolate_mode_t", file: !1932, line: 261, baseType: !7)
!1932 = !DIFile(filename: "./include/linux/mmzone.h", directory: "/home/swb/ldr-linux")
!1933 = !DIDerivedType(tag: DW_TAG_member, name: "putback_page", scope: !1856, file: !36, line: 366, baseType: !1902, size: 32, offset: 448)
!1934 = !DIDerivedType(tag: DW_TAG_member, name: "launder_page", scope: !1856, file: !36, line: 367, baseType: !1871, size: 32, offset: 480)
!1935 = !DIDerivedType(tag: DW_TAG_member, name: "is_partially_uptodate", scope: !1856, file: !36, line: 368, baseType: !1936, size: 32, offset: 512)
!1936 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1937, size: 32)
!1937 = !DISubroutineType(types: !1938)
!1938 = !{!206, !946, !402, !402}
!1939 = !DIDerivedType(tag: DW_TAG_member, name: "is_dirty_writeback", scope: !1856, file: !36, line: 370, baseType: !1940, size: 32, offset: 544)
!1940 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1941, size: 32)
!1941 = !DISubroutineType(types: !1942)
!1942 = !{null, !946, !1943, !1943}
!1943 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !357, size: 32)
!1944 = !DIDerivedType(tag: DW_TAG_member, name: "error_remove_page", scope: !1856, file: !36, line: 371, baseType: !1945, size: 32, offset: 576)
!1945 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1946, size: 32)
!1946 = !DISubroutineType(types: !1947)
!1947 = !{!206, !955, !946}
!1948 = !DIDerivedType(tag: DW_TAG_member, name: "swap_activate", scope: !1856, file: !36, line: 374, baseType: !1949, size: 32, offset: 608)
!1949 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1950, size: 32)
!1950 = !DISubroutineType(types: !1951)
!1951 = !{!206, !1952, !708, !1954}
!1952 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1953, size: 32)
!1953 = !DICompositeType(tag: DW_TAG_structure_type, name: "swap_info_struct", file: !36, line: 56, flags: DIFlagFwdDecl)
!1954 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1892, size: 32)
!1955 = !DIDerivedType(tag: DW_TAG_member, name: "swap_deactivate", scope: !1856, file: !36, line: 376, baseType: !1956, size: 32, offset: 640)
!1956 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1957, size: 32)
!1957 = !DISubroutineType(types: !1958)
!1958 = !{null, !708}
!1959 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !956, file: !36, line: 406, baseType: !402, size: 32, offset: 544)
!1960 = !DIDerivedType(tag: DW_TAG_member, name: "private_lock", scope: !956, file: !36, line: 407, baseType: !242, size: 32, offset: 576)
!1961 = !DIDerivedType(tag: DW_TAG_member, name: "gfp_mask", scope: !956, file: !36, line: 408, baseType: !434, size: 32, offset: 608)
!1962 = !DIDerivedType(tag: DW_TAG_member, name: "private_list", scope: !956, file: !36, line: 409, baseType: !212, size: 64, offset: 640)
!1963 = !DIDerivedType(tag: DW_TAG_member, name: "private_data", scope: !956, file: !36, line: 410, baseType: !363, size: 32, offset: 704)
!1964 = !DIDerivedType(tag: DW_TAG_member, name: "wb_err", scope: !956, file: !36, line: 411, baseType: !1965, size: 32, offset: 736)
!1965 = !DIDerivedType(tag: DW_TAG_typedef, name: "errseq_t", file: !1966, line: 8, baseType: !261)
!1966 = !DIFile(filename: "./include/linux/errseq.h", directory: "/home/swb/ldr-linux")
!1967 = !DIDerivedType(tag: DW_TAG_member, name: "s_mem", scope: !952, file: !948, line: 54, baseType: !363, size: 32)
!1968 = !DIDerivedType(tag: DW_TAG_member, name: "compound_mapcount", scope: !952, file: !948, line: 55, baseType: !390, size: 32)
!1969 = !DIDerivedType(tag: DW_TAG_member, scope: !947, file: !948, line: 60, baseType: !1970, size: 32, offset: 64)
!1970 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !947, file: !948, line: 60, size: 32, elements: !1971)
!1971 = !{!1972, !1973}
!1972 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !1970, file: !948, line: 61, baseType: !402, size: 32)
!1973 = !DIDerivedType(tag: DW_TAG_member, name: "freelist", scope: !1970, file: !948, line: 62, baseType: !363, size: 32)
!1974 = !DIDerivedType(tag: DW_TAG_member, scope: !947, file: !948, line: 66, baseType: !1975, size: 64, offset: 96)
!1975 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !947, file: !948, line: 66, size: 64, elements: !1976)
!1976 = !{!1977, !1978}
!1977 = !DIDerivedType(tag: DW_TAG_member, name: "counters", scope: !1975, file: !948, line: 77, baseType: !7, size: 32)
!1978 = !DIDerivedType(tag: DW_TAG_member, scope: !1975, file: !948, line: 79, baseType: !1979, size: 64)
!1979 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1975, file: !948, line: 79, size: 64, elements: !1980)
!1980 = !{!1981, !1993}
!1981 = !DIDerivedType(tag: DW_TAG_member, scope: !1979, file: !948, line: 81, baseType: !1982, size: 32)
!1982 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1979, file: !948, line: 81, size: 32, elements: !1983)
!1983 = !{!1984, !1985, !1986, !1992}
!1984 = !DIDerivedType(tag: DW_TAG_member, name: "_mapcount", scope: !1982, file: !948, line: 91, baseType: !390, size: 32)
!1985 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !1982, file: !948, line: 93, baseType: !7, size: 32)
!1986 = !DIDerivedType(tag: DW_TAG_member, scope: !1982, file: !948, line: 94, baseType: !1987, size: 32)
!1987 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1982, file: !948, line: 94, size: 32, elements: !1988)
!1988 = !{!1989, !1990, !1991}
!1989 = !DIDerivedType(tag: DW_TAG_member, name: "inuse", scope: !1987, file: !948, line: 95, baseType: !7, size: 16, flags: DIFlagBitField, extraData: i64 0)
!1990 = !DIDerivedType(tag: DW_TAG_member, name: "objects", scope: !1987, file: !948, line: 96, baseType: !7, size: 15, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!1991 = !DIDerivedType(tag: DW_TAG_member, name: "frozen", scope: !1987, file: !948, line: 97, baseType: !7, size: 1, offset: 31, flags: DIFlagBitField, extraData: i64 0)
!1992 = !DIDerivedType(tag: DW_TAG_member, name: "units", scope: !1982, file: !948, line: 99, baseType: !206, size: 32)
!1993 = !DIDerivedType(tag: DW_TAG_member, name: "_refcount", scope: !1979, file: !948, line: 105, baseType: !390, size: 32, offset: 32)
!1994 = !DIDerivedType(tag: DW_TAG_member, scope: !947, file: !948, line: 116, baseType: !1995, size: 64, offset: 160)
!1995 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !947, file: !948, line: 116, size: 64, elements: !1996)
!1996 = !{!1997, !1998, !2001, !2007, !2008}
!1997 = !DIDerivedType(tag: DW_TAG_member, name: "lru", scope: !1995, file: !948, line: 117, baseType: !212, size: 64)
!1998 = !DIDerivedType(tag: DW_TAG_member, name: "pgmap", scope: !1995, file: !948, line: 122, baseType: !1999, size: 32)
!1999 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2000, size: 32)
!2000 = !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pagemap", file: !948, line: 122, flags: DIFlagFwdDecl)
!2001 = !DIDerivedType(tag: DW_TAG_member, scope: !1995, file: !948, line: 127, baseType: !2002, size: 64)
!2002 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1995, file: !948, line: 127, size: 64, elements: !2003)
!2003 = !{!2004, !2005, !2006}
!2004 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !2002, file: !948, line: 128, baseType: !946, size: 32)
!2005 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !2002, file: !948, line: 133, baseType: !1525, size: 16, offset: 32)
!2006 = !DIDerivedType(tag: DW_TAG_member, name: "pobjects", scope: !2002, file: !948, line: 134, baseType: !1525, size: 16, offset: 48)
!2007 = !DIDerivedType(tag: DW_TAG_member, name: "callback_head", scope: !1995, file: !948, line: 138, baseType: !452, size: 64, align: 32)
!2008 = !DIDerivedType(tag: DW_TAG_member, scope: !1995, file: !948, line: 142, baseType: !2009, size: 64)
!2009 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1995, file: !948, line: 142, size: 64, elements: !2010)
!2010 = !{!2011, !2012, !2013}
!2011 = !DIDerivedType(tag: DW_TAG_member, name: "compound_head", scope: !2009, file: !948, line: 143, baseType: !402, size: 32)
!2012 = !DIDerivedType(tag: DW_TAG_member, name: "compound_dtor", scope: !2009, file: !948, line: 156, baseType: !268, size: 16, offset: 32)
!2013 = !DIDerivedType(tag: DW_TAG_member, name: "compound_order", scope: !2009, file: !948, line: 157, baseType: !268, size: 16, offset: 48)
!2014 = !DIDerivedType(tag: DW_TAG_member, scope: !947, file: !948, line: 173, baseType: !2015, size: 32, offset: 224)
!2015 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !947, file: !948, line: 173, size: 32, elements: !2016)
!2016 = !{!2017, !2018, !2019}
!2017 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !2015, file: !948, line: 174, baseType: !402, size: 32)
!2018 = !DIDerivedType(tag: DW_TAG_member, name: "ptl", scope: !2015, file: !948, line: 185, baseType: !242, size: 32)
!2019 = !DIDerivedType(tag: DW_TAG_member, name: "slab_cache", scope: !2015, file: !948, line: 188, baseType: !2020, size: 32)
!2020 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2021, size: 32)
!2021 = !DICompositeType(tag: DW_TAG_structure_type, name: "kmem_cache", file: !2022, line: 7, flags: DIFlagFwdDecl)
!2022 = !DIFile(filename: "./include/linux/kasan.h", directory: "/home/swb/ldr-linux")
!2023 = !DIDerivedType(tag: DW_TAG_member, name: "mem_cgroup", scope: !947, file: !948, line: 192, baseType: !1827, size: 32, offset: 256)
!2024 = !DIDerivedType(tag: DW_TAG_member, name: "nr_cached_objects", scope: !829, file: !36, line: 1835, baseType: !2025, size: 32, offset: 736)
!2025 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2026, size: 32)
!2026 = !DISubroutineType(types: !2027)
!2027 = !{!703, !781, !2028}
!2028 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2029, size: 32)
!2029 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "shrink_control", file: !2030, line: 12, size: 160, elements: !2031)
!2030 = !DIFile(filename: "./include/linux/shrinker.h", directory: "/home/swb/ldr-linux")
!2031 = !{!2032, !2033, !2034, !2035, !2036}
!2032 = !DIDerivedType(tag: DW_TAG_member, name: "gfp_mask", scope: !2029, file: !2030, line: 13, baseType: !434, size: 32)
!2033 = !DIDerivedType(tag: DW_TAG_member, name: "nr_to_scan", scope: !2029, file: !2030, line: 20, baseType: !402, size: 32, offset: 32)
!2034 = !DIDerivedType(tag: DW_TAG_member, name: "nr_scanned", scope: !2029, file: !2030, line: 27, baseType: !402, size: 32, offset: 64)
!2035 = !DIDerivedType(tag: DW_TAG_member, name: "nid", scope: !2029, file: !2030, line: 30, baseType: !206, size: 32, offset: 96)
!2036 = !DIDerivedType(tag: DW_TAG_member, name: "memcg", scope: !2029, file: !2030, line: 33, baseType: !1827, size: 32, offset: 128)
!2037 = !DIDerivedType(tag: DW_TAG_member, name: "free_cached_objects", scope: !829, file: !36, line: 1837, baseType: !2025, size: 32, offset: 768)
!2038 = !DIDerivedType(tag: DW_TAG_member, name: "dq_op", scope: !782, file: !36, line: 1348, baseType: !2039, size: 32, offset: 320)
!2039 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2040, size: 32)
!2040 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2041)
!2041 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dquot_operations", file: !20, line: 323, size: 352, elements: !2042)
!2042 = !{!2043, !2047, !2051, !2055, !2056, !2057, !2058, !2059, !2064, !2069, !2073}
!2043 = !DIDerivedType(tag: DW_TAG_member, name: "write_dquot", scope: !2041, file: !20, line: 324, baseType: !2044, size: 32)
!2044 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2045, size: 32)
!2045 = !DISubroutineType(types: !2046)
!2046 = !{!206, !897}
!2047 = !DIDerivedType(tag: DW_TAG_member, name: "alloc_dquot", scope: !2041, file: !20, line: 325, baseType: !2048, size: 32, offset: 32)
!2048 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2049, size: 32)
!2049 = !DISubroutineType(types: !2050)
!2050 = !{!897, !781, !206}
!2051 = !DIDerivedType(tag: DW_TAG_member, name: "destroy_dquot", scope: !2041, file: !20, line: 326, baseType: !2052, size: 32, offset: 64)
!2052 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2053, size: 32)
!2053 = !DISubroutineType(types: !2054)
!2054 = !{null, !897}
!2055 = !DIDerivedType(tag: DW_TAG_member, name: "acquire_dquot", scope: !2041, file: !20, line: 327, baseType: !2044, size: 32, offset: 96)
!2056 = !DIDerivedType(tag: DW_TAG_member, name: "release_dquot", scope: !2041, file: !20, line: 328, baseType: !2044, size: 32, offset: 128)
!2057 = !DIDerivedType(tag: DW_TAG_member, name: "mark_dirty", scope: !2041, file: !20, line: 329, baseType: !2044, size: 32, offset: 160)
!2058 = !DIDerivedType(tag: DW_TAG_member, name: "write_info", scope: !2041, file: !20, line: 330, baseType: !856, size: 32, offset: 192)
!2059 = !DIDerivedType(tag: DW_TAG_member, name: "get_reserved_space", scope: !2041, file: !20, line: 333, baseType: !2060, size: 32, offset: 224)
!2060 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2061, size: 32)
!2061 = !DISubroutineType(types: !2062)
!2062 = !{!2063, !595}
!2063 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !930, size: 32)
!2064 = !DIDerivedType(tag: DW_TAG_member, name: "get_projid", scope: !2041, file: !20, line: 334, baseType: !2065, size: 32, offset: 256)
!2065 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2066, size: 32)
!2066 = !DISubroutineType(types: !2067)
!2067 = !{!206, !595, !2068}
!2068 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !917, size: 32)
!2069 = !DIDerivedType(tag: DW_TAG_member, name: "get_inode_usage", scope: !2041, file: !20, line: 336, baseType: !2070, size: 32, offset: 288)
!2070 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2071, size: 32)
!2071 = !DISubroutineType(types: !2072)
!2072 = !{!206, !595, !2063}
!2073 = !DIDerivedType(tag: DW_TAG_member, name: "get_next_id", scope: !2041, file: !20, line: 338, baseType: !2074, size: 32, offset: 320)
!2074 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2075, size: 32)
!2075 = !DISubroutineType(types: !2076)
!2076 = !{!206, !781, !2077}
!2077 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !909, size: 32)
!2078 = !DIDerivedType(tag: DW_TAG_member, name: "s_qcop", scope: !782, file: !36, line: 1349, baseType: !2079, size: 32, offset: 352)
!2079 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2080, size: 32)
!2080 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2081)
!2081 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "quotactl_ops", file: !20, line: 435, size: 352, elements: !2082)
!2082 = !{!2083, !2087, !2088, !2092, !2093, !2094, !2109, !2132, !2136, !2137, !2160}
!2083 = !DIDerivedType(tag: DW_TAG_member, name: "quota_on", scope: !2081, file: !20, line: 436, baseType: !2084, size: 32)
!2084 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2085, size: 32)
!2085 = !DISubroutineType(types: !2086)
!2086 = !{!206, !781, !206, !206, !713}
!2087 = !DIDerivedType(tag: DW_TAG_member, name: "quota_off", scope: !2081, file: !20, line: 437, baseType: !856, size: 32, offset: 32)
!2088 = !DIDerivedType(tag: DW_TAG_member, name: "quota_enable", scope: !2081, file: !20, line: 438, baseType: !2089, size: 32, offset: 64)
!2089 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2090, size: 32)
!2090 = !DISubroutineType(types: !2091)
!2091 = !{!206, !781, !7}
!2092 = !DIDerivedType(tag: DW_TAG_member, name: "quota_disable", scope: !2081, file: !20, line: 439, baseType: !2089, size: 32, offset: 96)
!2093 = !DIDerivedType(tag: DW_TAG_member, name: "quota_sync", scope: !2081, file: !20, line: 440, baseType: !856, size: 32, offset: 128)
!2094 = !DIDerivedType(tag: DW_TAG_member, name: "set_info", scope: !2081, file: !20, line: 441, baseType: !2095, size: 32, offset: 160)
!2095 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2096, size: 32)
!2096 = !DISubroutineType(types: !2097)
!2097 = !{!206, !781, !206, !2098}
!2098 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2099, size: 32)
!2099 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "qc_info", file: !20, line: 422, size: 256, elements: !2100)
!2100 = !{!2101, !2102, !2103, !2104, !2105, !2106, !2107, !2108}
!2101 = !DIDerivedType(tag: DW_TAG_member, name: "i_fieldmask", scope: !2099, file: !20, line: 423, baseType: !206, size: 32)
!2102 = !DIDerivedType(tag: DW_TAG_member, name: "i_flags", scope: !2099, file: !20, line: 424, baseType: !7, size: 32, offset: 32)
!2103 = !DIDerivedType(tag: DW_TAG_member, name: "i_spc_timelimit", scope: !2099, file: !20, line: 425, baseType: !7, size: 32, offset: 64)
!2104 = !DIDerivedType(tag: DW_TAG_member, name: "i_ino_timelimit", scope: !2099, file: !20, line: 427, baseType: !7, size: 32, offset: 96)
!2105 = !DIDerivedType(tag: DW_TAG_member, name: "i_rt_spc_timelimit", scope: !2099, file: !20, line: 428, baseType: !7, size: 32, offset: 128)
!2106 = !DIDerivedType(tag: DW_TAG_member, name: "i_spc_warnlimit", scope: !2099, file: !20, line: 429, baseType: !7, size: 32, offset: 160)
!2107 = !DIDerivedType(tag: DW_TAG_member, name: "i_ino_warnlimit", scope: !2099, file: !20, line: 430, baseType: !7, size: 32, offset: 192)
!2108 = !DIDerivedType(tag: DW_TAG_member, name: "i_rt_spc_warnlimit", scope: !2099, file: !20, line: 431, baseType: !7, size: 32, offset: 224)
!2109 = !DIDerivedType(tag: DW_TAG_member, name: "get_dqblk", scope: !2081, file: !20, line: 442, baseType: !2110, size: 32, offset: 192)
!2110 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2111, size: 32)
!2111 = !DISubroutineType(types: !2112)
!2112 = !{!206, !781, !909, !2113}
!2113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2114, size: 32)
!2114 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "qc_dqblk", file: !20, line: 344, size: 960, elements: !2115)
!2115 = !{!2116, !2117, !2118, !2119, !2120, !2121, !2122, !2123, !2124, !2125, !2126, !2127, !2128, !2129, !2130, !2131}
!2116 = !DIDerivedType(tag: DW_TAG_member, name: "d_fieldmask", scope: !2114, file: !20, line: 345, baseType: !206, size: 32)
!2117 = !DIDerivedType(tag: DW_TAG_member, name: "d_spc_hardlimit", scope: !2114, file: !20, line: 346, baseType: !497, size: 64, offset: 64)
!2118 = !DIDerivedType(tag: DW_TAG_member, name: "d_spc_softlimit", scope: !2114, file: !20, line: 347, baseType: !497, size: 64, offset: 128)
!2119 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino_hardlimit", scope: !2114, file: !20, line: 348, baseType: !497, size: 64, offset: 192)
!2120 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino_softlimit", scope: !2114, file: !20, line: 349, baseType: !497, size: 64, offset: 256)
!2121 = !DIDerivedType(tag: DW_TAG_member, name: "d_space", scope: !2114, file: !20, line: 350, baseType: !497, size: 64, offset: 320)
!2122 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino_count", scope: !2114, file: !20, line: 351, baseType: !497, size: 64, offset: 384)
!2123 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino_timer", scope: !2114, file: !20, line: 352, baseType: !1050, size: 64, offset: 448)
!2124 = !DIDerivedType(tag: DW_TAG_member, name: "d_spc_timer", scope: !2114, file: !20, line: 354, baseType: !1050, size: 64, offset: 512)
!2125 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino_warns", scope: !2114, file: !20, line: 355, baseType: !206, size: 32, offset: 576)
!2126 = !DIDerivedType(tag: DW_TAG_member, name: "d_spc_warns", scope: !2114, file: !20, line: 356, baseType: !206, size: 32, offset: 608)
!2127 = !DIDerivedType(tag: DW_TAG_member, name: "d_rt_spc_hardlimit", scope: !2114, file: !20, line: 357, baseType: !497, size: 64, offset: 640)
!2128 = !DIDerivedType(tag: DW_TAG_member, name: "d_rt_spc_softlimit", scope: !2114, file: !20, line: 358, baseType: !497, size: 64, offset: 704)
!2129 = !DIDerivedType(tag: DW_TAG_member, name: "d_rt_space", scope: !2114, file: !20, line: 359, baseType: !497, size: 64, offset: 768)
!2130 = !DIDerivedType(tag: DW_TAG_member, name: "d_rt_spc_timer", scope: !2114, file: !20, line: 360, baseType: !1050, size: 64, offset: 832)
!2131 = !DIDerivedType(tag: DW_TAG_member, name: "d_rt_spc_warns", scope: !2114, file: !20, line: 361, baseType: !206, size: 32, offset: 896)
!2132 = !DIDerivedType(tag: DW_TAG_member, name: "get_nextdqblk", scope: !2081, file: !20, line: 443, baseType: !2133, size: 32, offset: 224)
!2133 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2134, size: 32)
!2134 = !DISubroutineType(types: !2135)
!2135 = !{!206, !781, !2077, !2113}
!2136 = !DIDerivedType(tag: DW_TAG_member, name: "set_dqblk", scope: !2081, file: !20, line: 445, baseType: !2110, size: 32, offset: 256)
!2137 = !DIDerivedType(tag: DW_TAG_member, name: "get_state", scope: !2081, file: !20, line: 446, baseType: !2138, size: 32, offset: 288)
!2138 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2139, size: 32)
!2139 = !DISubroutineType(types: !2140)
!2140 = !{!206, !781, !2141}
!2141 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2142, size: 32)
!2142 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "qc_state", file: !20, line: 410, size: 1408, elements: !2143)
!2143 = !{!2144, !2145}
!2144 = !DIDerivedType(tag: DW_TAG_member, name: "s_incoredqs", scope: !2142, file: !20, line: 411, baseType: !7, size: 32)
!2145 = !DIDerivedType(tag: DW_TAG_member, name: "s_state", scope: !2142, file: !20, line: 418, baseType: !2146, size: 1344, offset: 64)
!2146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2147, size: 1344, elements: !297)
!2147 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "qc_type_state", file: !20, line: 396, size: 448, elements: !2148)
!2148 = !{!2149, !2150, !2151, !2152, !2153, !2154, !2155, !2156, !2157, !2159}
!2149 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2147, file: !20, line: 397, baseType: !7, size: 32)
!2150 = !DIDerivedType(tag: DW_TAG_member, name: "spc_timelimit", scope: !2147, file: !20, line: 398, baseType: !7, size: 32, offset: 32)
!2151 = !DIDerivedType(tag: DW_TAG_member, name: "ino_timelimit", scope: !2147, file: !20, line: 400, baseType: !7, size: 32, offset: 64)
!2152 = !DIDerivedType(tag: DW_TAG_member, name: "rt_spc_timelimit", scope: !2147, file: !20, line: 401, baseType: !7, size: 32, offset: 96)
!2153 = !DIDerivedType(tag: DW_TAG_member, name: "spc_warnlimit", scope: !2147, file: !20, line: 402, baseType: !7, size: 32, offset: 128)
!2154 = !DIDerivedType(tag: DW_TAG_member, name: "ino_warnlimit", scope: !2147, file: !20, line: 403, baseType: !7, size: 32, offset: 160)
!2155 = !DIDerivedType(tag: DW_TAG_member, name: "rt_spc_warnlimit", scope: !2147, file: !20, line: 404, baseType: !7, size: 32, offset: 192)
!2156 = !DIDerivedType(tag: DW_TAG_member, name: "ino", scope: !2147, file: !20, line: 405, baseType: !498, size: 64, offset: 256)
!2157 = !DIDerivedType(tag: DW_TAG_member, name: "blocks", scope: !2147, file: !20, line: 406, baseType: !2158, size: 64, offset: 320)
!2158 = !DIDerivedType(tag: DW_TAG_typedef, name: "blkcnt_t", file: !213, line: 132, baseType: !497)
!2159 = !DIDerivedType(tag: DW_TAG_member, name: "nextents", scope: !2147, file: !20, line: 407, baseType: !2158, size: 64, offset: 384)
!2160 = !DIDerivedType(tag: DW_TAG_member, name: "rm_xquota", scope: !2081, file: !20, line: 447, baseType: !2089, size: 32, offset: 320)
!2161 = !DIDerivedType(tag: DW_TAG_member, name: "s_export_op", scope: !782, file: !36, line: 1350, baseType: !2162, size: 32, offset: 384)
!2162 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2163, size: 32)
!2163 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2164)
!2164 = !DICompositeType(tag: DW_TAG_structure_type, name: "export_operations", file: !36, line: 45, flags: DIFlagFwdDecl)
!2165 = !DIDerivedType(tag: DW_TAG_member, name: "s_flags", scope: !782, file: !36, line: 1351, baseType: !402, size: 32, offset: 416)
!2166 = !DIDerivedType(tag: DW_TAG_member, name: "s_iflags", scope: !782, file: !36, line: 1352, baseType: !402, size: 32, offset: 448)
!2167 = !DIDerivedType(tag: DW_TAG_member, name: "s_magic", scope: !782, file: !36, line: 1353, baseType: !402, size: 32, offset: 480)
!2168 = !DIDerivedType(tag: DW_TAG_member, name: "s_root", scope: !782, file: !36, line: 1354, baseType: !560, size: 32, offset: 512)
!2169 = !DIDerivedType(tag: DW_TAG_member, name: "s_umount", scope: !782, file: !36, line: 1355, baseType: !968, size: 192, offset: 544)
!2170 = !DIDerivedType(tag: DW_TAG_member, name: "s_count", scope: !782, file: !36, line: 1356, baseType: !206, size: 32, offset: 736)
!2171 = !DIDerivedType(tag: DW_TAG_member, name: "s_active", scope: !782, file: !36, line: 1357, baseType: !390, size: 32, offset: 768)
!2172 = !DIDerivedType(tag: DW_TAG_member, name: "s_xattr", scope: !782, file: !36, line: 1361, baseType: !2173, size: 32, offset: 800)
!2173 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2174, size: 32)
!2174 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2175, size: 32)
!2175 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2176)
!2176 = !DICompositeType(tag: DW_TAG_structure_type, name: "xattr_handler", file: !36, line: 1361, flags: DIFlagFwdDecl)
!2177 = !DIDerivedType(tag: DW_TAG_member, name: "s_cop", scope: !782, file: !36, line: 1363, baseType: !2178, size: 32, offset: 832)
!2178 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2179, size: 32)
!2179 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2180)
!2180 = !DICompositeType(tag: DW_TAG_structure_type, name: "fscrypt_operations", file: !36, line: 61, flags: DIFlagFwdDecl)
!2181 = !DIDerivedType(tag: DW_TAG_member, name: "s_anon", scope: !782, file: !36, line: 1365, baseType: !2182, size: 32, offset: 864)
!2182 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hlist_bl_head", file: !572, line: 34, size: 32, elements: !2183)
!2183 = !{!2184}
!2184 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !2182, file: !572, line: 35, baseType: !575, size: 32)
!2185 = !DIDerivedType(tag: DW_TAG_member, name: "s_mounts", scope: !782, file: !36, line: 1366, baseType: !212, size: 64, offset: 896)
!2186 = !DIDerivedType(tag: DW_TAG_member, name: "s_bdev", scope: !782, file: !36, line: 1367, baseType: !2187, size: 32, offset: 960)
!2187 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2188, size: 32)
!2188 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "block_device", file: !36, line: 420, size: 1056, elements: !2189)
!2189 = !{!2190, !2191, !2192, !2193, !2194, !2195, !2196, !2197, !2198, !2199, !2200, !2201, !2202, !2203, !2206, !2207, !2208, !2211, !2214, !2215, !2216, !2217, !2218}
!2190 = !DIDerivedType(tag: DW_TAG_member, name: "bd_dev", scope: !2188, file: !36, line: 421, baseType: !676, size: 32)
!2191 = !DIDerivedType(tag: DW_TAG_member, name: "bd_openers", scope: !2188, file: !36, line: 422, baseType: !206, size: 32, offset: 32)
!2192 = !DIDerivedType(tag: DW_TAG_member, name: "bd_inode", scope: !2188, file: !36, line: 423, baseType: !595, size: 32, offset: 64)
!2193 = !DIDerivedType(tag: DW_TAG_member, name: "bd_super", scope: !2188, file: !36, line: 424, baseType: !781, size: 32, offset: 96)
!2194 = !DIDerivedType(tag: DW_TAG_member, name: "bd_mutex", scope: !2188, file: !36, line: 425, baseType: !500, size: 160, offset: 128)
!2195 = !DIDerivedType(tag: DW_TAG_member, name: "bd_claiming", scope: !2188, file: !36, line: 426, baseType: !363, size: 32, offset: 288)
!2196 = !DIDerivedType(tag: DW_TAG_member, name: "bd_holder", scope: !2188, file: !36, line: 427, baseType: !363, size: 32, offset: 320)
!2197 = !DIDerivedType(tag: DW_TAG_member, name: "bd_holders", scope: !2188, file: !36, line: 428, baseType: !206, size: 32, offset: 352)
!2198 = !DIDerivedType(tag: DW_TAG_member, name: "bd_write_holder", scope: !2188, file: !36, line: 429, baseType: !357, size: 8, offset: 384)
!2199 = !DIDerivedType(tag: DW_TAG_member, name: "bd_holder_disks", scope: !2188, file: !36, line: 431, baseType: !212, size: 64, offset: 416)
!2200 = !DIDerivedType(tag: DW_TAG_member, name: "bd_contains", scope: !2188, file: !36, line: 433, baseType: !2187, size: 32, offset: 480)
!2201 = !DIDerivedType(tag: DW_TAG_member, name: "bd_block_size", scope: !2188, file: !36, line: 434, baseType: !7, size: 32, offset: 512)
!2202 = !DIDerivedType(tag: DW_TAG_member, name: "bd_partno", scope: !2188, file: !36, line: 435, baseType: !1119, size: 8, offset: 544)
!2203 = !DIDerivedType(tag: DW_TAG_member, name: "bd_part", scope: !2188, file: !36, line: 436, baseType: !2204, size: 32, offset: 576)
!2204 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2205, size: 32)
!2205 = !DICompositeType(tag: DW_TAG_structure_type, name: "hd_struct", file: !36, line: 436, flags: DIFlagFwdDecl)
!2206 = !DIDerivedType(tag: DW_TAG_member, name: "bd_part_count", scope: !2188, file: !36, line: 438, baseType: !7, size: 32, offset: 608)
!2207 = !DIDerivedType(tag: DW_TAG_member, name: "bd_invalidated", scope: !2188, file: !36, line: 439, baseType: !206, size: 32, offset: 640)
!2208 = !DIDerivedType(tag: DW_TAG_member, name: "bd_disk", scope: !2188, file: !36, line: 440, baseType: !2209, size: 32, offset: 672)
!2209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2210, size: 32)
!2210 = !DICompositeType(tag: DW_TAG_structure_type, name: "gendisk", file: !36, line: 440, flags: DIFlagFwdDecl)
!2211 = !DIDerivedType(tag: DW_TAG_member, name: "bd_queue", scope: !2188, file: !36, line: 441, baseType: !2212, size: 32, offset: 704)
!2212 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2213, size: 32)
!2213 = !DICompositeType(tag: DW_TAG_structure_type, name: "request_queue", file: !36, line: 418, flags: DIFlagFwdDecl)
!2214 = !DIDerivedType(tag: DW_TAG_member, name: "bd_bdi", scope: !2188, file: !36, line: 442, baseType: !1705, size: 32, offset: 736)
!2215 = !DIDerivedType(tag: DW_TAG_member, name: "bd_list", scope: !2188, file: !36, line: 443, baseType: !212, size: 64, offset: 768)
!2216 = !DIDerivedType(tag: DW_TAG_member, name: "bd_private", scope: !2188, file: !36, line: 450, baseType: !402, size: 32, offset: 832)
!2217 = !DIDerivedType(tag: DW_TAG_member, name: "bd_fsfreeze_count", scope: !2188, file: !36, line: 453, baseType: !206, size: 32, offset: 864)
!2218 = !DIDerivedType(tag: DW_TAG_member, name: "bd_fsfreeze_mutex", scope: !2188, file: !36, line: 455, baseType: !500, size: 160, offset: 896)
!2219 = !DIDerivedType(tag: DW_TAG_member, name: "s_bdi", scope: !782, file: !36, line: 1368, baseType: !1705, size: 32, offset: 992)
!2220 = !DIDerivedType(tag: DW_TAG_member, name: "s_mtd", scope: !782, file: !36, line: 1369, baseType: !2221, size: 32, offset: 1024)
!2221 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2222, size: 32)
!2222 = !DICompositeType(tag: DW_TAG_structure_type, name: "mtd_info", file: !36, line: 1369, flags: DIFlagFwdDecl)
!2223 = !DIDerivedType(tag: DW_TAG_member, name: "s_instances", scope: !782, file: !36, line: 1370, baseType: !810, size: 64, offset: 1056)
!2224 = !DIDerivedType(tag: DW_TAG_member, name: "s_quota_types", scope: !782, file: !36, line: 1371, baseType: !7, size: 32, offset: 1120)
!2225 = !DIDerivedType(tag: DW_TAG_member, name: "s_dquot", scope: !782, file: !36, line: 1372, baseType: !2226, size: 1792, offset: 1152)
!2226 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "quota_info", file: !20, line: 525, size: 1792, elements: !2227)
!2227 = !{!2228, !2229, !2230, !2232, !2264}
!2228 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2226, file: !20, line: 526, baseType: !7, size: 32)
!2229 = !DIDerivedType(tag: DW_TAG_member, name: "dqio_sem", scope: !2226, file: !20, line: 527, baseType: !968, size: 192, offset: 32)
!2230 = !DIDerivedType(tag: DW_TAG_member, name: "files", scope: !2226, file: !20, line: 528, baseType: !2231, size: 96, offset: 224)
!2231 = !DICompositeType(tag: DW_TAG_array_type, baseType: !595, size: 96, elements: !297)
!2232 = !DIDerivedType(tag: DW_TAG_member, name: "info", scope: !2226, file: !20, line: 529, baseType: !2233, size: 1344, offset: 320)
!2233 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2234, size: 1344, elements: !297)
!2234 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mem_dqinfo", file: !20, line: 222, size: 448, elements: !2235)
!2235 = !{!2236, !2256, !2257, !2258, !2259, !2260, !2261, !2262, !2263}
!2236 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_format", scope: !2234, file: !20, line: 223, baseType: !2237, size: 32)
!2237 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2238, size: 32)
!2238 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "quota_format_type", file: !20, line: 450, size: 128, elements: !2239)
!2239 = !{!2240, !2241, !2254, !2255}
!2240 = !DIDerivedType(tag: DW_TAG_member, name: "qf_fmt_id", scope: !2238, file: !20, line: 451, baseType: !206, size: 32)
!2241 = !DIDerivedType(tag: DW_TAG_member, name: "qf_ops", scope: !2238, file: !20, line: 452, baseType: !2242, size: 32, offset: 32)
!2242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2243, size: 32)
!2243 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2244)
!2244 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "quota_format_ops", file: !20, line: 311, size: 256, elements: !2245)
!2245 = !{!2246, !2247, !2248, !2249, !2250, !2251, !2252, !2253}
!2246 = !DIDerivedType(tag: DW_TAG_member, name: "check_quota_file", scope: !2244, file: !20, line: 312, baseType: !856, size: 32)
!2247 = !DIDerivedType(tag: DW_TAG_member, name: "read_file_info", scope: !2244, file: !20, line: 313, baseType: !856, size: 32, offset: 32)
!2248 = !DIDerivedType(tag: DW_TAG_member, name: "write_file_info", scope: !2244, file: !20, line: 314, baseType: !856, size: 32, offset: 64)
!2249 = !DIDerivedType(tag: DW_TAG_member, name: "free_file_info", scope: !2244, file: !20, line: 315, baseType: !856, size: 32, offset: 96)
!2250 = !DIDerivedType(tag: DW_TAG_member, name: "read_dqblk", scope: !2244, file: !20, line: 316, baseType: !2044, size: 32, offset: 128)
!2251 = !DIDerivedType(tag: DW_TAG_member, name: "commit_dqblk", scope: !2244, file: !20, line: 317, baseType: !2044, size: 32, offset: 160)
!2252 = !DIDerivedType(tag: DW_TAG_member, name: "release_dqblk", scope: !2244, file: !20, line: 318, baseType: !2044, size: 32, offset: 192)
!2253 = !DIDerivedType(tag: DW_TAG_member, name: "get_next_id", scope: !2244, file: !20, line: 319, baseType: !2074, size: 32, offset: 224)
!2254 = !DIDerivedType(tag: DW_TAG_member, name: "qf_owner", scope: !2238, file: !20, line: 453, baseType: !207, size: 32, offset: 64)
!2255 = !DIDerivedType(tag: DW_TAG_member, name: "qf_next", scope: !2238, file: !20, line: 454, baseType: !2237, size: 32, offset: 96)
!2256 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_fmt_id", scope: !2234, file: !20, line: 224, baseType: !206, size: 32, offset: 32)
!2257 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_dirty_list", scope: !2234, file: !20, line: 226, baseType: !212, size: 64, offset: 64)
!2258 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_flags", scope: !2234, file: !20, line: 227, baseType: !402, size: 32, offset: 128)
!2259 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_bgrace", scope: !2234, file: !20, line: 228, baseType: !7, size: 32, offset: 160)
!2260 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_igrace", scope: !2234, file: !20, line: 229, baseType: !7, size: 32, offset: 192)
!2261 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_max_spc_limit", scope: !2234, file: !20, line: 230, baseType: !930, size: 64, offset: 256)
!2262 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_max_ino_limit", scope: !2234, file: !20, line: 231, baseType: !930, size: 64, offset: 320)
!2263 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_priv", scope: !2234, file: !20, line: 232, baseType: !363, size: 32, offset: 384)
!2264 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !2226, file: !20, line: 530, baseType: !2265, size: 96, offset: 1664)
!2265 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2242, size: 96, elements: !297)
!2266 = !DIDerivedType(tag: DW_TAG_member, name: "s_writers", scope: !782, file: !36, line: 1374, baseType: !2267, size: 1856, offset: 2944)
!2267 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sb_writers", file: !36, line: 1334, size: 1856, elements: !2268)
!2268 = !{!2269, !2270, !2271}
!2269 = !DIDerivedType(tag: DW_TAG_member, name: "frozen", scope: !2267, file: !36, line: 1335, baseType: !206, size: 32)
!2270 = !DIDerivedType(tag: DW_TAG_member, name: "wait_unfrozen", scope: !2267, file: !36, line: 1336, baseType: !1294, size: 96, offset: 32)
!2271 = !DIDerivedType(tag: DW_TAG_member, name: "rw_sem", scope: !2267, file: !36, line: 1337, baseType: !2272, size: 1728, offset: 128)
!2272 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2273, size: 1728, elements: !297)
!2273 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "percpu_rw_semaphore", file: !2274, line: 12, size: 576, elements: !2275)
!2274 = !DIFile(filename: "./include/linux/percpu-rwsem.h", directory: "/home/swb/ldr-linux")
!2275 = !{!2276, !2285, !2287, !2288, !2293}
!2276 = !DIDerivedType(tag: DW_TAG_member, name: "rss", scope: !2273, file: !2274, line: 13, baseType: !2277, size: 288)
!2277 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rcu_sync", file: !52, line: 32, size: 288, elements: !2278)
!2278 = !{!2279, !2280, !2281, !2282, !2283, !2284}
!2279 = !DIDerivedType(tag: DW_TAG_member, name: "gp_state", scope: !2277, file: !52, line: 33, baseType: !206, size: 32)
!2280 = !DIDerivedType(tag: DW_TAG_member, name: "gp_count", scope: !2277, file: !52, line: 34, baseType: !206, size: 32, offset: 32)
!2281 = !DIDerivedType(tag: DW_TAG_member, name: "gp_wait", scope: !2277, file: !52, line: 35, baseType: !1294, size: 96, offset: 64)
!2282 = !DIDerivedType(tag: DW_TAG_member, name: "cb_state", scope: !2277, file: !52, line: 37, baseType: !206, size: 32, offset: 160)
!2283 = !DIDerivedType(tag: DW_TAG_member, name: "cb_head", scope: !2277, file: !52, line: 38, baseType: !452, size: 64, align: 32, offset: 192)
!2284 = !DIDerivedType(tag: DW_TAG_member, name: "gp_type", scope: !2277, file: !52, line: 40, baseType: !51, size: 32, offset: 256)
!2285 = !DIDerivedType(tag: DW_TAG_member, name: "read_count", scope: !2273, file: !2274, line: 14, baseType: !2286, size: 32, offset: 288)
!2286 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!2287 = !DIDerivedType(tag: DW_TAG_member, name: "rw_sem", scope: !2273, file: !2274, line: 15, baseType: !968, size: 192, offset: 320)
!2288 = !DIDerivedType(tag: DW_TAG_member, name: "writer", scope: !2273, file: !2274, line: 16, baseType: !2289, size: 32, offset: 512)
!2289 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rcuwait", file: !2290, line: 20, size: 32, elements: !2291)
!2290 = !DIFile(filename: "./include/linux/rcuwait.h", directory: "/home/swb/ldr-linux")
!2291 = !{!2292}
!2292 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !2289, file: !2290, line: 21, baseType: !977, size: 32)
!2293 = !DIDerivedType(tag: DW_TAG_member, name: "readers_block", scope: !2273, file: !2274, line: 17, baseType: !206, size: 32, offset: 544)
!2294 = !DIDerivedType(tag: DW_TAG_member, name: "s_id", scope: !782, file: !36, line: 1376, baseType: !2295, size: 256, offset: 4800)
!2295 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 256, elements: !301)
!2296 = !DIDerivedType(tag: DW_TAG_member, name: "s_uuid", scope: !782, file: !36, line: 1377, baseType: !2297, size: 128, offset: 5056)
!2297 = !DIDerivedType(tag: DW_TAG_typedef, name: "uuid_t", file: !2298, line: 25, baseType: !2299)
!2298 = !DIFile(filename: "./include/linux/uuid.h", directory: "/home/swb/ldr-linux")
!2299 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !2298, line: 23, size: 128, elements: !2300)
!2300 = !{!2301}
!2301 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !2299, file: !2298, line: 24, baseType: !2302, size: 128)
!2302 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2303, size: 128, elements: !1616)
!2303 = !DIDerivedType(tag: DW_TAG_typedef, name: "__u8", file: !679, line: 21, baseType: !440)
!2304 = !DIDerivedType(tag: DW_TAG_member, name: "s_fs_info", scope: !782, file: !36, line: 1379, baseType: !363, size: 32, offset: 5184)
!2305 = !DIDerivedType(tag: DW_TAG_member, name: "s_max_links", scope: !782, file: !36, line: 1380, baseType: !7, size: 32, offset: 5216)
!2306 = !DIDerivedType(tag: DW_TAG_member, name: "s_mode", scope: !782, file: !36, line: 1381, baseType: !2307, size: 32, offset: 5248)
!2307 = !DIDerivedType(tag: DW_TAG_typedef, name: "fmode_t", file: !213, line: 159, baseType: !7)
!2308 = !DIDerivedType(tag: DW_TAG_member, name: "s_time_gran", scope: !782, file: !36, line: 1385, baseType: !261, size: 32, offset: 5280)
!2309 = !DIDerivedType(tag: DW_TAG_member, name: "s_vfs_rename_mutex", scope: !782, file: !36, line: 1391, baseType: !500, size: 160, offset: 5312)
!2310 = !DIDerivedType(tag: DW_TAG_member, name: "s_subtype", scope: !782, file: !36, line: 1397, baseType: !296, size: 32, offset: 5472)
!2311 = !DIDerivedType(tag: DW_TAG_member, name: "s_d_op", scope: !782, file: !36, line: 1399, baseType: !2312, size: 32, offset: 5504)
!2312 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2313, size: 32)
!2313 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2314)
!2314 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dentry_operations", file: !558, line: 136, size: 512, align: 512, elements: !2315)
!2315 = !{!2316, !2320, !2321, !2328, !2334, !2338, !2342, !2346, !2347, !2351, !2355, !2360, !2364}
!2316 = !DIDerivedType(tag: DW_TAG_member, name: "d_revalidate", scope: !2314, file: !558, line: 137, baseType: !2317, size: 32)
!2317 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2318, size: 32)
!2318 = !DISubroutineType(types: !2319)
!2319 = !{!206, !560, !7}
!2320 = !DIDerivedType(tag: DW_TAG_member, name: "d_weak_revalidate", scope: !2314, file: !558, line: 138, baseType: !2317, size: 32, offset: 32)
!2321 = !DIDerivedType(tag: DW_TAG_member, name: "d_hash", scope: !2314, file: !558, line: 139, baseType: !2322, size: 32, offset: 64)
!2322 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2323, size: 32)
!2323 = !DISubroutineType(types: !2324)
!2324 = !{!206, !2325, !2327}
!2325 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2326, size: 32)
!2326 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !561)
!2327 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !580, size: 32)
!2328 = !DIDerivedType(tag: DW_TAG_member, name: "d_compare", scope: !2314, file: !558, line: 140, baseType: !2329, size: 32, offset: 96)
!2329 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2330, size: 32)
!2330 = !DISubroutineType(types: !2331)
!2331 = !{!206, !2325, !7, !231, !2332}
!2332 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2333, size: 32)
!2333 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !580)
!2334 = !DIDerivedType(tag: DW_TAG_member, name: "d_delete", scope: !2314, file: !558, line: 142, baseType: !2335, size: 32, offset: 128)
!2335 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2336, size: 32)
!2336 = !DISubroutineType(types: !2337)
!2337 = !{!206, !2325}
!2338 = !DIDerivedType(tag: DW_TAG_member, name: "d_init", scope: !2314, file: !558, line: 143, baseType: !2339, size: 32, offset: 160)
!2339 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2340, size: 32)
!2340 = !DISubroutineType(types: !2341)
!2341 = !{!206, !560}
!2342 = !DIDerivedType(tag: DW_TAG_member, name: "d_release", scope: !2314, file: !558, line: 144, baseType: !2343, size: 32, offset: 192)
!2343 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2344, size: 32)
!2344 = !DISubroutineType(types: !2345)
!2345 = !{null, !560}
!2346 = !DIDerivedType(tag: DW_TAG_member, name: "d_prune", scope: !2314, file: !558, line: 145, baseType: !2343, size: 32, offset: 224)
!2347 = !DIDerivedType(tag: DW_TAG_member, name: "d_iput", scope: !2314, file: !558, line: 146, baseType: !2348, size: 32, offset: 256)
!2348 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2349, size: 32)
!2349 = !DISubroutineType(types: !2350)
!2350 = !{null, !560, !595}
!2351 = !DIDerivedType(tag: DW_TAG_member, name: "d_dname", scope: !2314, file: !558, line: 147, baseType: !2352, size: 32, offset: 288)
!2352 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2353, size: 32)
!2353 = !DISubroutineType(types: !2354)
!2354 = !{!296, !560, !296, !206}
!2355 = !DIDerivedType(tag: DW_TAG_member, name: "d_automount", scope: !2314, file: !558, line: 148, baseType: !2356, size: 32, offset: 320)
!2356 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2357, size: 32)
!2357 = !DISubroutineType(types: !2358)
!2358 = !{!556, !2359}
!2359 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !552, size: 32)
!2360 = !DIDerivedType(tag: DW_TAG_member, name: "d_manage", scope: !2314, file: !558, line: 149, baseType: !2361, size: 32, offset: 352)
!2361 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2362, size: 32)
!2362 = !DISubroutineType(types: !2363)
!2363 = !{!206, !713, !357}
!2364 = !DIDerivedType(tag: DW_TAG_member, name: "d_real", scope: !2314, file: !558, line: 150, baseType: !2365, size: 32, offset: 384)
!2365 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2366, size: 32)
!2366 = !DISubroutineType(types: !2367)
!2367 = !{!560, !560, !2368, !7, !7}
!2368 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2369, size: 32)
!2369 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !596)
!2370 = !DIDerivedType(tag: DW_TAG_member, name: "cleancache_poolid", scope: !782, file: !36, line: 1404, baseType: !206, size: 32, offset: 5536)
!2371 = !DIDerivedType(tag: DW_TAG_member, name: "s_shrink", scope: !782, file: !36, line: 1406, baseType: !2372, size: 256, offset: 5568)
!2372 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "shrinker", file: !2030, line: 57, size: 256, elements: !2373)
!2373 = !{!2374, !2379, !2380, !2381, !2382, !2383, !2384}
!2374 = !DIDerivedType(tag: DW_TAG_member, name: "count_objects", scope: !2372, file: !2030, line: 58, baseType: !2375, size: 32)
!2375 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2376, size: 32)
!2376 = !DISubroutineType(types: !2377)
!2377 = !{!402, !2378, !2028}
!2378 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2372, size: 32)
!2379 = !DIDerivedType(tag: DW_TAG_member, name: "scan_objects", scope: !2372, file: !2030, line: 60, baseType: !2375, size: 32, offset: 32)
!2380 = !DIDerivedType(tag: DW_TAG_member, name: "seeks", scope: !2372, file: !2030, line: 63, baseType: !206, size: 32, offset: 64)
!2381 = !DIDerivedType(tag: DW_TAG_member, name: "batch", scope: !2372, file: !2030, line: 64, baseType: !703, size: 32, offset: 96)
!2382 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2372, file: !2030, line: 65, baseType: !402, size: 32, offset: 128)
!2383 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2372, file: !2030, line: 68, baseType: !212, size: 64, offset: 160)
!2384 = !DIDerivedType(tag: DW_TAG_member, name: "nr_deferred", scope: !2372, file: !2030, line: 70, baseType: !2385, size: 32, offset: 224)
!2385 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !504, size: 32)
!2386 = !DIDerivedType(tag: DW_TAG_member, name: "s_remove_count", scope: !782, file: !36, line: 1409, baseType: !504, size: 32, offset: 5824)
!2387 = !DIDerivedType(tag: DW_TAG_member, name: "s_readonly_remount", scope: !782, file: !36, line: 1412, baseType: !206, size: 32, offset: 5856)
!2388 = !DIDerivedType(tag: DW_TAG_member, name: "s_dio_done_wq", scope: !782, file: !36, line: 1415, baseType: !2389, size: 32, offset: 5888)
!2389 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2390, size: 32)
!2390 = !DICompositeType(tag: DW_TAG_structure_type, name: "workqueue_struct", file: !128, line: 17, flags: DIFlagFwdDecl)
!2391 = !DIDerivedType(tag: DW_TAG_member, name: "s_pins", scope: !782, file: !36, line: 1416, baseType: !806, size: 32, offset: 5920)
!2392 = !DIDerivedType(tag: DW_TAG_member, name: "s_user_ns", scope: !782, file: !36, line: 1423, baseType: !1307, size: 32, offset: 5952)
!2393 = !DIDerivedType(tag: DW_TAG_member, name: "s_dentry_lru", scope: !782, file: !36, line: 1429, baseType: !2394, size: 96, align: 512, offset: 6144)
!2394 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_lru", file: !2395, line: 51, size: 96, elements: !2396)
!2395 = !DIFile(filename: "./include/linux/list_lru.h", directory: "/home/swb/ldr-linux")
!2396 = !{!2397, !2415}
!2397 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !2394, file: !2395, line: 52, baseType: !2398, size: 32)
!2398 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2399, size: 32)
!2399 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_lru_node", file: !2395, line: 39, size: 512, align: 512, elements: !2400)
!2400 = !{!2401, !2402, !2407, !2414}
!2401 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !2399, file: !2395, line: 41, baseType: !242, size: 32)
!2402 = !DIDerivedType(tag: DW_TAG_member, name: "lru", scope: !2399, file: !2395, line: 43, baseType: !2403, size: 96, offset: 32)
!2403 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_lru_one", file: !2395, line: 28, size: 96, elements: !2404)
!2404 = !{!2405, !2406}
!2405 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2403, file: !2395, line: 29, baseType: !212, size: 64)
!2406 = !DIDerivedType(tag: DW_TAG_member, name: "nr_items", scope: !2403, file: !2395, line: 31, baseType: !703, size: 32, offset: 64)
!2407 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_lrus", scope: !2399, file: !2395, line: 46, baseType: !2408, size: 32, offset: 128)
!2408 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2409, size: 32)
!2409 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_lru_memcg", file: !2395, line: 34, elements: !2410)
!2410 = !{!2411}
!2411 = !DIDerivedType(tag: DW_TAG_member, name: "lru", scope: !2409, file: !2395, line: 36, baseType: !2412)
!2412 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2413, elements: !1609)
!2413 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2403, size: 32)
!2414 = !DIDerivedType(tag: DW_TAG_member, name: "nr_items", scope: !2399, file: !2395, line: 48, baseType: !703, size: 32, offset: 160)
!2415 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2394, file: !2395, line: 54, baseType: !212, size: 64, offset: 32)
!2416 = !DIDerivedType(tag: DW_TAG_member, name: "s_inode_lru", scope: !782, file: !36, line: 1430, baseType: !2394, size: 96, align: 512, offset: 6656)
!2417 = !DIDerivedType(tag: DW_TAG_member, name: "rcu", scope: !782, file: !36, line: 1431, baseType: !452, size: 64, align: 32, offset: 6752)
!2418 = !DIDerivedType(tag: DW_TAG_member, name: "destroy_work", scope: !782, file: !36, line: 1432, baseType: !1315, size: 128, offset: 6816)
!2419 = !DIDerivedType(tag: DW_TAG_member, name: "s_sync_lock", scope: !782, file: !36, line: 1434, baseType: !500, size: 160, offset: 6944)
!2420 = !DIDerivedType(tag: DW_TAG_member, name: "s_stack_depth", scope: !782, file: !36, line: 1439, baseType: !206, size: 32, offset: 7104)
!2421 = !DIDerivedType(tag: DW_TAG_member, name: "s_inode_list_lock", scope: !782, file: !36, line: 1442, baseType: !242, size: 32, align: 512, offset: 7168)
!2422 = !DIDerivedType(tag: DW_TAG_member, name: "s_inodes", scope: !782, file: !36, line: 1443, baseType: !212, size: 64, offset: 7200)
!2423 = !DIDerivedType(tag: DW_TAG_member, name: "s_inode_wblist_lock", scope: !782, file: !36, line: 1445, baseType: !242, size: 32, offset: 7264)
!2424 = !DIDerivedType(tag: DW_TAG_member, name: "s_inodes_wb", scope: !782, file: !36, line: 1446, baseType: !212, size: 64, offset: 7296)
!2425 = !DIDerivedType(tag: DW_TAG_member, name: "i_mapping", scope: !596, file: !36, line: 586, baseType: !955, size: 32, offset: 256)
!2426 = !DIDerivedType(tag: DW_TAG_member, name: "i_ino", scope: !596, file: !36, line: 593, baseType: !402, size: 32, offset: 288)
!2427 = !DIDerivedType(tag: DW_TAG_member, scope: !596, file: !36, line: 601, baseType: !2428, size: 32, offset: 320)
!2428 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !596, file: !36, line: 601, size: 32, elements: !2429)
!2429 = !{!2430, !2432}
!2430 = !DIDerivedType(tag: DW_TAG_member, name: "i_nlink", scope: !2428, file: !36, line: 602, baseType: !2431, size: 32)
!2431 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!2432 = !DIDerivedType(tag: DW_TAG_member, name: "__i_nlink", scope: !2428, file: !36, line: 603, baseType: !7, size: 32)
!2433 = !DIDerivedType(tag: DW_TAG_member, name: "i_rdev", scope: !596, file: !36, line: 605, baseType: !676, size: 32, offset: 352)
!2434 = !DIDerivedType(tag: DW_TAG_member, name: "i_size", scope: !596, file: !36, line: 606, baseType: !493, size: 64, offset: 384)
!2435 = !DIDerivedType(tag: DW_TAG_member, name: "i_atime", scope: !596, file: !36, line: 607, baseType: !697, size: 64, offset: 448)
!2436 = !DIDerivedType(tag: DW_TAG_member, name: "i_mtime", scope: !596, file: !36, line: 608, baseType: !697, size: 64, offset: 512)
!2437 = !DIDerivedType(tag: DW_TAG_member, name: "i_ctime", scope: !596, file: !36, line: 609, baseType: !697, size: 64, offset: 576)
!2438 = !DIDerivedType(tag: DW_TAG_member, name: "i_lock", scope: !596, file: !36, line: 610, baseType: !242, size: 32, offset: 640)
!2439 = !DIDerivedType(tag: DW_TAG_member, name: "i_bytes", scope: !596, file: !36, line: 611, baseType: !268, size: 16, offset: 672)
!2440 = !DIDerivedType(tag: DW_TAG_member, name: "i_blkbits", scope: !596, file: !36, line: 612, baseType: !7, size: 32, offset: 704)
!2441 = !DIDerivedType(tag: DW_TAG_member, name: "i_write_hint", scope: !596, file: !36, line: 613, baseType: !35, size: 32, offset: 736)
!2442 = !DIDerivedType(tag: DW_TAG_member, name: "i_blocks", scope: !596, file: !36, line: 614, baseType: !2158, size: 64, offset: 768)
!2443 = !DIDerivedType(tag: DW_TAG_member, name: "i_size_seqcount", scope: !596, file: !36, line: 617, baseType: !565, size: 32, offset: 832)
!2444 = !DIDerivedType(tag: DW_TAG_member, name: "i_state", scope: !596, file: !36, line: 621, baseType: !402, size: 32, offset: 864)
!2445 = !DIDerivedType(tag: DW_TAG_member, name: "i_rwsem", scope: !596, file: !36, line: 622, baseType: !968, size: 192, offset: 896)
!2446 = !DIDerivedType(tag: DW_TAG_member, name: "dirtied_when", scope: !596, file: !36, line: 624, baseType: !402, size: 32, offset: 1088)
!2447 = !DIDerivedType(tag: DW_TAG_member, name: "dirtied_time_when", scope: !596, file: !36, line: 625, baseType: !402, size: 32, offset: 1120)
!2448 = !DIDerivedType(tag: DW_TAG_member, name: "i_hash", scope: !596, file: !36, line: 627, baseType: !810, size: 64, offset: 1152)
!2449 = !DIDerivedType(tag: DW_TAG_member, name: "i_io_list", scope: !596, file: !36, line: 628, baseType: !212, size: 64, offset: 1216)
!2450 = !DIDerivedType(tag: DW_TAG_member, name: "i_lru", scope: !596, file: !36, line: 637, baseType: !212, size: 64, offset: 1280)
!2451 = !DIDerivedType(tag: DW_TAG_member, name: "i_sb_list", scope: !596, file: !36, line: 638, baseType: !212, size: 64, offset: 1344)
!2452 = !DIDerivedType(tag: DW_TAG_member, name: "i_wb_list", scope: !596, file: !36, line: 639, baseType: !212, size: 64, offset: 1408)
!2453 = !DIDerivedType(tag: DW_TAG_member, scope: !596, file: !36, line: 640, baseType: !2454, size: 64, offset: 1472)
!2454 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !596, file: !36, line: 640, size: 64, elements: !2455)
!2455 = !{!2456, !2457}
!2456 = !DIDerivedType(tag: DW_TAG_member, name: "i_dentry", scope: !2454, file: !36, line: 641, baseType: !806, size: 32)
!2457 = !DIDerivedType(tag: DW_TAG_member, name: "i_rcu", scope: !2454, file: !36, line: 642, baseType: !452, size: 64, align: 32)
!2458 = !DIDerivedType(tag: DW_TAG_member, name: "i_version", scope: !596, file: !36, line: 644, baseType: !497, size: 64, offset: 1536)
!2459 = !DIDerivedType(tag: DW_TAG_member, name: "i_count", scope: !596, file: !36, line: 645, baseType: !390, size: 32, offset: 1600)
!2460 = !DIDerivedType(tag: DW_TAG_member, name: "i_dio_count", scope: !596, file: !36, line: 646, baseType: !390, size: 32, offset: 1632)
!2461 = !DIDerivedType(tag: DW_TAG_member, name: "i_writecount", scope: !596, file: !36, line: 647, baseType: !390, size: 32, offset: 1664)
!2462 = !DIDerivedType(tag: DW_TAG_member, name: "i_fop", scope: !596, file: !36, line: 651, baseType: !2463, size: 32, offset: 1696)
!2463 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2464, size: 32)
!2464 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2465)
!2465 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_operations", file: !36, line: 1695, size: 960, elements: !2466)
!2466 = !{!2467, !2468, !2472, !2476, !2480, !2481, !2482, !2496, !2497, !2503, !2507, !2508, !2512, !2516, !2521, !2522, !2526, !2530, !2636, !2640, !2641, !2645, !2646, !2650, !2654, !2659, !2663, !2667, !2671, !2675}
!2467 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !2465, file: !36, line: 1696, baseType: !207, size: 32)
!2468 = !DIDerivedType(tag: DW_TAG_member, name: "llseek", scope: !2465, file: !36, line: 1697, baseType: !2469, size: 32, offset: 32)
!2469 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2470, size: 32)
!2470 = !DISubroutineType(types: !2471)
!2471 = !{!493, !708, !493, !206}
!2472 = !DIDerivedType(tag: DW_TAG_member, name: "read", scope: !2465, file: !36, line: 1698, baseType: !2473, size: 32, offset: 64)
!2473 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2474, size: 32)
!2474 = !DISubroutineType(types: !2475)
!2475 = !{!327, !708, !296, !340, !522}
!2476 = !DIDerivedType(tag: DW_TAG_member, name: "write", scope: !2465, file: !36, line: 1699, baseType: !2477, size: 32, offset: 96)
!2477 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2478, size: 32)
!2478 = !DISubroutineType(types: !2479)
!2479 = !{!327, !708, !231, !340, !522}
!2480 = !DIDerivedType(tag: DW_TAG_member, name: "read_iter", scope: !2465, file: !36, line: 1700, baseType: !1906, size: 32, offset: 128)
!2481 = !DIDerivedType(tag: DW_TAG_member, name: "write_iter", scope: !2465, file: !36, line: 1701, baseType: !1906, size: 32, offset: 160)
!2482 = !DIDerivedType(tag: DW_TAG_member, name: "iterate", scope: !2465, file: !36, line: 1702, baseType: !2483, size: 32, offset: 192)
!2483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2484, size: 32)
!2484 = !DISubroutineType(types: !2485)
!2485 = !{!206, !708, !2486}
!2486 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2487, size: 32)
!2487 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dir_context", file: !36, line: 1660, size: 128, elements: !2488)
!2488 = !{!2489, !2495}
!2489 = !DIDerivedType(tag: DW_TAG_member, name: "actor", scope: !2487, file: !36, line: 1661, baseType: !2490, size: 32)
!2490 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2491)
!2491 = !DIDerivedType(tag: DW_TAG_typedef, name: "filldir_t", file: !36, line: 1657, baseType: !2492)
!2492 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2493, size: 32)
!2493 = !DISubroutineType(types: !2494)
!2494 = !{!206, !2486, !231, !206, !493, !497, !7}
!2495 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2487, file: !36, line: 1662, baseType: !493, size: 64, offset: 64)
!2496 = !DIDerivedType(tag: DW_TAG_member, name: "iterate_shared", scope: !2465, file: !36, line: 1703, baseType: !2483, size: 32, offset: 224)
!2497 = !DIDerivedType(tag: DW_TAG_member, name: "poll", scope: !2465, file: !36, line: 1704, baseType: !2498, size: 32, offset: 256)
!2498 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2499, size: 32)
!2499 = !DISubroutineType(types: !2500)
!2500 = !{!7, !708, !2501}
!2501 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2502, size: 32)
!2502 = !DICompositeType(tag: DW_TAG_structure_type, name: "poll_table_struct", file: !36, line: 51, flags: DIFlagFwdDecl)
!2503 = !DIDerivedType(tag: DW_TAG_member, name: "unlocked_ioctl", scope: !2465, file: !36, line: 1705, baseType: !2504, size: 32, offset: 288)
!2504 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2505, size: 32)
!2505 = !DISubroutineType(types: !2506)
!2506 = !{!703, !708, !7, !402}
!2507 = !DIDerivedType(tag: DW_TAG_member, name: "compat_ioctl", scope: !2465, file: !36, line: 1706, baseType: !2504, size: 32, offset: 320)
!2508 = !DIDerivedType(tag: DW_TAG_member, name: "mmap", scope: !2465, file: !36, line: 1707, baseType: !2509, size: 32, offset: 352)
!2509 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2510, size: 32)
!2510 = !DISubroutineType(types: !2511)
!2511 = !{!206, !708, !1170}
!2512 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !2465, file: !36, line: 1708, baseType: !2513, size: 32, offset: 384)
!2513 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2514, size: 32)
!2514 = !DISubroutineType(types: !2515)
!2515 = !{!206, !595, !708}
!2516 = !DIDerivedType(tag: DW_TAG_member, name: "flush", scope: !2465, file: !36, line: 1709, baseType: !2517, size: 32, offset: 416)
!2517 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2518, size: 32)
!2518 = !DISubroutineType(types: !2519)
!2519 = !{!206, !708, !2520}
!2520 = !DIDerivedType(tag: DW_TAG_typedef, name: "fl_owner_t", file: !36, line: 943, baseType: !363)
!2521 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !2465, file: !36, line: 1710, baseType: !2513, size: 32, offset: 448)
!2522 = !DIDerivedType(tag: DW_TAG_member, name: "fsync", scope: !2465, file: !36, line: 1711, baseType: !2523, size: 32, offset: 480)
!2523 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2524, size: 32)
!2524 = !DISubroutineType(types: !2525)
!2525 = !{!206, !708, !493, !493, !206}
!2526 = !DIDerivedType(tag: DW_TAG_member, name: "fasync", scope: !2465, file: !36, line: 1712, baseType: !2527, size: 32, offset: 512)
!2527 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2528, size: 32)
!2528 = !DISubroutineType(types: !2529)
!2529 = !{!206, !206, !708, !206}
!2530 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !2465, file: !36, line: 1713, baseType: !2531, size: 32, offset: 544)
!2531 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2532, size: 32)
!2532 = !DISubroutineType(types: !2533)
!2533 = !{!206, !708, !206, !2534}
!2534 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2535, size: 32)
!2535 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_lock", file: !36, line: 999, size: 960, elements: !2536)
!2536 = !{!2537, !2538, !2539, !2540, !2541, !2542, !2543, !2544, !2545, !2546, !2547, !2548, !2549, !2550, !2560, !2561, !2562, !2575, !2613}
!2537 = !DIDerivedType(tag: DW_TAG_member, name: "fl_next", scope: !2535, file: !36, line: 1000, baseType: !2534, size: 32)
!2538 = !DIDerivedType(tag: DW_TAG_member, name: "fl_list", scope: !2535, file: !36, line: 1001, baseType: !212, size: 64, offset: 32)
!2539 = !DIDerivedType(tag: DW_TAG_member, name: "fl_link", scope: !2535, file: !36, line: 1002, baseType: !810, size: 64, offset: 96)
!2540 = !DIDerivedType(tag: DW_TAG_member, name: "fl_block", scope: !2535, file: !36, line: 1003, baseType: !212, size: 64, offset: 160)
!2541 = !DIDerivedType(tag: DW_TAG_member, name: "fl_owner", scope: !2535, file: !36, line: 1004, baseType: !2520, size: 32, offset: 224)
!2542 = !DIDerivedType(tag: DW_TAG_member, name: "fl_flags", scope: !2535, file: !36, line: 1005, baseType: !7, size: 32, offset: 256)
!2543 = !DIDerivedType(tag: DW_TAG_member, name: "fl_type", scope: !2535, file: !36, line: 1006, baseType: !440, size: 8, offset: 288)
!2544 = !DIDerivedType(tag: DW_TAG_member, name: "fl_pid", scope: !2535, file: !36, line: 1007, baseType: !7, size: 32, offset: 320)
!2545 = !DIDerivedType(tag: DW_TAG_member, name: "fl_link_cpu", scope: !2535, file: !36, line: 1008, baseType: !206, size: 32, offset: 352)
!2546 = !DIDerivedType(tag: DW_TAG_member, name: "fl_wait", scope: !2535, file: !36, line: 1009, baseType: !1294, size: 96, offset: 384)
!2547 = !DIDerivedType(tag: DW_TAG_member, name: "fl_file", scope: !2535, file: !36, line: 1010, baseType: !708, size: 32, offset: 480)
!2548 = !DIDerivedType(tag: DW_TAG_member, name: "fl_start", scope: !2535, file: !36, line: 1011, baseType: !493, size: 64, offset: 512)
!2549 = !DIDerivedType(tag: DW_TAG_member, name: "fl_end", scope: !2535, file: !36, line: 1012, baseType: !493, size: 64, offset: 576)
!2550 = !DIDerivedType(tag: DW_TAG_member, name: "fl_fasync", scope: !2535, file: !36, line: 1014, baseType: !2551, size: 32, offset: 640)
!2551 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2552, size: 32)
!2552 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fasync_struct", file: !36, line: 1249, size: 224, elements: !2553)
!2553 = !{!2554, !2555, !2556, !2557, !2558, !2559}
!2554 = !DIDerivedType(tag: DW_TAG_member, name: "fa_lock", scope: !2552, file: !36, line: 1250, baseType: !242, size: 32)
!2555 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !2552, file: !36, line: 1251, baseType: !206, size: 32, offset: 32)
!2556 = !DIDerivedType(tag: DW_TAG_member, name: "fa_fd", scope: !2552, file: !36, line: 1252, baseType: !206, size: 32, offset: 64)
!2557 = !DIDerivedType(tag: DW_TAG_member, name: "fa_next", scope: !2552, file: !36, line: 1253, baseType: !2551, size: 32, offset: 96)
!2558 = !DIDerivedType(tag: DW_TAG_member, name: "fa_file", scope: !2552, file: !36, line: 1254, baseType: !708, size: 32, offset: 128)
!2559 = !DIDerivedType(tag: DW_TAG_member, name: "fa_rcu", scope: !2552, file: !36, line: 1255, baseType: !452, size: 64, align: 32, offset: 160)
!2560 = !DIDerivedType(tag: DW_TAG_member, name: "fl_break_time", scope: !2535, file: !36, line: 1016, baseType: !402, size: 32, offset: 672)
!2561 = !DIDerivedType(tag: DW_TAG_member, name: "fl_downgrade_time", scope: !2535, file: !36, line: 1017, baseType: !402, size: 32, offset: 704)
!2562 = !DIDerivedType(tag: DW_TAG_member, name: "fl_ops", scope: !2535, file: !36, line: 1019, baseType: !2563, size: 32, offset: 736)
!2563 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2564, size: 32)
!2564 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2565)
!2565 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_lock_operations", file: !36, line: 947, size: 64, elements: !2566)
!2566 = !{!2567, !2571}
!2567 = !DIDerivedType(tag: DW_TAG_member, name: "fl_copy_lock", scope: !2565, file: !36, line: 948, baseType: !2568, size: 32)
!2568 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2569, size: 32)
!2569 = !DISubroutineType(types: !2570)
!2570 = !{null, !2534, !2534}
!2571 = !DIDerivedType(tag: DW_TAG_member, name: "fl_release_private", scope: !2565, file: !36, line: 949, baseType: !2572, size: 32, offset: 32)
!2572 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2573, size: 32)
!2573 = !DISubroutineType(types: !2574)
!2574 = !{null, !2534}
!2575 = !DIDerivedType(tag: DW_TAG_member, name: "fl_lmops", scope: !2535, file: !36, line: 1020, baseType: !2576, size: 32, offset: 768)
!2576 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2577, size: 32)
!2577 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2578)
!2578 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "lock_manager_operations", file: !36, line: 952, size: 288, elements: !2579)
!2579 = !{!2580, !2584, !2588, !2592, !2596, !2597, !2601, !2605, !2609}
!2580 = !DIDerivedType(tag: DW_TAG_member, name: "lm_compare_owner", scope: !2578, file: !36, line: 953, baseType: !2581, size: 32)
!2581 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2582, size: 32)
!2582 = !DISubroutineType(types: !2583)
!2583 = !{!206, !2534, !2534}
!2584 = !DIDerivedType(tag: DW_TAG_member, name: "lm_owner_key", scope: !2578, file: !36, line: 954, baseType: !2585, size: 32, offset: 32)
!2585 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2586, size: 32)
!2586 = !DISubroutineType(types: !2587)
!2587 = !{!402, !2534}
!2588 = !DIDerivedType(tag: DW_TAG_member, name: "lm_get_owner", scope: !2578, file: !36, line: 955, baseType: !2589, size: 32, offset: 64)
!2589 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2590, size: 32)
!2590 = !DISubroutineType(types: !2591)
!2591 = !{!2520, !2520}
!2592 = !DIDerivedType(tag: DW_TAG_member, name: "lm_put_owner", scope: !2578, file: !36, line: 956, baseType: !2593, size: 32, offset: 96)
!2593 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2594, size: 32)
!2594 = !DISubroutineType(types: !2595)
!2595 = !{null, !2520}
!2596 = !DIDerivedType(tag: DW_TAG_member, name: "lm_notify", scope: !2578, file: !36, line: 957, baseType: !2572, size: 32, offset: 128)
!2597 = !DIDerivedType(tag: DW_TAG_member, name: "lm_grant", scope: !2578, file: !36, line: 958, baseType: !2598, size: 32, offset: 160)
!2598 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2599, size: 32)
!2599 = !DISubroutineType(types: !2600)
!2600 = !{!206, !2534, !206}
!2601 = !DIDerivedType(tag: DW_TAG_member, name: "lm_break", scope: !2578, file: !36, line: 959, baseType: !2602, size: 32, offset: 192)
!2602 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2603, size: 32)
!2603 = !DISubroutineType(types: !2604)
!2604 = !{!357, !2534}
!2605 = !DIDerivedType(tag: DW_TAG_member, name: "lm_change", scope: !2578, file: !36, line: 960, baseType: !2606, size: 32, offset: 224)
!2606 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2607, size: 32)
!2607 = !DISubroutineType(types: !2608)
!2608 = !{!206, !2534, !206, !216}
!2609 = !DIDerivedType(tag: DW_TAG_member, name: "lm_setup", scope: !2578, file: !36, line: 961, baseType: !2610, size: 32, offset: 256)
!2610 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2611, size: 32)
!2611 = !DISubroutineType(types: !2612)
!2612 = !{null, !2534, !1883}
!2613 = !DIDerivedType(tag: DW_TAG_member, name: "fl_u", scope: !2535, file: !36, line: 1028, baseType: !2614, size: 128, offset: 800)
!2614 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !2535, file: !36, line: 1021, size: 128, elements: !2615)
!2615 = !{!2616, !2625, !2631}
!2616 = !DIDerivedType(tag: DW_TAG_member, name: "nfs_fl", scope: !2614, file: !36, line: 1022, baseType: !2617, size: 128)
!2617 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "nfs_lock_info", file: !2618, line: 10, size: 128, elements: !2619)
!2618 = !DIFile(filename: "./include/linux/nfs_fs_i.h", directory: "/home/swb/ldr-linux")
!2619 = !{!2620, !2621, !2624}
!2620 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !2617, file: !2618, line: 11, baseType: !261, size: 32)
!2621 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !2617, file: !2618, line: 12, baseType: !2622, size: 32, offset: 32)
!2622 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2623, size: 32)
!2623 = !DICompositeType(tag: DW_TAG_structure_type, name: "nlm_lockowner", file: !2618, line: 5, flags: DIFlagFwdDecl)
!2624 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2617, file: !2618, line: 13, baseType: !212, size: 64, offset: 64)
!2625 = !DIDerivedType(tag: DW_TAG_member, name: "nfs4_fl", scope: !2614, file: !36, line: 1023, baseType: !2626, size: 32)
!2626 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "nfs4_lock_info", file: !2618, line: 17, size: 32, elements: !2627)
!2627 = !{!2628}
!2628 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !2626, file: !2618, line: 18, baseType: !2629, size: 32)
!2629 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2630, size: 32)
!2630 = !DICompositeType(tag: DW_TAG_structure_type, name: "nfs4_lock_state", file: !2618, line: 16, flags: DIFlagFwdDecl)
!2631 = !DIDerivedType(tag: DW_TAG_member, name: "afs", scope: !2614, file: !36, line: 1027, baseType: !2632, size: 96)
!2632 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !2614, file: !36, line: 1024, size: 96, elements: !2633)
!2633 = !{!2634, !2635}
!2634 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !2632, file: !36, line: 1025, baseType: !212, size: 64)
!2635 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !2632, file: !36, line: 1026, baseType: !206, size: 32, offset: 64)
!2636 = !DIDerivedType(tag: DW_TAG_member, name: "sendpage", scope: !2465, file: !36, line: 1714, baseType: !2637, size: 32, offset: 576)
!2637 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2638, size: 32)
!2638 = !DISubroutineType(types: !2639)
!2639 = !{!327, !708, !946, !206, !340, !522, !206}
!2640 = !DIDerivedType(tag: DW_TAG_member, name: "get_unmapped_area", scope: !2465, file: !36, line: 1715, baseType: !1207, size: 32, offset: 608)
!2641 = !DIDerivedType(tag: DW_TAG_member, name: "check_flags", scope: !2465, file: !36, line: 1716, baseType: !2642, size: 32, offset: 640)
!2642 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2643, size: 32)
!2643 = !DISubroutineType(types: !2644)
!2644 = !{!206, !206}
!2645 = !DIDerivedType(tag: DW_TAG_member, name: "flock", scope: !2465, file: !36, line: 1717, baseType: !2531, size: 32, offset: 672)
!2646 = !DIDerivedType(tag: DW_TAG_member, name: "splice_write", scope: !2465, file: !36, line: 1718, baseType: !2647, size: 32, offset: 704)
!2647 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2648, size: 32)
!2648 = !DISubroutineType(types: !2649)
!2649 = !{!327, !1812, !708, !522, !340, !7}
!2650 = !DIDerivedType(tag: DW_TAG_member, name: "splice_read", scope: !2465, file: !36, line: 1719, baseType: !2651, size: 32, offset: 736)
!2651 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2652, size: 32)
!2652 = !DISubroutineType(types: !2653)
!2653 = !{!327, !708, !522, !1812, !340, !7}
!2654 = !DIDerivedType(tag: DW_TAG_member, name: "setlease", scope: !2465, file: !36, line: 1720, baseType: !2655, size: 32, offset: 768)
!2655 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2656, size: 32)
!2656 = !DISubroutineType(types: !2657)
!2657 = !{!206, !708, !703, !2658, !1883}
!2658 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2534, size: 32)
!2659 = !DIDerivedType(tag: DW_TAG_member, name: "fallocate", scope: !2465, file: !36, line: 1721, baseType: !2660, size: 32, offset: 800)
!2660 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2661, size: 32)
!2661 = !DISubroutineType(types: !2662)
!2662 = !{!703, !708, !206, !493, !493}
!2663 = !DIDerivedType(tag: DW_TAG_member, name: "show_fdinfo", scope: !2465, file: !36, line: 1723, baseType: !2664, size: 32, offset: 832)
!2664 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2665, size: 32)
!2665 = !DISubroutineType(types: !2666)
!2666 = !{null, !483, !708}
!2667 = !DIDerivedType(tag: DW_TAG_member, name: "copy_file_range", scope: !2465, file: !36, line: 1727, baseType: !2668, size: 32, offset: 864)
!2668 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2669, size: 32)
!2669 = !DISubroutineType(types: !2670)
!2670 = !{!327, !708, !493, !708, !493, !340, !7}
!2671 = !DIDerivedType(tag: DW_TAG_member, name: "clone_file_range", scope: !2465, file: !36, line: 1729, baseType: !2672, size: 32, offset: 896)
!2672 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2673, size: 32)
!2673 = !DISubroutineType(types: !2674)
!2674 = !{!206, !708, !493, !708, !493, !497}
!2675 = !DIDerivedType(tag: DW_TAG_member, name: "dedupe_file_range", scope: !2465, file: !36, line: 1731, baseType: !2676, size: 32, offset: 928)
!2676 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2677, size: 32)
!2677 = !DISubroutineType(types: !2678)
!2678 = !{!327, !708, !497, !497, !708, !497}
!2679 = !DIDerivedType(tag: DW_TAG_member, name: "i_flctx", scope: !596, file: !36, line: 652, baseType: !2680, size: 32, offset: 1728)
!2680 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2681, size: 32)
!2681 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_lock_context", file: !36, line: 1031, size: 224, elements: !2682)
!2682 = !{!2683, !2684, !2685, !2686}
!2683 = !DIDerivedType(tag: DW_TAG_member, name: "flc_lock", scope: !2681, file: !36, line: 1032, baseType: !242, size: 32)
!2684 = !DIDerivedType(tag: DW_TAG_member, name: "flc_flock", scope: !2681, file: !36, line: 1033, baseType: !212, size: 64, offset: 32)
!2685 = !DIDerivedType(tag: DW_TAG_member, name: "flc_posix", scope: !2681, file: !36, line: 1034, baseType: !212, size: 64, offset: 96)
!2686 = !DIDerivedType(tag: DW_TAG_member, name: "flc_lease", scope: !2681, file: !36, line: 1035, baseType: !212, size: 64, offset: 160)
!2687 = !DIDerivedType(tag: DW_TAG_member, name: "i_data", scope: !596, file: !36, line: 653, baseType: !956, size: 768, align: 32, offset: 1760)
!2688 = !DIDerivedType(tag: DW_TAG_member, name: "i_devices", scope: !596, file: !36, line: 654, baseType: !212, size: 64, offset: 2528)
!2689 = !DIDerivedType(tag: DW_TAG_member, scope: !596, file: !36, line: 655, baseType: !2690, size: 32, offset: 2592)
!2690 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !596, file: !36, line: 655, size: 32, elements: !2691)
!2691 = !{!2692, !2693, !2694, !2697, !2698}
!2692 = !DIDerivedType(tag: DW_TAG_member, name: "i_pipe", scope: !2690, file: !36, line: 656, baseType: !1812, size: 32)
!2693 = !DIDerivedType(tag: DW_TAG_member, name: "i_bdev", scope: !2690, file: !36, line: 657, baseType: !2187, size: 32)
!2694 = !DIDerivedType(tag: DW_TAG_member, name: "i_cdev", scope: !2690, file: !36, line: 658, baseType: !2695, size: 32)
!2695 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2696, size: 32)
!2696 = !DICompositeType(tag: DW_TAG_structure_type, name: "cdev", file: !36, line: 658, flags: DIFlagFwdDecl)
!2697 = !DIDerivedType(tag: DW_TAG_member, name: "i_link", scope: !2690, file: !36, line: 659, baseType: !296, size: 32)
!2698 = !DIDerivedType(tag: DW_TAG_member, name: "i_dir_seq", scope: !2690, file: !36, line: 660, baseType: !7, size: 32)
!2699 = !DIDerivedType(tag: DW_TAG_member, name: "i_generation", scope: !596, file: !36, line: 663, baseType: !678, size: 32, offset: 2624)
!2700 = !DIDerivedType(tag: DW_TAG_member, name: "i_fsnotify_mask", scope: !596, file: !36, line: 666, baseType: !678, size: 32, offset: 2656)
!2701 = !DIDerivedType(tag: DW_TAG_member, name: "i_fsnotify_marks", scope: !596, file: !36, line: 667, baseType: !2702, size: 32, offset: 2688)
!2702 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2703, size: 32)
!2703 = !DICompositeType(tag: DW_TAG_structure_type, name: "fsnotify_mark_connector", file: !36, line: 565, flags: DIFlagFwdDecl)
!2704 = !DIDerivedType(tag: DW_TAG_member, name: "i_private", scope: !596, file: !36, line: 674, baseType: !363, size: 32, offset: 2720)
!2705 = !DIDerivedType(tag: DW_TAG_member, name: "d_iname", scope: !561, file: !558, line: 99, baseType: !2706, size: 288, offset: 352)
!2706 = !DICompositeType(tag: DW_TAG_array_type, baseType: !440, size: 288, elements: !2707)
!2707 = !{!2708}
!2708 = !DISubrange(count: 36)
!2709 = !DIDerivedType(tag: DW_TAG_member, name: "d_lockref", scope: !561, file: !558, line: 102, baseType: !2710, size: 64, offset: 640)
!2710 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "lockref", file: !2711, line: 25, size: 64, elements: !2712)
!2711 = !DIFile(filename: "./include/linux/lockref.h", directory: "/home/swb/ldr-linux")
!2712 = !{!2713}
!2713 = !DIDerivedType(tag: DW_TAG_member, scope: !2710, file: !2711, line: 26, baseType: !2714, size: 64)
!2714 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !2710, file: !2711, line: 26, size: 64, elements: !2715)
!2715 = !{!2716, !2717}
!2716 = !DIDerivedType(tag: DW_TAG_member, name: "lock_count", scope: !2714, file: !2711, line: 28, baseType: !757, size: 64, align: 64)
!2717 = !DIDerivedType(tag: DW_TAG_member, scope: !2714, file: !2711, line: 30, baseType: !2718, size: 64)
!2718 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !2714, file: !2711, line: 30, size: 64, elements: !2719)
!2719 = !{!2720, !2721}
!2720 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !2718, file: !2711, line: 31, baseType: !242, size: 32)
!2721 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !2718, file: !2711, line: 32, baseType: !206, size: 32, offset: 32)
!2722 = !DIDerivedType(tag: DW_TAG_member, name: "d_op", scope: !561, file: !558, line: 103, baseType: !2312, size: 32, offset: 704)
!2723 = !DIDerivedType(tag: DW_TAG_member, name: "d_sb", scope: !561, file: !558, line: 104, baseType: !781, size: 32, offset: 736)
!2724 = !DIDerivedType(tag: DW_TAG_member, name: "d_time", scope: !561, file: !558, line: 105, baseType: !402, size: 32, offset: 768)
!2725 = !DIDerivedType(tag: DW_TAG_member, name: "d_fsdata", scope: !561, file: !558, line: 106, baseType: !363, size: 32, offset: 800)
!2726 = !DIDerivedType(tag: DW_TAG_member, scope: !561, file: !558, line: 108, baseType: !2727, size: 64, offset: 832)
!2727 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !561, file: !558, line: 108, size: 64, elements: !2728)
!2728 = !{!2729, !2730}
!2729 = !DIDerivedType(tag: DW_TAG_member, name: "d_lru", scope: !2727, file: !558, line: 109, baseType: !212, size: 64)
!2730 = !DIDerivedType(tag: DW_TAG_member, name: "d_wait", scope: !2727, file: !558, line: 110, baseType: !2731, size: 32)
!2731 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1294, size: 32)
!2732 = !DIDerivedType(tag: DW_TAG_member, name: "d_child", scope: !561, file: !558, line: 112, baseType: !212, size: 64, offset: 896)
!2733 = !DIDerivedType(tag: DW_TAG_member, name: "d_subdirs", scope: !561, file: !558, line: 113, baseType: !212, size: 64, offset: 960)
!2734 = !DIDerivedType(tag: DW_TAG_member, name: "d_u", scope: !561, file: !558, line: 121, baseType: !2735, size: 64, offset: 1024)
!2735 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !561, file: !558, line: 117, size: 64, elements: !2736)
!2736 = !{!2737, !2738, !2739}
!2737 = !DIDerivedType(tag: DW_TAG_member, name: "d_alias", scope: !2735, file: !558, line: 118, baseType: !810, size: 64)
!2738 = !DIDerivedType(tag: DW_TAG_member, name: "d_in_lookup_hash", scope: !2735, file: !558, line: 119, baseType: !571, size: 64)
!2739 = !DIDerivedType(tag: DW_TAG_member, name: "d_rcu", scope: !2735, file: !558, line: 120, baseType: !452, size: 64, align: 32)
!2740 = !DIDerivedType(tag: DW_TAG_member, name: "f_inode", scope: !539, file: !36, line: 860, baseType: !595, size: 32, offset: 128)
!2741 = !DIDerivedType(tag: DW_TAG_member, name: "f_op", scope: !539, file: !36, line: 861, baseType: !2463, size: 32, offset: 160)
!2742 = !DIDerivedType(tag: DW_TAG_member, name: "f_lock", scope: !539, file: !36, line: 867, baseType: !242, size: 32, offset: 192)
!2743 = !DIDerivedType(tag: DW_TAG_member, name: "f_write_hint", scope: !539, file: !36, line: 868, baseType: !35, size: 32, offset: 224)
!2744 = !DIDerivedType(tag: DW_TAG_member, name: "f_count", scope: !539, file: !36, line: 869, baseType: !504, size: 32, offset: 256)
!2745 = !DIDerivedType(tag: DW_TAG_member, name: "f_flags", scope: !539, file: !36, line: 870, baseType: !7, size: 32, offset: 288)
!2746 = !DIDerivedType(tag: DW_TAG_member, name: "f_mode", scope: !539, file: !36, line: 871, baseType: !2307, size: 32, offset: 320)
!2747 = !DIDerivedType(tag: DW_TAG_member, name: "f_pos_lock", scope: !539, file: !36, line: 872, baseType: !500, size: 160, offset: 352)
!2748 = !DIDerivedType(tag: DW_TAG_member, name: "f_pos", scope: !539, file: !36, line: 873, baseType: !493, size: 64, offset: 512)
!2749 = !DIDerivedType(tag: DW_TAG_member, name: "f_owner", scope: !539, file: !36, line: 874, baseType: !2750, size: 192, offset: 576)
!2750 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fown_struct", file: !36, line: 823, size: 192, elements: !2751)
!2751 = !{!2752, !2762, !2763, !2764, !2765, !2766}
!2752 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !2750, file: !36, line: 824, baseType: !2753, size: 32)
!2753 = !DIDerivedType(tag: DW_TAG_typedef, name: "rwlock_t", file: !2754, line: 23, baseType: !2755)
!2754 = !DIFile(filename: "./include/linux/rwlock_types.h", directory: "/home/swb/ldr-linux")
!2755 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !2754, line: 11, size: 32, elements: !2756)
!2756 = !{!2757}
!2757 = !DIDerivedType(tag: DW_TAG_member, name: "raw_lock", scope: !2755, file: !2754, line: 12, baseType: !2758, size: 32)
!2758 = !DIDerivedType(tag: DW_TAG_typedef, name: "arch_rwlock_t", file: !254, line: 30, baseType: !2759)
!2759 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !254, line: 28, size: 32, elements: !2760)
!2760 = !{!2761}
!2761 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !2759, file: !254, line: 29, baseType: !261, size: 32)
!2762 = !DIDerivedType(tag: DW_TAG_member, name: "pid", scope: !2750, file: !36, line: 825, baseType: !1412, size: 32, offset: 32)
!2763 = !DIDerivedType(tag: DW_TAG_member, name: "pid_type", scope: !2750, file: !36, line: 826, baseType: !57, size: 32, offset: 64)
!2764 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !2750, file: !36, line: 827, baseType: !601, size: 32, offset: 96)
!2765 = !DIDerivedType(tag: DW_TAG_member, name: "euid", scope: !2750, file: !36, line: 827, baseType: !601, size: 32, offset: 128)
!2766 = !DIDerivedType(tag: DW_TAG_member, name: "signum", scope: !2750, file: !36, line: 828, baseType: !206, size: 32, offset: 160)
!2767 = !DIDerivedType(tag: DW_TAG_member, name: "f_cred", scope: !539, file: !36, line: 875, baseType: !1459, size: 32, offset: 768)
!2768 = !DIDerivedType(tag: DW_TAG_member, name: "f_ra", scope: !539, file: !36, line: 876, baseType: !2769, size: 256, offset: 832)
!2769 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_ra_state", file: !36, line: 834, size: 256, elements: !2770)
!2770 = !{!2771, !2772, !2773, !2774, !2775, !2776}
!2771 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !2769, file: !36, line: 835, baseType: !402, size: 32)
!2772 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !2769, file: !36, line: 836, baseType: !7, size: 32, offset: 32)
!2773 = !DIDerivedType(tag: DW_TAG_member, name: "async_size", scope: !2769, file: !36, line: 837, baseType: !7, size: 32, offset: 64)
!2774 = !DIDerivedType(tag: DW_TAG_member, name: "ra_pages", scope: !2769, file: !36, line: 840, baseType: !7, size: 32, offset: 96)
!2775 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_miss", scope: !2769, file: !36, line: 841, baseType: !7, size: 32, offset: 128)
!2776 = !DIDerivedType(tag: DW_TAG_member, name: "prev_pos", scope: !2769, file: !36, line: 842, baseType: !493, size: 64, offset: 192)
!2777 = !DIDerivedType(tag: DW_TAG_member, name: "f_version", scope: !539, file: !36, line: 878, baseType: !497, size: 64, offset: 1088)
!2778 = !DIDerivedType(tag: DW_TAG_member, name: "private_data", scope: !539, file: !36, line: 883, baseType: !363, size: 32, offset: 1152)
!2779 = !DIDerivedType(tag: DW_TAG_member, name: "f_ep_links", scope: !539, file: !36, line: 887, baseType: !212, size: 64, offset: 1184)
!2780 = !DIDerivedType(tag: DW_TAG_member, name: "f_tfile_llink", scope: !539, file: !36, line: 888, baseType: !212, size: 64, offset: 1248)
!2781 = !DIDerivedType(tag: DW_TAG_member, name: "f_mapping", scope: !539, file: !36, line: 890, baseType: !955, size: 32, offset: 1312)
!2782 = !DIDerivedType(tag: DW_TAG_member, name: "f_wb_err", scope: !539, file: !36, line: 891, baseType: !1965, size: 32, offset: 1344)
!2783 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !484, file: !485, line: 29, baseType: !363, size: 32, offset: 640)
!2784 = !DIDerivedType(tag: DW_TAG_member, name: "mkdir", scope: !472, file: !387, line: 172, baseType: !2785, size: 32, offset: 64)
!2785 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2786, size: 32)
!2786 = !DISubroutineType(types: !2787)
!2787 = !{!206, !385, !231, !335}
!2788 = !DIDerivedType(tag: DW_TAG_member, name: "rmdir", scope: !472, file: !387, line: 174, baseType: !2789, size: 32, offset: 96)
!2789 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2790, size: 32)
!2790 = !DISubroutineType(types: !2791)
!2791 = !{!206, !385}
!2792 = !DIDerivedType(tag: DW_TAG_member, name: "rename", scope: !472, file: !387, line: 175, baseType: !2793, size: 32, offset: 128)
!2793 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2794, size: 32)
!2794 = !DISubroutineType(types: !2795)
!2795 = !{!206, !385, !385, !231}
!2796 = !DIDerivedType(tag: DW_TAG_member, name: "show_path", scope: !472, file: !387, line: 177, baseType: !2797, size: 32, offset: 160)
!2797 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2798, size: 32)
!2798 = !DISubroutineType(types: !2799)
!2799 = !{!206, !483, !385, !420}
!2800 = !DIDerivedType(tag: DW_TAG_member, name: "supers", scope: !421, file: !387, line: 192, baseType: !212, size: 64, offset: 224)
!2801 = !DIDerivedType(tag: DW_TAG_member, name: "deactivate_waitq", scope: !421, file: !387, line: 194, baseType: !1294, size: 96, offset: 288)
!2802 = !DIDerivedType(tag: DW_TAG_member, name: "symlink", scope: !409, file: !387, line: 149, baseType: !2803, size: 32)
!2803 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_symlink", file: !387, line: 93, size: 32, elements: !2804)
!2804 = !{!2805}
!2805 = !DIDerivedType(tag: DW_TAG_member, name: "target_kn", scope: !2803, file: !387, line: 94, baseType: !385, size: 32)
!2806 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !409, file: !387, line: 150, baseType: !2807, size: 192)
!2807 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_attr", file: !387, line: 97, size: 192, elements: !2808)
!2808 = !{!2809, !2853, !2856, !2857}
!2809 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !2807, file: !387, line: 98, baseType: !2810, size: 32)
!2810 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2811, size: 32)
!2811 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2812)
!2812 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_ops", file: !387, line: 217, size: 352, elements: !2813)
!2813 = !{!2814, !2834, !2838, !2839, !2840, !2841, !2842, !2846, !2847, !2848, !2849}
!2814 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !2812, file: !387, line: 222, baseType: !2815, size: 32)
!2815 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2816, size: 32)
!2816 = !DISubroutineType(types: !2817)
!2817 = !{!206, !2818}
!2818 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2819, size: 32)
!2819 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_open_file", file: !387, line: 197, size: 672, elements: !2820)
!2820 = !{!2821, !2822, !2823, !2824, !2825, !2826, !2827, !2828, !2829, !2830, !2831, !2832, !2833}
!2821 = !DIDerivedType(tag: DW_TAG_member, name: "kn", scope: !2819, file: !387, line: 199, baseType: !385, size: 32)
!2822 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !2819, file: !387, line: 200, baseType: !708, size: 32, offset: 32)
!2823 = !DIDerivedType(tag: DW_TAG_member, name: "seq_file", scope: !2819, file: !387, line: 201, baseType: !483, size: 32, offset: 64)
!2824 = !DIDerivedType(tag: DW_TAG_member, name: "priv", scope: !2819, file: !387, line: 202, baseType: !363, size: 32, offset: 96)
!2825 = !DIDerivedType(tag: DW_TAG_member, name: "mutex", scope: !2819, file: !387, line: 205, baseType: !500, size: 160, offset: 128)
!2826 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc_mutex", scope: !2819, file: !387, line: 206, baseType: !500, size: 160, offset: 288)
!2827 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !2819, file: !387, line: 207, baseType: !206, size: 32, offset: 448)
!2828 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2819, file: !387, line: 208, baseType: !212, size: 64, offset: 480)
!2829 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc_buf", scope: !2819, file: !387, line: 209, baseType: !296, size: 32, offset: 544)
!2830 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_write_len", scope: !2819, file: !387, line: 211, baseType: !340, size: 32, offset: 576)
!2831 = !DIDerivedType(tag: DW_TAG_member, name: "mmapped", scope: !2819, file: !387, line: 212, baseType: !357, size: 1, offset: 608, flags: DIFlagBitField, extraData: i64 608)
!2832 = !DIDerivedType(tag: DW_TAG_member, name: "released", scope: !2819, file: !387, line: 213, baseType: !357, size: 1, offset: 609, flags: DIFlagBitField, extraData: i64 608)
!2833 = !DIDerivedType(tag: DW_TAG_member, name: "vm_ops", scope: !2819, file: !387, line: 214, baseType: !1195, size: 32, offset: 640)
!2834 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !2812, file: !387, line: 223, baseType: !2835, size: 32, offset: 32)
!2835 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2836, size: 32)
!2836 = !DISubroutineType(types: !2837)
!2837 = !{null, !2818}
!2838 = !DIDerivedType(tag: DW_TAG_member, name: "seq_show", scope: !2812, file: !387, line: 236, baseType: !532, size: 32, offset: 64)
!2839 = !DIDerivedType(tag: DW_TAG_member, name: "seq_start", scope: !2812, file: !387, line: 238, baseType: !519, size: 32, offset: 96)
!2840 = !DIDerivedType(tag: DW_TAG_member, name: "seq_next", scope: !2812, file: !387, line: 239, baseType: !528, size: 32, offset: 128)
!2841 = !DIDerivedType(tag: DW_TAG_member, name: "seq_stop", scope: !2812, file: !387, line: 240, baseType: !524, size: 32, offset: 160)
!2842 = !DIDerivedType(tag: DW_TAG_member, name: "read", scope: !2812, file: !387, line: 242, baseType: !2843, size: 32, offset: 192)
!2843 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2844, size: 32)
!2844 = !DISubroutineType(types: !2845)
!2845 = !{!327, !2818, !296, !340, !493}
!2846 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_write_len", scope: !2812, file: !387, line: 252, baseType: !340, size: 32, offset: 224)
!2847 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc", scope: !2812, file: !387, line: 259, baseType: !357, size: 8, offset: 256)
!2848 = !DIDerivedType(tag: DW_TAG_member, name: "write", scope: !2812, file: !387, line: 260, baseType: !2843, size: 32, offset: 288)
!2849 = !DIDerivedType(tag: DW_TAG_member, name: "mmap", scope: !2812, file: !387, line: 263, baseType: !2850, size: 32, offset: 320)
!2850 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2851, size: 32)
!2851 = !DISubroutineType(types: !2852)
!2852 = !{!206, !2818, !1170}
!2853 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !2807, file: !387, line: 99, baseType: !2854, size: 32, offset: 32)
!2854 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2855, size: 32)
!2855 = !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_open_node", file: !387, line: 28, flags: DIFlagFwdDecl)
!2856 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !2807, file: !387, line: 100, baseType: !493, size: 64, offset: 64)
!2857 = !DIDerivedType(tag: DW_TAG_member, name: "notify_next", scope: !2807, file: !387, line: 101, baseType: !385, size: 32, offset: 128)
!2858 = !DIDerivedType(tag: DW_TAG_member, name: "priv", scope: !386, file: !387, line: 153, baseType: !363, size: 32, offset: 512)
!2859 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !386, file: !387, line: 155, baseType: !2860, size: 64, offset: 576)
!2860 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "kernfs_node_id", file: !387, line: 105, size: 64, elements: !2861)
!2861 = !{!2862, !2867}
!2862 = !DIDerivedType(tag: DW_TAG_member, scope: !2860, file: !387, line: 106, baseType: !2863, size: 64)
!2863 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !2860, file: !387, line: 106, size: 64, elements: !2864)
!2864 = !{!2865, !2866}
!2865 = !DIDerivedType(tag: DW_TAG_member, name: "ino", scope: !2863, file: !387, line: 113, baseType: !261, size: 32)
!2866 = !DIDerivedType(tag: DW_TAG_member, name: "generation", scope: !2863, file: !387, line: 114, baseType: !261, size: 32, offset: 32)
!2867 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !2860, file: !387, line: 116, baseType: !497, size: 64)
!2868 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !386, file: !387, line: 156, baseType: !268, size: 16, offset: 640)
!2869 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !386, file: !387, line: 157, baseType: !335, size: 16, offset: 656)
!2870 = !DIDerivedType(tag: DW_TAG_member, name: "iattr", scope: !386, file: !387, line: 158, baseType: !2871, size: 32, offset: 672)
!2871 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2872, size: 32)
!2872 = !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_iattrs", file: !387, line: 29, flags: DIFlagFwdDecl)
!2873 = !DIDerivedType(tag: DW_TAG_member, name: "kref", scope: !227, file: !228, line: 72, baseType: !2874, size: 32, offset: 224)
!2874 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kref", file: !2875, line: 21, size: 32, elements: !2876)
!2875 = !DIFile(filename: "./include/linux/kref.h", directory: "/home/swb/ldr-linux")
!2876 = !{!2877}
!2877 = !DIDerivedType(tag: DW_TAG_member, name: "refcount", scope: !2874, file: !2875, line: 22, baseType: !1492, size: 32)
!2878 = !DIDerivedType(tag: DW_TAG_member, name: "state_initialized", scope: !227, file: !228, line: 76, baseType: !7, size: 1, offset: 256, flags: DIFlagBitField, extraData: i64 256)
!2879 = !DIDerivedType(tag: DW_TAG_member, name: "state_in_sysfs", scope: !227, file: !228, line: 77, baseType: !7, size: 1, offset: 257, flags: DIFlagBitField, extraData: i64 256)
!2880 = !DIDerivedType(tag: DW_TAG_member, name: "state_add_uevent_sent", scope: !227, file: !228, line: 78, baseType: !7, size: 1, offset: 258, flags: DIFlagBitField, extraData: i64 256)
!2881 = !DIDerivedType(tag: DW_TAG_member, name: "state_remove_uevent_sent", scope: !227, file: !228, line: 79, baseType: !7, size: 1, offset: 259, flags: DIFlagBitField, extraData: i64 256)
!2882 = !DIDerivedType(tag: DW_TAG_member, name: "uevent_suppress", scope: !227, file: !228, line: 80, baseType: !7, size: 1, offset: 260, flags: DIFlagBitField, extraData: i64 256)
!2883 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !224, file: !6, line: 44, baseType: !207, size: 32, offset: 288)
!2884 = !DIDerivedType(tag: DW_TAG_member, name: "drivers_dir", scope: !224, file: !6, line: 45, baseType: !235, size: 32, offset: 320)
!2885 = !DIDerivedType(tag: DW_TAG_member, name: "mp", scope: !224, file: !6, line: 46, baseType: !2886, size: 32, offset: 352)
!2886 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2887, size: 32)
!2887 = !DICompositeType(tag: DW_TAG_structure_type, name: "module_param_attrs", file: !6, line: 46, flags: DIFlagFwdDecl)
!2888 = !DIDerivedType(tag: DW_TAG_member, name: "kobj_completion", scope: !224, file: !6, line: 47, baseType: !1432, size: 32, offset: 384)
!2889 = !DIDerivedType(tag: DW_TAG_member, name: "modinfo_attrs", scope: !208, file: !6, line: 339, baseType: !2890, size: 32, offset: 992)
!2890 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2891, size: 32)
!2891 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_attribute", file: !6, line: 50, size: 224, elements: !2892)
!2892 = !{!2893, !2894, !2899, !2903, !2907, !2911}
!2893 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !2891, file: !6, line: 51, baseType: !331, size: 64)
!2894 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !2891, file: !6, line: 52, baseType: !2895, size: 32, offset: 64)
!2895 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2896, size: 32)
!2896 = !DISubroutineType(types: !2897)
!2897 = !{!327, !2890, !2898, !296}
!2898 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !224, size: 32)
!2899 = !DIDerivedType(tag: DW_TAG_member, name: "store", scope: !2891, file: !6, line: 54, baseType: !2900, size: 32, offset: 96)
!2900 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2901, size: 32)
!2901 = !DISubroutineType(types: !2902)
!2902 = !{!327, !2890, !2898, !231, !340}
!2903 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !2891, file: !6, line: 56, baseType: !2904, size: 32, offset: 128)
!2904 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2905, size: 32)
!2905 = !DISubroutineType(types: !2906)
!2906 = !{null, !207, !231}
!2907 = !DIDerivedType(tag: DW_TAG_member, name: "test", scope: !2891, file: !6, line: 57, baseType: !2908, size: 32, offset: 160)
!2908 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2909, size: 32)
!2909 = !DISubroutineType(types: !2910)
!2910 = !{!206, !207}
!2911 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !2891, file: !6, line: 58, baseType: !2912, size: 32, offset: 192)
!2912 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2913, size: 32)
!2913 = !DISubroutineType(types: !2914)
!2914 = !{null, !207}
!2915 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !208, file: !6, line: 340, baseType: !231, size: 32, offset: 1024)
!2916 = !DIDerivedType(tag: DW_TAG_member, name: "srcversion", scope: !208, file: !6, line: 341, baseType: !231, size: 32, offset: 1056)
!2917 = !DIDerivedType(tag: DW_TAG_member, name: "holders_dir", scope: !208, file: !6, line: 342, baseType: !235, size: 32, offset: 1088)
!2918 = !DIDerivedType(tag: DW_TAG_member, name: "syms", scope: !208, file: !6, line: 345, baseType: !2919, size: 32, offset: 1120)
!2919 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2920, size: 32)
!2920 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2921)
!2921 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_symbol", file: !2922, line: 27, size: 64, elements: !2923)
!2922 = !DIFile(filename: "./include/linux/export.h", directory: "/home/swb/ldr-linux")
!2923 = !{!2924, !2925}
!2924 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !2921, file: !2922, line: 29, baseType: !402, size: 32)
!2925 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !2921, file: !2922, line: 30, baseType: !231, size: 32, offset: 32)
!2926 = !DIDerivedType(tag: DW_TAG_member, name: "crcs", scope: !208, file: !6, line: 346, baseType: !2927, size: 32, offset: 1152)
!2927 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2928, size: 32)
!2928 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2929)
!2929 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !262, line: 22, baseType: !206)
!2930 = !DIDerivedType(tag: DW_TAG_member, name: "num_syms", scope: !208, file: !6, line: 347, baseType: !7, size: 32, offset: 1184)
!2931 = !DIDerivedType(tag: DW_TAG_member, name: "param_lock", scope: !208, file: !6, line: 351, baseType: !500, size: 160, offset: 1216)
!2932 = !DIDerivedType(tag: DW_TAG_member, name: "kp", scope: !208, file: !6, line: 353, baseType: !2933, size: 32, offset: 1376)
!2933 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2934, size: 32)
!2934 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_param", file: !2935, line: 71, size: 160, elements: !2936)
!2935 = !DIFile(filename: "./include/linux/moduleparam.h", directory: "/home/swb/ldr-linux")
!2936 = !{!2937, !2938, !2939, !2956, !2958, !2961, !2962}
!2937 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !2934, file: !2935, line: 72, baseType: !231, size: 32)
!2938 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !2934, file: !2935, line: 73, baseType: !207, size: 32, offset: 32)
!2939 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !2934, file: !2935, line: 74, baseType: !2940, size: 32, offset: 64)
!2940 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2941, size: 32)
!2941 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2942)
!2942 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_param_ops", file: !2935, line: 49, size: 128, elements: !2943)
!2943 = !{!2944, !2945, !2951, !2955}
!2944 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2942, file: !2935, line: 51, baseType: !7, size: 32)
!2945 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !2942, file: !2935, line: 53, baseType: !2946, size: 32, offset: 32)
!2946 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2947, size: 32)
!2947 = !DISubroutineType(types: !2948)
!2948 = !{!206, !231, !2949}
!2949 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2950, size: 32)
!2950 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2934)
!2951 = !DIDerivedType(tag: DW_TAG_member, name: "get", scope: !2942, file: !2935, line: 55, baseType: !2952, size: 32, offset: 64)
!2952 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2953, size: 32)
!2953 = !DISubroutineType(types: !2954)
!2954 = !{!206, !296, !2949}
!2955 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !2942, file: !2935, line: 57, baseType: !377, size: 32, offset: 96)
!2956 = !DIDerivedType(tag: DW_TAG_member, name: "perm", scope: !2934, file: !2935, line: 75, baseType: !2957, size: 16, offset: 96)
!2957 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !267)
!2958 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !2934, file: !2935, line: 76, baseType: !2959, size: 8, offset: 112)
!2959 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !262, line: 16, baseType: !2960)
!2960 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!2961 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2934, file: !2935, line: 77, baseType: !1119, size: 8, offset: 120)
!2962 = !DIDerivedType(tag: DW_TAG_member, scope: !2934, file: !2935, line: 78, baseType: !2963, size: 32, offset: 128)
!2963 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !2934, file: !2935, line: 78, size: 32, elements: !2964)
!2964 = !{!2965, !2966, !2973}
!2965 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !2963, file: !2935, line: 79, baseType: !363, size: 32)
!2966 = !DIDerivedType(tag: DW_TAG_member, name: "str", scope: !2963, file: !2935, line: 80, baseType: !2967, size: 32)
!2967 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2968, size: 32)
!2968 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2969)
!2969 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kparam_string", file: !2935, line: 88, size: 64, elements: !2970)
!2970 = !{!2971, !2972}
!2971 = !DIDerivedType(tag: DW_TAG_member, name: "maxlen", scope: !2969, file: !2935, line: 89, baseType: !7, size: 32)
!2972 = !DIDerivedType(tag: DW_TAG_member, name: "string", scope: !2969, file: !2935, line: 90, baseType: !296, size: 32, offset: 32)
!2973 = !DIDerivedType(tag: DW_TAG_member, name: "arr", scope: !2963, file: !2935, line: 81, baseType: !2974, size: 32)
!2974 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2975, size: 32)
!2975 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2976)
!2976 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kparam_array", file: !2935, line: 94, size: 160, elements: !2977)
!2977 = !{!2978, !2979, !2980, !2981, !2982}
!2978 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !2976, file: !2935, line: 96, baseType: !7, size: 32)
!2979 = !DIDerivedType(tag: DW_TAG_member, name: "elemsize", scope: !2976, file: !2935, line: 97, baseType: !7, size: 32, offset: 32)
!2980 = !DIDerivedType(tag: DW_TAG_member, name: "num", scope: !2976, file: !2935, line: 98, baseType: !2286, size: 32, offset: 64)
!2981 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !2976, file: !2935, line: 99, baseType: !2940, size: 32, offset: 96)
!2982 = !DIDerivedType(tag: DW_TAG_member, name: "elem", scope: !2976, file: !2935, line: 100, baseType: !363, size: 32, offset: 128)
!2983 = !DIDerivedType(tag: DW_TAG_member, name: "num_kp", scope: !208, file: !6, line: 354, baseType: !7, size: 32, offset: 1408)
!2984 = !DIDerivedType(tag: DW_TAG_member, name: "num_gpl_syms", scope: !208, file: !6, line: 357, baseType: !7, size: 32, offset: 1440)
!2985 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_syms", scope: !208, file: !6, line: 358, baseType: !2919, size: 32, offset: 1472)
!2986 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_crcs", scope: !208, file: !6, line: 359, baseType: !2927, size: 32, offset: 1504)
!2987 = !DIDerivedType(tag: DW_TAG_member, name: "async_probe_requested", scope: !208, file: !6, line: 378, baseType: !357, size: 8, offset: 1536)
!2988 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_future_syms", scope: !208, file: !6, line: 381, baseType: !2919, size: 32, offset: 1568)
!2989 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_future_crcs", scope: !208, file: !6, line: 382, baseType: !2927, size: 32, offset: 1600)
!2990 = !DIDerivedType(tag: DW_TAG_member, name: "num_gpl_future_syms", scope: !208, file: !6, line: 383, baseType: !7, size: 32, offset: 1632)
!2991 = !DIDerivedType(tag: DW_TAG_member, name: "num_exentries", scope: !208, file: !6, line: 386, baseType: !7, size: 32, offset: 1664)
!2992 = !DIDerivedType(tag: DW_TAG_member, name: "extable", scope: !208, file: !6, line: 387, baseType: !2993, size: 32, offset: 1696)
!2993 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2994, size: 32)
!2994 = !DICompositeType(tag: DW_TAG_structure_type, name: "exception_table_entry", file: !6, line: 40, flags: DIFlagFwdDecl)
!2995 = !DIDerivedType(tag: DW_TAG_member, name: "init", scope: !208, file: !6, line: 390, baseType: !2996, size: 32, offset: 1728)
!2996 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2997, size: 32)
!2997 = !DISubroutineType(types: !2998)
!2998 = !{!206}
!2999 = !DIDerivedType(tag: DW_TAG_member, name: "core_layout", scope: !208, file: !6, line: 393, baseType: !3000, size: 384, align: 512, offset: 2048)
!3000 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_layout", file: !6, line: 289, size: 384, elements: !3001)
!3001 = !{!3002, !3003, !3004, !3005, !3006, !3007}
!3002 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !3000, file: !6, line: 291, baseType: !363, size: 32)
!3003 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !3000, file: !6, line: 293, baseType: !7, size: 32, offset: 32)
!3004 = !DIDerivedType(tag: DW_TAG_member, name: "text_size", scope: !3000, file: !6, line: 295, baseType: !7, size: 32, offset: 64)
!3005 = !DIDerivedType(tag: DW_TAG_member, name: "ro_size", scope: !3000, file: !6, line: 297, baseType: !7, size: 32, offset: 96)
!3006 = !DIDerivedType(tag: DW_TAG_member, name: "ro_after_init_size", scope: !3000, file: !6, line: 299, baseType: !7, size: 32, offset: 128)
!3007 = !DIDerivedType(tag: DW_TAG_member, name: "mtn", scope: !3000, file: !6, line: 302, baseType: !3008, size: 224, offset: 160)
!3008 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_tree_node", file: !6, line: 284, size: 224, elements: !3009)
!3009 = !{!3010, !3011}
!3010 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !3008, file: !6, line: 285, baseType: !207, size: 32)
!3011 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !3008, file: !6, line: 286, baseType: !3012, size: 192, offset: 32)
!3012 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "latch_tree_node", file: !3013, line: 39, size: 192, elements: !3014)
!3013 = !DIFile(filename: "./include/linux/rbtree_latch.h", directory: "/home/swb/ldr-linux")
!3014 = !{!3015}
!3015 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !3012, file: !3013, line: 40, baseType: !3016, size: 192)
!3016 = !DICompositeType(tag: DW_TAG_array_type, baseType: !398, size: 192, elements: !762)
!3017 = !DIDerivedType(tag: DW_TAG_member, name: "init_layout", scope: !208, file: !6, line: 394, baseType: !3000, size: 384, offset: 2432)
!3018 = !DIDerivedType(tag: DW_TAG_member, name: "arch", scope: !208, file: !6, line: 397, baseType: !3019, size: 224, offset: 2816)
!3019 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_arch_specific", file: !3020, line: 27, size: 224, elements: !3021)
!3020 = !DIFile(filename: "./arch/arm/include/asm/module.h", directory: "/home/swb/ldr-linux")
!3021 = !{!3022}
!3022 = !DIDerivedType(tag: DW_TAG_member, name: "unwind", scope: !3019, file: !3020, line: 29, baseType: !3023, size: 224)
!3023 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3024, size: 224, elements: !3026)
!3024 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3025, size: 32)
!3025 = !DICompositeType(tag: DW_TAG_structure_type, name: "unwind_table", file: !3020, line: 7, flags: DIFlagFwdDecl)
!3026 = !{!3027}
!3027 = !DISubrange(count: 7)
!3028 = !DIDerivedType(tag: DW_TAG_member, name: "taints", scope: !208, file: !6, line: 399, baseType: !402, size: 32, offset: 3040)
!3029 = !DIDerivedType(tag: DW_TAG_member, name: "num_bugs", scope: !208, file: !6, line: 403, baseType: !7, size: 32, offset: 3072)
!3030 = !DIDerivedType(tag: DW_TAG_member, name: "bug_list", scope: !208, file: !6, line: 404, baseType: !212, size: 64, offset: 3104)
!3031 = !DIDerivedType(tag: DW_TAG_member, name: "bug_table", scope: !208, file: !6, line: 405, baseType: !3032, size: 32, offset: 3168)
!3032 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3033, size: 32)
!3033 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bug_entry", file: !3034, line: 21, size: 64, elements: !3035)
!3034 = !DIFile(filename: "./include/asm-generic/bug.h", directory: "/home/swb/ldr-linux")
!3035 = !{!3036, !3037}
!3036 = !DIDerivedType(tag: DW_TAG_member, name: "bug_addr", scope: !3033, file: !3034, line: 23, baseType: !402, size: 32)
!3037 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3033, file: !3034, line: 35, baseType: !268, size: 16, offset: 32)
!3038 = !DIDerivedType(tag: DW_TAG_member, name: "kallsyms", scope: !208, file: !6, line: 410, baseType: !3039, size: 32, offset: 3200)
!3039 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3040, size: 32)
!3040 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_kallsyms", file: !6, line: 313, size: 96, elements: !3041)
!3041 = !{!3042, !3057, !3058}
!3042 = !DIDerivedType(tag: DW_TAG_member, name: "symtab", scope: !3040, file: !6, line: 314, baseType: !3043, size: 32)
!3043 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3044, size: 32)
!3044 = !DIDerivedType(tag: DW_TAG_typedef, name: "Elf32_Sym", file: !3045, line: 190, baseType: !3046)
!3045 = !DIFile(filename: "./include/uapi/linux/elf.h", directory: "/home/swb/ldr-linux")
!3046 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "elf32_sym", file: !3045, line: 183, size: 128, elements: !3047)
!3047 = !{!3048, !3050, !3052, !3053, !3054, !3055}
!3048 = !DIDerivedType(tag: DW_TAG_member, name: "st_name", scope: !3046, file: !3045, line: 184, baseType: !3049, size: 32)
!3049 = !DIDerivedType(tag: DW_TAG_typedef, name: "Elf32_Word", file: !3045, line: 13, baseType: !678)
!3050 = !DIDerivedType(tag: DW_TAG_member, name: "st_value", scope: !3046, file: !3045, line: 185, baseType: !3051, size: 32, offset: 32)
!3051 = !DIDerivedType(tag: DW_TAG_typedef, name: "Elf32_Addr", file: !3045, line: 9, baseType: !678)
!3052 = !DIDerivedType(tag: DW_TAG_member, name: "st_size", scope: !3046, file: !3045, line: 186, baseType: !3049, size: 32, offset: 64)
!3053 = !DIDerivedType(tag: DW_TAG_member, name: "st_info", scope: !3046, file: !3045, line: 187, baseType: !440, size: 8, offset: 96)
!3054 = !DIDerivedType(tag: DW_TAG_member, name: "st_other", scope: !3046, file: !3045, line: 188, baseType: !440, size: 8, offset: 104)
!3055 = !DIDerivedType(tag: DW_TAG_member, name: "st_shndx", scope: !3046, file: !3045, line: 189, baseType: !3056, size: 16, offset: 112)
!3056 = !DIDerivedType(tag: DW_TAG_typedef, name: "Elf32_Half", file: !3045, line: 10, baseType: !1819)
!3057 = !DIDerivedType(tag: DW_TAG_member, name: "num_symtab", scope: !3040, file: !6, line: 315, baseType: !7, size: 32, offset: 32)
!3058 = !DIDerivedType(tag: DW_TAG_member, name: "strtab", scope: !3040, file: !6, line: 316, baseType: !296, size: 32, offset: 64)
!3059 = !DIDerivedType(tag: DW_TAG_member, name: "core_kallsyms", scope: !208, file: !6, line: 411, baseType: !3040, size: 96, offset: 3232)
!3060 = !DIDerivedType(tag: DW_TAG_member, name: "sect_attrs", scope: !208, file: !6, line: 414, baseType: !3061, size: 32, offset: 3328)
!3061 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3062, size: 32)
!3062 = !DICompositeType(tag: DW_TAG_structure_type, name: "module_sect_attrs", file: !6, line: 414, flags: DIFlagFwdDecl)
!3063 = !DIDerivedType(tag: DW_TAG_member, name: "notes_attrs", scope: !208, file: !6, line: 417, baseType: !3064, size: 32, offset: 3360)
!3064 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3065, size: 32)
!3065 = !DICompositeType(tag: DW_TAG_structure_type, name: "module_notes_attrs", file: !6, line: 417, flags: DIFlagFwdDecl)
!3066 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !208, file: !6, line: 422, baseType: !296, size: 32, offset: 3392)
!3067 = !DIDerivedType(tag: DW_TAG_member, name: "percpu", scope: !208, file: !6, line: 426, baseType: !363, size: 32, offset: 3424)
!3068 = !DIDerivedType(tag: DW_TAG_member, name: "percpu_size", scope: !208, file: !6, line: 427, baseType: !7, size: 32, offset: 3456)
!3069 = !DIDerivedType(tag: DW_TAG_member, name: "source_list", scope: !208, file: !6, line: 463, baseType: !212, size: 64, offset: 3488)
!3070 = !DIDerivedType(tag: DW_TAG_member, name: "target_list", scope: !208, file: !6, line: 465, baseType: !212, size: 64, offset: 3552)
!3071 = !DIDerivedType(tag: DW_TAG_member, name: "exit", scope: !208, file: !6, line: 468, baseType: !3072, size: 32, offset: 3616)
!3072 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3073, size: 32)
!3073 = !DISubroutineType(types: !3074)
!3074 = !{null}
!3075 = !DIDerivedType(tag: DW_TAG_member, name: "refcnt", scope: !208, file: !6, line: 470, baseType: !390, size: 32, offset: 3648)
!3076 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3077, size: 32)
!3077 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_driver", file: !123, line: 175, size: 960, elements: !3078)
!3078 = !{!3079, !3080, !3999, !4022, !4026, !4027, !4031, !4035, !4039, !4040, !4041, !4113, !4116, !4117}
!3079 = !DIDerivedType(tag: DW_TAG_member, name: "class", scope: !3077, file: !123, line: 176, baseType: !7, size: 32)
!3080 = !DIDerivedType(tag: DW_TAG_member, name: "attach_adapter", scope: !3077, file: !123, line: 181, baseType: !3081, size: 32, offset: 32)
!3081 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3082, size: 32)
!3082 = !DISubroutineType(types: !3083)
!3083 = !{!206, !3084}
!3084 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3085, size: 32)
!3085 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_adapter", file: !123, line: 570, size: 4544, elements: !3086)
!3086 = !{!3087, !3088, !3089, !3124, !3125, !3139, !3146, !3147, !3148, !3149, !3647, !3648, !3652, !3653, !3654, !3655, !3673, !3684}
!3087 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3085, file: !123, line: 571, baseType: !207, size: 32)
!3088 = !DIDerivedType(tag: DW_TAG_member, name: "class", scope: !3085, file: !123, line: 572, baseType: !7, size: 32, offset: 32)
!3089 = !DIDerivedType(tag: DW_TAG_member, name: "algo", scope: !3085, file: !123, line: 573, baseType: !3090, size: 32, offset: 64)
!3090 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3091, size: 32)
!3091 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3092)
!3092 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_algorithm", file: !123, line: 431, size: 96, elements: !3093)
!3093 = !{!3094, !3107, !3120}
!3094 = !DIDerivedType(tag: DW_TAG_member, name: "master_xfer", scope: !3092, file: !123, line: 438, baseType: !3095, size: 32)
!3095 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3096, size: 32)
!3096 = !DISubroutineType(types: !3097)
!3097 = !{!206, !3084, !3098, !206}
!3098 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3099, size: 32)
!3099 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_msg", file: !3100, line: 69, size: 96, elements: !3101)
!3100 = !DIFile(filename: "./include/uapi/linux/i2c.h", directory: "/home/swb/ldr-linux")
!3101 = !{!3102, !3103, !3104, !3105}
!3102 = !DIDerivedType(tag: DW_TAG_member, name: "addr", scope: !3099, file: !3100, line: 70, baseType: !1819, size: 16)
!3103 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3099, file: !3100, line: 71, baseType: !1819, size: 16, offset: 16)
!3104 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !3099, file: !3100, line: 81, baseType: !1819, size: 16, offset: 32)
!3105 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !3099, file: !3100, line: 82, baseType: !3106, size: 32, offset: 64)
!3106 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2303, size: 32)
!3107 = !DIDerivedType(tag: DW_TAG_member, name: "smbus_xfer", scope: !3092, file: !123, line: 440, baseType: !3108, size: 32, offset: 32)
!3108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3109, size: 32)
!3109 = !DISubroutineType(types: !3110)
!3110 = !{!206, !3084, !267, !268, !220, !1119, !206, !3111}
!3111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3112, size: 32)
!3112 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "i2c_smbus_data", file: !3100, line: 132, size: 272, elements: !3113)
!3113 = !{!3114, !3115, !3116}
!3114 = !DIDerivedType(tag: DW_TAG_member, name: "byte", scope: !3112, file: !3100, line: 133, baseType: !2303, size: 8)
!3115 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !3112, file: !3100, line: 134, baseType: !1819, size: 16)
!3116 = !DIDerivedType(tag: DW_TAG_member, name: "block", scope: !3112, file: !3100, line: 135, baseType: !3117, size: 272)
!3117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2303, size: 272, elements: !3118)
!3118 = !{!3119}
!3119 = !DISubrange(count: 34)
!3120 = !DIDerivedType(tag: DW_TAG_member, name: "functionality", scope: !3092, file: !123, line: 445, baseType: !3121, size: 32, offset: 64)
!3121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3122, size: 32)
!3122 = !DISubroutineType(types: !3123)
!3123 = !{!261, !3084}
!3124 = !DIDerivedType(tag: DW_TAG_member, name: "algo_data", scope: !3085, file: !123, line: 574, baseType: !363, size: 32, offset: 96)
!3125 = !DIDerivedType(tag: DW_TAG_member, name: "lock_ops", scope: !3085, file: !123, line: 577, baseType: !3126, size: 32, offset: 128)
!3126 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3127, size: 32)
!3127 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3128)
!3128 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_lock_operations", file: !123, line: 461, size: 96, elements: !3129)
!3129 = !{!3130, !3134, !3138}
!3130 = !DIDerivedType(tag: DW_TAG_member, name: "lock_bus", scope: !3128, file: !123, line: 462, baseType: !3131, size: 32)
!3131 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3132, size: 32)
!3132 = !DISubroutineType(types: !3133)
!3133 = !{null, !3084, !7}
!3134 = !DIDerivedType(tag: DW_TAG_member, name: "trylock_bus", scope: !3128, file: !123, line: 463, baseType: !3135, size: 32, offset: 32)
!3135 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3136, size: 32)
!3136 = !DISubroutineType(types: !3137)
!3137 = !{!206, !3084, !7}
!3138 = !DIDerivedType(tag: DW_TAG_member, name: "unlock_bus", scope: !3128, file: !123, line: 464, baseType: !3131, size: 32, offset: 64)
!3139 = !DIDerivedType(tag: DW_TAG_member, name: "bus_lock", scope: !3085, file: !123, line: 578, baseType: !3140, size: 128, offset: 160)
!3140 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rt_mutex", file: !3141, line: 30, size: 128, elements: !3142)
!3141 = !DIFile(filename: "./include/linux/rtmutex.h", directory: "/home/swb/ldr-linux")
!3142 = !{!3143, !3144, !3145}
!3143 = !DIDerivedType(tag: DW_TAG_member, name: "wait_lock", scope: !3140, file: !3141, line: 31, baseType: !974, size: 32)
!3144 = !DIDerivedType(tag: DW_TAG_member, name: "waiters", scope: !3140, file: !3141, line: 32, baseType: !963, size: 64, offset: 32)
!3145 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3140, file: !3141, line: 33, baseType: !977, size: 32, offset: 96)
!3146 = !DIDerivedType(tag: DW_TAG_member, name: "mux_lock", scope: !3085, file: !123, line: 579, baseType: !3140, size: 128, offset: 288)
!3147 = !DIDerivedType(tag: DW_TAG_member, name: "timeout", scope: !3085, file: !123, line: 581, baseType: !206, size: 32, offset: 416)
!3148 = !DIDerivedType(tag: DW_TAG_member, name: "retries", scope: !3085, file: !123, line: 582, baseType: !206, size: 32, offset: 448)
!3149 = !DIDerivedType(tag: DW_TAG_member, name: "dev", scope: !3085, file: !123, line: 583, baseType: !3150, size: 3136, offset: 512)
!3150 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device", file: !66, line: 888, size: 3136, elements: !3151)
!3151 = !{!3152, !3154, !3157, !3158, !3159, !3244, !3245, !3329, !3330, !3331, !3332, !3338, !3437, !3449, !3464, !3468, !3470, !3471, !3472, !3478, !3479, !3482, !3485, !3491, !3595, !3596, !3597, !3598, !3599, !3600, !3607, !3636, !3637, !3638, !3641, !3644, !3645, !3646}
!3152 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !3150, file: !66, line: 889, baseType: !3153, size: 32)
!3153 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3150, size: 32)
!3154 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !3150, file: !66, line: 891, baseType: !3155, size: 32, offset: 32)
!3155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3156, size: 32)
!3156 = !DICompositeType(tag: DW_TAG_structure_type, name: "device_private", file: !66, line: 33, flags: DIFlagFwdDecl)
!3157 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !3150, file: !66, line: 893, baseType: !227, size: 288, offset: 64)
!3158 = !DIDerivedType(tag: DW_TAG_member, name: "init_name", scope: !3150, file: !66, line: 894, baseType: !231, size: 32, offset: 352)
!3159 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3150, file: !66, line: 895, baseType: !3160, size: 32, offset: 384)
!3160 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3161, size: 32)
!3161 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3162)
!3162 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_type", file: !66, line: 539, size: 192, elements: !3163)
!3163 = !{!3164, !3165, !3198, !3202, !3209, !3213}
!3164 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3162, file: !66, line: 540, baseType: !231, size: 32)
!3165 = !DIDerivedType(tag: DW_TAG_member, name: "groups", scope: !3162, file: !66, line: 541, baseType: !3166, size: 32, offset: 32)
!3166 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3167, size: 32)
!3167 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3168, size: 32)
!3168 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3169)
!3169 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "attribute_group", file: !321, line: 84, size: 160, elements: !3170)
!3170 = !{!3171, !3172, !3176, !3195, !3196}
!3171 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3169, file: !321, line: 85, baseType: !231, size: 32)
!3172 = !DIDerivedType(tag: DW_TAG_member, name: "is_visible", scope: !3169, file: !321, line: 86, baseType: !3173, size: 32, offset: 32)
!3173 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3174, size: 32)
!3174 = !DISubroutineType(types: !3175)
!3175 = !{!335, !235, !330, !206}
!3176 = !DIDerivedType(tag: DW_TAG_member, name: "is_bin_visible", scope: !3169, file: !321, line: 88, baseType: !3177, size: 32, offset: 64)
!3177 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3178, size: 32)
!3178 = !DISubroutineType(types: !3179)
!3179 = !{!335, !235, !3180, !206}
!3180 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3181, size: 32)
!3181 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bin_attribute", file: !321, line: 162, size: 224, elements: !3182)
!3182 = !{!3183, !3184, !3185, !3186, !3190, !3191}
!3183 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !3181, file: !321, line: 163, baseType: !331, size: 64)
!3184 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !3181, file: !321, line: 164, baseType: !340, size: 32, offset: 64)
!3185 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !3181, file: !321, line: 165, baseType: !363, size: 32, offset: 96)
!3186 = !DIDerivedType(tag: DW_TAG_member, name: "read", scope: !3181, file: !321, line: 166, baseType: !3187, size: 32, offset: 128)
!3187 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3188, size: 32)
!3188 = !DISubroutineType(types: !3189)
!3189 = !{!327, !708, !235, !3180, !296, !493, !340}
!3190 = !DIDerivedType(tag: DW_TAG_member, name: "write", scope: !3181, file: !321, line: 168, baseType: !3187, size: 32, offset: 160)
!3191 = !DIDerivedType(tag: DW_TAG_member, name: "mmap", scope: !3181, file: !321, line: 170, baseType: !3192, size: 32, offset: 192)
!3192 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3193, size: 32)
!3193 = !DISubroutineType(types: !3194)
!3194 = !{!206, !708, !235, !3180, !1170}
!3195 = !DIDerivedType(tag: DW_TAG_member, name: "attrs", scope: !3169, file: !321, line: 90, baseType: !343, size: 32, offset: 96)
!3196 = !DIDerivedType(tag: DW_TAG_member, name: "bin_attrs", scope: !3169, file: !321, line: 91, baseType: !3197, size: 32, offset: 128)
!3197 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3180, size: 32)
!3198 = !DIDerivedType(tag: DW_TAG_member, name: "uevent", scope: !3162, file: !66, line: 542, baseType: !3199, size: 32, offset: 64)
!3199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3200, size: 32)
!3200 = !DISubroutineType(types: !3201)
!3201 = !{!206, !3153, !291}
!3202 = !DIDerivedType(tag: DW_TAG_member, name: "devnode", scope: !3162, file: !66, line: 543, baseType: !3203, size: 32, offset: 96)
!3203 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3204, size: 32)
!3204 = !DISubroutineType(types: !3205)
!3205 = !{!296, !3153, !3206, !3207, !3208}
!3206 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !335, size: 32)
!3207 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !601, size: 32)
!3208 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !609, size: 32)
!3209 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !3162, file: !66, line: 545, baseType: !3210, size: 32, offset: 128)
!3210 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3211, size: 32)
!3211 = !DISubroutineType(types: !3212)
!3212 = !{null, !3153}
!3213 = !DIDerivedType(tag: DW_TAG_member, name: "pm", scope: !3162, file: !66, line: 547, baseType: !3214, size: 32, offset: 160)
!3214 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3215, size: 32)
!3215 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3216)
!3216 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pm_ops", file: !78, line: 290, size: 736, elements: !3217)
!3217 = !{!3218, !3222, !3223, !3224, !3225, !3226, !3227, !3228, !3229, !3230, !3231, !3232, !3233, !3234, !3235, !3236, !3237, !3238, !3239, !3240, !3241, !3242, !3243}
!3218 = !DIDerivedType(tag: DW_TAG_member, name: "prepare", scope: !3216, file: !78, line: 291, baseType: !3219, size: 32)
!3219 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3220, size: 32)
!3220 = !DISubroutineType(types: !3221)
!3221 = !{!206, !3153}
!3222 = !DIDerivedType(tag: DW_TAG_member, name: "complete", scope: !3216, file: !78, line: 292, baseType: !3210, size: 32, offset: 32)
!3223 = !DIDerivedType(tag: DW_TAG_member, name: "suspend", scope: !3216, file: !78, line: 293, baseType: !3219, size: 32, offset: 64)
!3224 = !DIDerivedType(tag: DW_TAG_member, name: "resume", scope: !3216, file: !78, line: 294, baseType: !3219, size: 32, offset: 96)
!3225 = !DIDerivedType(tag: DW_TAG_member, name: "freeze", scope: !3216, file: !78, line: 295, baseType: !3219, size: 32, offset: 128)
!3226 = !DIDerivedType(tag: DW_TAG_member, name: "thaw", scope: !3216, file: !78, line: 296, baseType: !3219, size: 32, offset: 160)
!3227 = !DIDerivedType(tag: DW_TAG_member, name: "poweroff", scope: !3216, file: !78, line: 297, baseType: !3219, size: 32, offset: 192)
!3228 = !DIDerivedType(tag: DW_TAG_member, name: "restore", scope: !3216, file: !78, line: 298, baseType: !3219, size: 32, offset: 224)
!3229 = !DIDerivedType(tag: DW_TAG_member, name: "suspend_late", scope: !3216, file: !78, line: 299, baseType: !3219, size: 32, offset: 256)
!3230 = !DIDerivedType(tag: DW_TAG_member, name: "resume_early", scope: !3216, file: !78, line: 300, baseType: !3219, size: 32, offset: 288)
!3231 = !DIDerivedType(tag: DW_TAG_member, name: "freeze_late", scope: !3216, file: !78, line: 301, baseType: !3219, size: 32, offset: 320)
!3232 = !DIDerivedType(tag: DW_TAG_member, name: "thaw_early", scope: !3216, file: !78, line: 302, baseType: !3219, size: 32, offset: 352)
!3233 = !DIDerivedType(tag: DW_TAG_member, name: "poweroff_late", scope: !3216, file: !78, line: 303, baseType: !3219, size: 32, offset: 384)
!3234 = !DIDerivedType(tag: DW_TAG_member, name: "restore_early", scope: !3216, file: !78, line: 304, baseType: !3219, size: 32, offset: 416)
!3235 = !DIDerivedType(tag: DW_TAG_member, name: "suspend_noirq", scope: !3216, file: !78, line: 305, baseType: !3219, size: 32, offset: 448)
!3236 = !DIDerivedType(tag: DW_TAG_member, name: "resume_noirq", scope: !3216, file: !78, line: 306, baseType: !3219, size: 32, offset: 480)
!3237 = !DIDerivedType(tag: DW_TAG_member, name: "freeze_noirq", scope: !3216, file: !78, line: 307, baseType: !3219, size: 32, offset: 512)
!3238 = !DIDerivedType(tag: DW_TAG_member, name: "thaw_noirq", scope: !3216, file: !78, line: 308, baseType: !3219, size: 32, offset: 544)
!3239 = !DIDerivedType(tag: DW_TAG_member, name: "poweroff_noirq", scope: !3216, file: !78, line: 309, baseType: !3219, size: 32, offset: 576)
!3240 = !DIDerivedType(tag: DW_TAG_member, name: "restore_noirq", scope: !3216, file: !78, line: 310, baseType: !3219, size: 32, offset: 608)
!3241 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_suspend", scope: !3216, file: !78, line: 311, baseType: !3219, size: 32, offset: 640)
!3242 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_resume", scope: !3216, file: !78, line: 312, baseType: !3219, size: 32, offset: 672)
!3243 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_idle", scope: !3216, file: !78, line: 313, baseType: !3219, size: 32, offset: 704)
!3244 = !DIDerivedType(tag: DW_TAG_member, name: "mutex", scope: !3150, file: !66, line: 897, baseType: !500, size: 160, offset: 416)
!3245 = !DIDerivedType(tag: DW_TAG_member, name: "bus", scope: !3150, file: !66, line: 901, baseType: !3246, size: 32, offset: 576)
!3246 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3247, size: 32)
!3247 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bus_type", file: !66, line: 110, size: 608, elements: !3248)
!3248 = !{!3249, !3250, !3251, !3252, !3253, !3254, !3255, !3311, !3312, !3313, !3314, !3315, !3316, !3317, !3318, !3319, !3320, !3321, !3325, !3328}
!3249 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3247, file: !66, line: 111, baseType: !231, size: 32)
!3250 = !DIDerivedType(tag: DW_TAG_member, name: "dev_name", scope: !3247, file: !66, line: 112, baseType: !231, size: 32, offset: 32)
!3251 = !DIDerivedType(tag: DW_TAG_member, name: "dev_root", scope: !3247, file: !66, line: 113, baseType: !3153, size: 32, offset: 64)
!3252 = !DIDerivedType(tag: DW_TAG_member, name: "bus_groups", scope: !3247, file: !66, line: 114, baseType: !3166, size: 32, offset: 96)
!3253 = !DIDerivedType(tag: DW_TAG_member, name: "dev_groups", scope: !3247, file: !66, line: 115, baseType: !3166, size: 32, offset: 128)
!3254 = !DIDerivedType(tag: DW_TAG_member, name: "drv_groups", scope: !3247, file: !66, line: 116, baseType: !3166, size: 32, offset: 160)
!3255 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !3247, file: !66, line: 118, baseType: !3256, size: 32, offset: 192)
!3256 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3257, size: 32)
!3257 = !DISubroutineType(types: !3258)
!3258 = !{!206, !3153, !3259}
!3259 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3260, size: 32)
!3260 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_driver", file: !66, line: 266, size: 512, elements: !3261)
!3261 = !{!3262, !3263, !3264, !3265, !3266, !3267, !3268, !3281, !3294, !3295, !3296, !3297, !3305, !3306, !3307, !3308}
!3262 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3260, file: !66, line: 267, baseType: !231, size: 32)
!3263 = !DIDerivedType(tag: DW_TAG_member, name: "bus", scope: !3260, file: !66, line: 268, baseType: !3246, size: 32, offset: 32)
!3264 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3260, file: !66, line: 270, baseType: !207, size: 32, offset: 64)
!3265 = !DIDerivedType(tag: DW_TAG_member, name: "mod_name", scope: !3260, file: !66, line: 271, baseType: !231, size: 32, offset: 96)
!3266 = !DIDerivedType(tag: DW_TAG_member, name: "suppress_bind_attrs", scope: !3260, file: !66, line: 273, baseType: !357, size: 8, offset: 128)
!3267 = !DIDerivedType(tag: DW_TAG_member, name: "probe_type", scope: !3260, file: !66, line: 274, baseType: !65, size: 32, offset: 160)
!3268 = !DIDerivedType(tag: DW_TAG_member, name: "of_match_table", scope: !3260, file: !66, line: 276, baseType: !3269, size: 32, offset: 192)
!3269 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3270, size: 32)
!3270 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3271)
!3271 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "of_device_id", file: !3272, line: 235, size: 1568, elements: !3273)
!3272 = !DIFile(filename: "./include/linux/mod_devicetable.h", directory: "/home/swb/ldr-linux")
!3273 = !{!3274, !3275, !3276, !3280}
!3274 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3271, file: !3272, line: 236, baseType: !2295, size: 256)
!3275 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3271, file: !3272, line: 237, baseType: !2295, size: 256, offset: 256)
!3276 = !DIDerivedType(tag: DW_TAG_member, name: "compatible", scope: !3271, file: !3272, line: 238, baseType: !3277, size: 1024, offset: 512)
!3277 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 1024, elements: !3278)
!3278 = !{!3279}
!3279 = !DISubrange(count: 128)
!3280 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !3271, file: !3272, line: 239, baseType: !368, size: 32, offset: 1536)
!3281 = !DIDerivedType(tag: DW_TAG_member, name: "acpi_match_table", scope: !3260, file: !66, line: 277, baseType: !3282, size: 32, offset: 224)
!3282 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3283, size: 32)
!3283 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3284)
!3284 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "acpi_device_id", file: !3272, line: 191, size: 192, elements: !3285)
!3285 = !{!3286, !3290, !3292, !3293}
!3286 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !3284, file: !3272, line: 192, baseType: !3287, size: 72)
!3287 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2303, size: 72, elements: !3288)
!3288 = !{!3289}
!3289 = !DISubrange(count: 9)
!3290 = !DIDerivedType(tag: DW_TAG_member, name: "driver_data", scope: !3284, file: !3272, line: 193, baseType: !3291, size: 32, offset: 96)
!3291 = !DIDerivedType(tag: DW_TAG_typedef, name: "kernel_ulong_t", file: !3272, line: 14, baseType: !402)
!3292 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !3284, file: !3272, line: 194, baseType: !678, size: 32, offset: 128)
!3293 = !DIDerivedType(tag: DW_TAG_member, name: "cls_msk", scope: !3284, file: !3272, line: 195, baseType: !678, size: 32, offset: 160)
!3294 = !DIDerivedType(tag: DW_TAG_member, name: "probe", scope: !3260, file: !66, line: 279, baseType: !3219, size: 32, offset: 256)
!3295 = !DIDerivedType(tag: DW_TAG_member, name: "remove", scope: !3260, file: !66, line: 280, baseType: !3219, size: 32, offset: 288)
!3296 = !DIDerivedType(tag: DW_TAG_member, name: "shutdown", scope: !3260, file: !66, line: 281, baseType: !3210, size: 32, offset: 320)
!3297 = !DIDerivedType(tag: DW_TAG_member, name: "suspend", scope: !3260, file: !66, line: 282, baseType: !3298, size: 32, offset: 352)
!3298 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3299, size: 32)
!3299 = !DISubroutineType(types: !3300)
!3300 = !{!206, !3153, !3301}
!3301 = !DIDerivedType(tag: DW_TAG_typedef, name: "pm_message_t", file: !78, line: 64, baseType: !3302)
!3302 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "pm_message", file: !78, line: 62, size: 32, elements: !3303)
!3303 = !{!3304}
!3304 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !3302, file: !78, line: 63, baseType: !206, size: 32)
!3305 = !DIDerivedType(tag: DW_TAG_member, name: "resume", scope: !3260, file: !66, line: 283, baseType: !3219, size: 32, offset: 384)
!3306 = !DIDerivedType(tag: DW_TAG_member, name: "groups", scope: !3260, file: !66, line: 284, baseType: !3166, size: 32, offset: 416)
!3307 = !DIDerivedType(tag: DW_TAG_member, name: "pm", scope: !3260, file: !66, line: 286, baseType: !3214, size: 32, offset: 448)
!3308 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !3260, file: !66, line: 288, baseType: !3309, size: 32, offset: 480)
!3309 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3310, size: 32)
!3310 = !DICompositeType(tag: DW_TAG_structure_type, name: "driver_private", file: !66, line: 35, flags: DIFlagFwdDecl)
!3311 = !DIDerivedType(tag: DW_TAG_member, name: "uevent", scope: !3247, file: !66, line: 119, baseType: !3199, size: 32, offset: 224)
!3312 = !DIDerivedType(tag: DW_TAG_member, name: "probe", scope: !3247, file: !66, line: 120, baseType: !3219, size: 32, offset: 256)
!3313 = !DIDerivedType(tag: DW_TAG_member, name: "remove", scope: !3247, file: !66, line: 121, baseType: !3219, size: 32, offset: 288)
!3314 = !DIDerivedType(tag: DW_TAG_member, name: "shutdown", scope: !3247, file: !66, line: 122, baseType: !3210, size: 32, offset: 320)
!3315 = !DIDerivedType(tag: DW_TAG_member, name: "online", scope: !3247, file: !66, line: 124, baseType: !3219, size: 32, offset: 352)
!3316 = !DIDerivedType(tag: DW_TAG_member, name: "offline", scope: !3247, file: !66, line: 125, baseType: !3219, size: 32, offset: 384)
!3317 = !DIDerivedType(tag: DW_TAG_member, name: "suspend", scope: !3247, file: !66, line: 127, baseType: !3298, size: 32, offset: 416)
!3318 = !DIDerivedType(tag: DW_TAG_member, name: "resume", scope: !3247, file: !66, line: 128, baseType: !3219, size: 32, offset: 448)
!3319 = !DIDerivedType(tag: DW_TAG_member, name: "num_vf", scope: !3247, file: !66, line: 130, baseType: !3219, size: 32, offset: 480)
!3320 = !DIDerivedType(tag: DW_TAG_member, name: "pm", scope: !3247, file: !66, line: 132, baseType: !3214, size: 32, offset: 512)
!3321 = !DIDerivedType(tag: DW_TAG_member, name: "iommu_ops", scope: !3247, file: !66, line: 134, baseType: !3322, size: 32, offset: 544)
!3322 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3323, size: 32)
!3323 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3324)
!3324 = !DICompositeType(tag: DW_TAG_structure_type, name: "iommu_ops", file: !66, line: 42, flags: DIFlagFwdDecl)
!3325 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !3247, file: !66, line: 136, baseType: !3326, size: 32, offset: 576)
!3326 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3327, size: 32)
!3327 = !DICompositeType(tag: DW_TAG_structure_type, name: "subsys_private", file: !66, line: 38, flags: DIFlagFwdDecl)
!3328 = !DIDerivedType(tag: DW_TAG_member, name: "lock_key", scope: !3247, file: !66, line: 137, baseType: !816, offset: 608)
!3329 = !DIDerivedType(tag: DW_TAG_member, name: "driver", scope: !3150, file: !66, line: 902, baseType: !3259, size: 32, offset: 608)
!3330 = !DIDerivedType(tag: DW_TAG_member, name: "platform_data", scope: !3150, file: !66, line: 904, baseType: !363, size: 32, offset: 640)
!3331 = !DIDerivedType(tag: DW_TAG_member, name: "driver_data", scope: !3150, file: !66, line: 906, baseType: !363, size: 32, offset: 672)
!3332 = !DIDerivedType(tag: DW_TAG_member, name: "links", scope: !3150, file: !66, line: 908, baseType: !3333, size: 160, offset: 704)
!3333 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_links_info", file: !66, line: 806, size: 160, elements: !3334)
!3334 = !{!3335, !3336, !3337}
!3335 = !DIDerivedType(tag: DW_TAG_member, name: "suppliers", scope: !3333, file: !66, line: 807, baseType: !212, size: 64)
!3336 = !DIDerivedType(tag: DW_TAG_member, name: "consumers", scope: !3333, file: !66, line: 808, baseType: !212, size: 64, offset: 64)
!3337 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !3333, file: !66, line: 809, baseType: !71, size: 32, offset: 128)
!3338 = !DIDerivedType(tag: DW_TAG_member, name: "power", scope: !3150, file: !66, line: 909, baseType: !3339, size: 1312, offset: 864)
!3339 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pm_info", file: !78, line: 553, size: 1312, elements: !3340)
!3340 = !{!3341, !3342, !3343, !3344, !3345, !3346, !3347, !3348, !3349, !3350, !3351, !3352, !3353, !3354, !3390, !3391, !3392, !3393, !3394, !3395, !3396, !3397, !3398, !3399, !3400, !3401, !3402, !3403, !3404, !3405, !3406, !3407, !3408, !3409, !3410, !3411, !3412, !3413, !3414, !3415, !3416, !3417, !3418, !3419, !3420, !3430, !3434}
!3341 = !DIDerivedType(tag: DW_TAG_member, name: "power_state", scope: !3339, file: !78, line: 554, baseType: !3301, size: 32)
!3342 = !DIDerivedType(tag: DW_TAG_member, name: "can_wakeup", scope: !3339, file: !78, line: 555, baseType: !7, size: 1, offset: 32, flags: DIFlagBitField, extraData: i64 32)
!3343 = !DIDerivedType(tag: DW_TAG_member, name: "async_suspend", scope: !3339, file: !78, line: 556, baseType: !7, size: 1, offset: 33, flags: DIFlagBitField, extraData: i64 32)
!3344 = !DIDerivedType(tag: DW_TAG_member, name: "in_dpm_list", scope: !3339, file: !78, line: 557, baseType: !357, size: 1, offset: 34, flags: DIFlagBitField, extraData: i64 32)
!3345 = !DIDerivedType(tag: DW_TAG_member, name: "is_prepared", scope: !3339, file: !78, line: 558, baseType: !357, size: 1, offset: 35, flags: DIFlagBitField, extraData: i64 32)
!3346 = !DIDerivedType(tag: DW_TAG_member, name: "is_suspended", scope: !3339, file: !78, line: 559, baseType: !357, size: 1, offset: 36, flags: DIFlagBitField, extraData: i64 32)
!3347 = !DIDerivedType(tag: DW_TAG_member, name: "is_noirq_suspended", scope: !3339, file: !78, line: 560, baseType: !357, size: 1, offset: 37, flags: DIFlagBitField, extraData: i64 32)
!3348 = !DIDerivedType(tag: DW_TAG_member, name: "is_late_suspended", scope: !3339, file: !78, line: 561, baseType: !357, size: 1, offset: 38, flags: DIFlagBitField, extraData: i64 32)
!3349 = !DIDerivedType(tag: DW_TAG_member, name: "early_init", scope: !3339, file: !78, line: 562, baseType: !357, size: 1, offset: 39, flags: DIFlagBitField, extraData: i64 32)
!3350 = !DIDerivedType(tag: DW_TAG_member, name: "direct_complete", scope: !3339, file: !78, line: 563, baseType: !357, size: 1, offset: 40, flags: DIFlagBitField, extraData: i64 32)
!3351 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3339, file: !78, line: 564, baseType: !242, size: 32, offset: 64)
!3352 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !3339, file: !78, line: 566, baseType: !212, size: 64, offset: 96)
!3353 = !DIDerivedType(tag: DW_TAG_member, name: "completion", scope: !3339, file: !78, line: 567, baseType: !1289, size: 128, offset: 160)
!3354 = !DIDerivedType(tag: DW_TAG_member, name: "wakeup", scope: !3339, file: !78, line: 568, baseType: !3355, size: 32, offset: 288)
!3355 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3356, size: 32)
!3356 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "wakeup_source", file: !3357, line: 54, size: 896, elements: !3358)
!3357 = !DIFile(filename: "./include/linux/pm_wakeup.h", directory: "/home/swb/ldr-linux")
!3358 = !{!3359, !3360, !3361, !3362, !3365, !3377, !3378, !3379, !3380, !3381, !3382, !3383, !3384, !3385, !3386, !3387, !3388, !3389}
!3359 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3356, file: !3357, line: 55, baseType: !231, size: 32)
!3360 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !3356, file: !3357, line: 56, baseType: !212, size: 64, offset: 32)
!3361 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3356, file: !3357, line: 57, baseType: !242, size: 32, offset: 96)
!3362 = !DIDerivedType(tag: DW_TAG_member, name: "wakeirq", scope: !3356, file: !3357, line: 58, baseType: !3363, size: 32, offset: 128)
!3363 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3364, size: 32)
!3364 = !DICompositeType(tag: DW_TAG_structure_type, name: "wake_irq", file: !78, line: 539, flags: DIFlagFwdDecl)
!3365 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !3356, file: !3357, line: 59, baseType: !3366, size: 192, offset: 160)
!3366 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timer_list", file: !3367, line: 13, size: 192, elements: !3368)
!3367 = !DIFile(filename: "./include/linux/timer.h", directory: "/home/swb/ldr-linux")
!3368 = !{!3369, !3370, !3371, !3375, !3376}
!3369 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !3366, file: !3367, line: 18, baseType: !810, size: 64)
!3370 = !DIDerivedType(tag: DW_TAG_member, name: "expires", scope: !3366, file: !3367, line: 19, baseType: !402, size: 32, offset: 64)
!3371 = !DIDerivedType(tag: DW_TAG_member, name: "function", scope: !3366, file: !3367, line: 20, baseType: !3372, size: 32, offset: 96)
!3372 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3373, size: 32)
!3373 = !DISubroutineType(types: !3374)
!3374 = !{null, !402}
!3375 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !3366, file: !3367, line: 21, baseType: !402, size: 32, offset: 128)
!3376 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3366, file: !3367, line: 22, baseType: !261, size: 32, offset: 160)
!3377 = !DIDerivedType(tag: DW_TAG_member, name: "timer_expires", scope: !3356, file: !3357, line: 60, baseType: !402, size: 32, offset: 352)
!3378 = !DIDerivedType(tag: DW_TAG_member, name: "total_time", scope: !3356, file: !3357, line: 61, baseType: !1066, size: 64, offset: 384)
!3379 = !DIDerivedType(tag: DW_TAG_member, name: "max_time", scope: !3356, file: !3357, line: 62, baseType: !1066, size: 64, offset: 448)
!3380 = !DIDerivedType(tag: DW_TAG_member, name: "last_time", scope: !3356, file: !3357, line: 63, baseType: !1066, size: 64, offset: 512)
!3381 = !DIDerivedType(tag: DW_TAG_member, name: "start_prevent_time", scope: !3356, file: !3357, line: 64, baseType: !1066, size: 64, offset: 576)
!3382 = !DIDerivedType(tag: DW_TAG_member, name: "prevent_sleep_time", scope: !3356, file: !3357, line: 65, baseType: !1066, size: 64, offset: 640)
!3383 = !DIDerivedType(tag: DW_TAG_member, name: "event_count", scope: !3356, file: !3357, line: 66, baseType: !402, size: 32, offset: 704)
!3384 = !DIDerivedType(tag: DW_TAG_member, name: "active_count", scope: !3356, file: !3357, line: 67, baseType: !402, size: 32, offset: 736)
!3385 = !DIDerivedType(tag: DW_TAG_member, name: "relax_count", scope: !3356, file: !3357, line: 68, baseType: !402, size: 32, offset: 768)
!3386 = !DIDerivedType(tag: DW_TAG_member, name: "expire_count", scope: !3356, file: !3357, line: 69, baseType: !402, size: 32, offset: 800)
!3387 = !DIDerivedType(tag: DW_TAG_member, name: "wakeup_count", scope: !3356, file: !3357, line: 70, baseType: !402, size: 32, offset: 832)
!3388 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !3356, file: !3357, line: 71, baseType: !357, size: 1, offset: 864, flags: DIFlagBitField, extraData: i64 864)
!3389 = !DIDerivedType(tag: DW_TAG_member, name: "autosleep_enabled", scope: !3356, file: !3357, line: 72, baseType: !357, size: 1, offset: 865, flags: DIFlagBitField, extraData: i64 864)
!3390 = !DIDerivedType(tag: DW_TAG_member, name: "wakeup_path", scope: !3339, file: !78, line: 569, baseType: !357, size: 1, offset: 320, flags: DIFlagBitField, extraData: i64 320)
!3391 = !DIDerivedType(tag: DW_TAG_member, name: "syscore", scope: !3339, file: !78, line: 570, baseType: !357, size: 1, offset: 321, flags: DIFlagBitField, extraData: i64 320)
!3392 = !DIDerivedType(tag: DW_TAG_member, name: "no_pm_callbacks", scope: !3339, file: !78, line: 571, baseType: !357, size: 1, offset: 322, flags: DIFlagBitField, extraData: i64 320)
!3393 = !DIDerivedType(tag: DW_TAG_member, name: "suspend_timer", scope: !3339, file: !78, line: 576, baseType: !3366, size: 192, offset: 352)
!3394 = !DIDerivedType(tag: DW_TAG_member, name: "timer_expires", scope: !3339, file: !78, line: 577, baseType: !402, size: 32, offset: 544)
!3395 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !3339, file: !78, line: 578, baseType: !1315, size: 128, offset: 576)
!3396 = !DIDerivedType(tag: DW_TAG_member, name: "wait_queue", scope: !3339, file: !78, line: 579, baseType: !1294, size: 96, offset: 704)
!3397 = !DIDerivedType(tag: DW_TAG_member, name: "wakeirq", scope: !3339, file: !78, line: 580, baseType: !3363, size: 32, offset: 800)
!3398 = !DIDerivedType(tag: DW_TAG_member, name: "usage_count", scope: !3339, file: !78, line: 581, baseType: !390, size: 32, offset: 832)
!3399 = !DIDerivedType(tag: DW_TAG_member, name: "child_count", scope: !3339, file: !78, line: 582, baseType: !390, size: 32, offset: 864)
!3400 = !DIDerivedType(tag: DW_TAG_member, name: "disable_depth", scope: !3339, file: !78, line: 583, baseType: !7, size: 3, offset: 896, flags: DIFlagBitField, extraData: i64 896)
!3401 = !DIDerivedType(tag: DW_TAG_member, name: "idle_notification", scope: !3339, file: !78, line: 584, baseType: !7, size: 1, offset: 899, flags: DIFlagBitField, extraData: i64 896)
!3402 = !DIDerivedType(tag: DW_TAG_member, name: "request_pending", scope: !3339, file: !78, line: 585, baseType: !7, size: 1, offset: 900, flags: DIFlagBitField, extraData: i64 896)
!3403 = !DIDerivedType(tag: DW_TAG_member, name: "deferred_resume", scope: !3339, file: !78, line: 586, baseType: !7, size: 1, offset: 901, flags: DIFlagBitField, extraData: i64 896)
!3404 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_auto", scope: !3339, file: !78, line: 587, baseType: !7, size: 1, offset: 902, flags: DIFlagBitField, extraData: i64 896)
!3405 = !DIDerivedType(tag: DW_TAG_member, name: "ignore_children", scope: !3339, file: !78, line: 588, baseType: !357, size: 1, offset: 903, flags: DIFlagBitField, extraData: i64 896)
!3406 = !DIDerivedType(tag: DW_TAG_member, name: "no_callbacks", scope: !3339, file: !78, line: 589, baseType: !7, size: 1, offset: 904, flags: DIFlagBitField, extraData: i64 896)
!3407 = !DIDerivedType(tag: DW_TAG_member, name: "irq_safe", scope: !3339, file: !78, line: 590, baseType: !7, size: 1, offset: 905, flags: DIFlagBitField, extraData: i64 896)
!3408 = !DIDerivedType(tag: DW_TAG_member, name: "use_autosuspend", scope: !3339, file: !78, line: 591, baseType: !7, size: 1, offset: 906, flags: DIFlagBitField, extraData: i64 896)
!3409 = !DIDerivedType(tag: DW_TAG_member, name: "timer_autosuspends", scope: !3339, file: !78, line: 592, baseType: !7, size: 1, offset: 907, flags: DIFlagBitField, extraData: i64 896)
!3410 = !DIDerivedType(tag: DW_TAG_member, name: "memalloc_noio", scope: !3339, file: !78, line: 593, baseType: !7, size: 1, offset: 908, flags: DIFlagBitField, extraData: i64 896)
!3411 = !DIDerivedType(tag: DW_TAG_member, name: "links_count", scope: !3339, file: !78, line: 594, baseType: !7, size: 32, offset: 928)
!3412 = !DIDerivedType(tag: DW_TAG_member, name: "request", scope: !3339, file: !78, line: 595, baseType: !77, size: 32, offset: 960)
!3413 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_status", scope: !3339, file: !78, line: 596, baseType: !85, size: 32, offset: 992)
!3414 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_error", scope: !3339, file: !78, line: 597, baseType: !206, size: 32, offset: 1024)
!3415 = !DIDerivedType(tag: DW_TAG_member, name: "autosuspend_delay", scope: !3339, file: !78, line: 598, baseType: !206, size: 32, offset: 1056)
!3416 = !DIDerivedType(tag: DW_TAG_member, name: "last_busy", scope: !3339, file: !78, line: 599, baseType: !402, size: 32, offset: 1088)
!3417 = !DIDerivedType(tag: DW_TAG_member, name: "active_jiffies", scope: !3339, file: !78, line: 600, baseType: !402, size: 32, offset: 1120)
!3418 = !DIDerivedType(tag: DW_TAG_member, name: "suspended_jiffies", scope: !3339, file: !78, line: 601, baseType: !402, size: 32, offset: 1152)
!3419 = !DIDerivedType(tag: DW_TAG_member, name: "accounting_timestamp", scope: !3339, file: !78, line: 602, baseType: !402, size: 32, offset: 1184)
!3420 = !DIDerivedType(tag: DW_TAG_member, name: "subsys_data", scope: !3339, file: !78, line: 604, baseType: !3421, size: 32, offset: 1216)
!3421 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3422, size: 32)
!3422 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "pm_subsys_data", file: !78, line: 542, size: 160, elements: !3423)
!3423 = !{!3424, !3425, !3426, !3427}
!3424 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3422, file: !78, line: 543, baseType: !242, size: 32)
!3425 = !DIDerivedType(tag: DW_TAG_member, name: "refcount", scope: !3422, file: !78, line: 544, baseType: !7, size: 32, offset: 32)
!3426 = !DIDerivedType(tag: DW_TAG_member, name: "clock_list", scope: !3422, file: !78, line: 546, baseType: !212, size: 64, offset: 64)
!3427 = !DIDerivedType(tag: DW_TAG_member, name: "domain_data", scope: !3422, file: !78, line: 549, baseType: !3428, size: 32, offset: 128)
!3428 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3429, size: 32)
!3429 = !DICompositeType(tag: DW_TAG_structure_type, name: "pm_domain_data", file: !78, line: 540, flags: DIFlagFwdDecl)
!3430 = !DIDerivedType(tag: DW_TAG_member, name: "set_latency_tolerance", scope: !3339, file: !78, line: 605, baseType: !3431, size: 32, offset: 1248)
!3431 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3432, size: 32)
!3432 = !DISubroutineType(types: !3433)
!3433 = !{null, !3153, !2929}
!3434 = !DIDerivedType(tag: DW_TAG_member, name: "qos", scope: !3339, file: !78, line: 606, baseType: !3435, size: 32, offset: 1280)
!3435 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3436, size: 32)
!3436 = !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pm_qos", file: !78, line: 606, flags: DIFlagFwdDecl)
!3437 = !DIDerivedType(tag: DW_TAG_member, name: "pm_domain", scope: !3150, file: !66, line: 910, baseType: !3438, size: 32, offset: 2176)
!3438 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3439, size: 32)
!3439 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pm_domain", file: !78, line: 626, size: 864, elements: !3440)
!3440 = !{!3441, !3442, !3446, !3447, !3448}
!3441 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !3439, file: !78, line: 627, baseType: !3216, size: 736)
!3442 = !DIDerivedType(tag: DW_TAG_member, name: "detach", scope: !3439, file: !78, line: 628, baseType: !3443, size: 32, offset: 736)
!3443 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3444, size: 32)
!3444 = !DISubroutineType(types: !3445)
!3445 = !{null, !3153, !357}
!3446 = !DIDerivedType(tag: DW_TAG_member, name: "activate", scope: !3439, file: !78, line: 629, baseType: !3219, size: 32, offset: 768)
!3447 = !DIDerivedType(tag: DW_TAG_member, name: "sync", scope: !3439, file: !78, line: 630, baseType: !3210, size: 32, offset: 800)
!3448 = !DIDerivedType(tag: DW_TAG_member, name: "dismiss", scope: !3439, file: !78, line: 631, baseType: !3210, size: 32, offset: 832)
!3449 = !DIDerivedType(tag: DW_TAG_member, name: "pins", scope: !3150, file: !66, line: 916, baseType: !3450, size: 32, offset: 2208)
!3450 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3451, size: 32)
!3451 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pin_info", file: !3452, line: 31, size: 160, elements: !3453)
!3452 = !DIFile(filename: "./include/linux/pinctrl/devinfo.h", directory: "/home/swb/ldr-linux")
!3453 = !{!3454, !3458, !3461, !3462, !3463}
!3454 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !3451, file: !3452, line: 32, baseType: !3455, size: 32)
!3455 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3456, size: 32)
!3456 = !DICompositeType(tag: DW_TAG_structure_type, name: "pinctrl", file: !3457, line: 21, flags: DIFlagFwdDecl)
!3457 = !DIFile(filename: "./include/linux/pinctrl/consumer.h", directory: "/home/swb/ldr-linux")
!3458 = !DIDerivedType(tag: DW_TAG_member, name: "default_state", scope: !3451, file: !3452, line: 33, baseType: !3459, size: 32, offset: 32)
!3459 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3460, size: 32)
!3460 = !DICompositeType(tag: DW_TAG_structure_type, name: "pinctrl_state", file: !3457, line: 22, flags: DIFlagFwdDecl)
!3461 = !DIDerivedType(tag: DW_TAG_member, name: "init_state", scope: !3451, file: !3452, line: 34, baseType: !3459, size: 32, offset: 64)
!3462 = !DIDerivedType(tag: DW_TAG_member, name: "sleep_state", scope: !3451, file: !3452, line: 36, baseType: !3459, size: 32, offset: 96)
!3463 = !DIDerivedType(tag: DW_TAG_member, name: "idle_state", scope: !3451, file: !3452, line: 37, baseType: !3459, size: 32, offset: 128)
!3464 = !DIDerivedType(tag: DW_TAG_member, name: "dma_ops", scope: !3150, file: !66, line: 925, baseType: !3465, size: 32, offset: 2240)
!3465 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3466, size: 32)
!3466 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3467)
!3467 = !DICompositeType(tag: DW_TAG_structure_type, name: "dma_map_ops", file: !66, line: 925, flags: DIFlagFwdDecl)
!3468 = !DIDerivedType(tag: DW_TAG_member, name: "dma_mask", scope: !3150, file: !66, line: 926, baseType: !3469, size: 32, offset: 2272)
!3469 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !497, size: 32)
!3470 = !DIDerivedType(tag: DW_TAG_member, name: "coherent_dma_mask", scope: !3150, file: !66, line: 927, baseType: !497, size: 64, offset: 2304)
!3471 = !DIDerivedType(tag: DW_TAG_member, name: "dma_pfn_offset", scope: !3150, file: !66, line: 932, baseType: !402, size: 32, offset: 2368)
!3472 = !DIDerivedType(tag: DW_TAG_member, name: "dma_parms", scope: !3150, file: !66, line: 934, baseType: !3473, size: 32, offset: 2400)
!3473 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3474, size: 32)
!3474 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_dma_parameters", file: !66, line: 722, size: 64, elements: !3475)
!3475 = !{!3476, !3477}
!3476 = !DIDerivedType(tag: DW_TAG_member, name: "max_segment_size", scope: !3474, file: !66, line: 727, baseType: !7, size: 32)
!3477 = !DIDerivedType(tag: DW_TAG_member, name: "segment_boundary_mask", scope: !3474, file: !66, line: 728, baseType: !402, size: 32, offset: 32)
!3478 = !DIDerivedType(tag: DW_TAG_member, name: "dma_pools", scope: !3150, file: !66, line: 936, baseType: !212, size: 64, offset: 2432)
!3479 = !DIDerivedType(tag: DW_TAG_member, name: "dma_mem", scope: !3150, file: !66, line: 938, baseType: !3480, size: 32, offset: 2496)
!3480 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3481, size: 32)
!3481 = !DICompositeType(tag: DW_TAG_structure_type, name: "dma_coherent_mem", file: !66, line: 938, flags: DIFlagFwdDecl)
!3482 = !DIDerivedType(tag: DW_TAG_member, name: "cma_area", scope: !3150, file: !66, line: 941, baseType: !3483, size: 32, offset: 2528)
!3483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3484, size: 32)
!3484 = !DICompositeType(tag: DW_TAG_structure_type, name: "cma", file: !66, line: 941, flags: DIFlagFwdDecl)
!3485 = !DIDerivedType(tag: DW_TAG_member, name: "archdata", scope: !3150, file: !66, line: 945, baseType: !3486, size: 32, offset: 2560)
!3486 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_archdata", file: !3487, line: 9, size: 32, elements: !3488)
!3487 = !DIFile(filename: "./arch/arm/include/asm/device.h", directory: "/home/swb/ldr-linux")
!3488 = !{!3489, !3490}
!3489 = !DIDerivedType(tag: DW_TAG_member, name: "dma_coherent", scope: !3486, file: !3487, line: 22, baseType: !7, size: 1, flags: DIFlagBitField, extraData: i64 0)
!3490 = !DIDerivedType(tag: DW_TAG_member, name: "dma_ops_setup", scope: !3486, file: !3487, line: 23, baseType: !7, size: 1, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!3491 = !DIDerivedType(tag: DW_TAG_member, name: "of_node", scope: !3150, file: !66, line: 947, baseType: !3492, size: 32, offset: 2592)
!3492 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3493, size: 32)
!3493 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_node", file: !3494, line: 49, size: 704, elements: !3495)
!3494 = !DIFile(filename: "./include/linux/of.h", directory: "/home/swb/ldr-linux")
!3495 = !{!3496, !3497, !3498, !3500, !3501, !3577, !3588, !3589, !3590, !3591, !3592, !3593, !3594}
!3496 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3493, file: !3494, line: 50, baseType: !231, size: 32)
!3497 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3493, file: !3494, line: 51, baseType: !231, size: 32, offset: 32)
!3498 = !DIDerivedType(tag: DW_TAG_member, name: "phandle", scope: !3493, file: !3494, line: 52, baseType: !3499, size: 32, offset: 64)
!3499 = !DIDerivedType(tag: DW_TAG_typedef, name: "phandle", file: !3494, line: 32, baseType: !261)
!3500 = !DIDerivedType(tag: DW_TAG_member, name: "full_name", scope: !3493, file: !3494, line: 53, baseType: !231, size: 32, offset: 96)
!3501 = !DIDerivedType(tag: DW_TAG_member, name: "fwnode", scope: !3493, file: !3494, line: 54, baseType: !3502, size: 64, offset: 128)
!3502 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fwnode_handle", file: !3503, line: 19, size: 64, elements: !3504)
!3503 = !DIFile(filename: "./include/linux/fwnode.h", directory: "/home/swb/ldr-linux")
!3504 = !{!3505, !3507}
!3505 = !DIDerivedType(tag: DW_TAG_member, name: "secondary", scope: !3502, file: !3503, line: 20, baseType: !3506, size: 32)
!3506 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3502, size: 32)
!3507 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !3502, file: !3503, line: 21, baseType: !3508, size: 32, offset: 32)
!3508 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3509, size: 32)
!3509 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3510)
!3510 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fwnode_operations", file: !3503, line: 70, size: 448, elements: !3511)
!3511 = !{!3512, !3516, !3517, !3523, !3527, !3531, !3536, !3540, !3544, !3548, !3561, !3562, !3563, !3567}
!3512 = !DIDerivedType(tag: DW_TAG_member, name: "get", scope: !3510, file: !3503, line: 71, baseType: !3513, size: 32)
!3513 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3514, size: 32)
!3514 = !DISubroutineType(types: !3515)
!3515 = !{null, !3506}
!3516 = !DIDerivedType(tag: DW_TAG_member, name: "put", scope: !3510, file: !3503, line: 72, baseType: !3513, size: 32, offset: 32)
!3517 = !DIDerivedType(tag: DW_TAG_member, name: "device_is_available", scope: !3510, file: !3503, line: 73, baseType: !3518, size: 32, offset: 64)
!3518 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3519, size: 32)
!3519 = !DISubroutineType(types: !3520)
!3520 = !{!357, !3521}
!3521 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3522, size: 32)
!3522 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3502)
!3523 = !DIDerivedType(tag: DW_TAG_member, name: "property_present", scope: !3510, file: !3503, line: 74, baseType: !3524, size: 32, offset: 96)
!3524 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3525, size: 32)
!3525 = !DISubroutineType(types: !3526)
!3526 = !{!357, !3521, !231}
!3527 = !DIDerivedType(tag: DW_TAG_member, name: "property_read_int_array", scope: !3510, file: !3503, line: 76, baseType: !3528, size: 32, offset: 128)
!3528 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3529, size: 32)
!3529 = !DISubroutineType(types: !3530)
!3530 = !{!206, !3521, !231, !7, !363, !340}
!3531 = !DIDerivedType(tag: DW_TAG_member, name: "property_read_string_array", scope: !3510, file: !3503, line: 81, baseType: !3532, size: 32, offset: 160)
!3532 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3533, size: 32)
!3533 = !DISubroutineType(types: !3534)
!3534 = !{!206, !3521, !231, !3535, !340}
!3535 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !231, size: 32)
!3536 = !DIDerivedType(tag: DW_TAG_member, name: "get_parent", scope: !3510, file: !3503, line: 84, baseType: !3537, size: 32, offset: 192)
!3537 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3538, size: 32)
!3538 = !DISubroutineType(types: !3539)
!3539 = !{!3506, !3521}
!3540 = !DIDerivedType(tag: DW_TAG_member, name: "get_next_child_node", scope: !3510, file: !3503, line: 86, baseType: !3541, size: 32, offset: 224)
!3541 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3542, size: 32)
!3542 = !DISubroutineType(types: !3543)
!3543 = !{!3506, !3521, !3506}
!3544 = !DIDerivedType(tag: DW_TAG_member, name: "get_named_child_node", scope: !3510, file: !3503, line: 89, baseType: !3545, size: 32, offset: 256)
!3545 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3546, size: 32)
!3546 = !DISubroutineType(types: !3547)
!3547 = !{!3506, !3521, !231}
!3548 = !DIDerivedType(tag: DW_TAG_member, name: "get_reference_args", scope: !3510, file: !3503, line: 91, baseType: !3549, size: 32, offset: 288)
!3549 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3550, size: 32)
!3550 = !DISubroutineType(types: !3551)
!3551 = !{!206, !3521, !231, !231, !7, !7, !3552}
!3552 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3553, size: 32)
!3553 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fwnode_reference_args", file: !3503, line: 44, size: 320, elements: !3554)
!3554 = !{!3555, !3556, !3557}
!3555 = !DIDerivedType(tag: DW_TAG_member, name: "fwnode", scope: !3553, file: !3503, line: 45, baseType: !3506, size: 32)
!3556 = !DIDerivedType(tag: DW_TAG_member, name: "nargs", scope: !3553, file: !3503, line: 46, baseType: !7, size: 32, offset: 32)
!3557 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !3553, file: !3503, line: 47, baseType: !3558, size: 256, offset: 64)
!3558 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 256, elements: !3559)
!3559 = !{!3560}
!3560 = !DISubrange(count: 8)
!3561 = !DIDerivedType(tag: DW_TAG_member, name: "graph_get_next_endpoint", scope: !3510, file: !3503, line: 96, baseType: !3541, size: 32, offset: 320)
!3562 = !DIDerivedType(tag: DW_TAG_member, name: "graph_get_remote_endpoint", scope: !3510, file: !3503, line: 99, baseType: !3537, size: 32, offset: 352)
!3563 = !DIDerivedType(tag: DW_TAG_member, name: "graph_get_port_parent", scope: !3510, file: !3503, line: 101, baseType: !3564, size: 32, offset: 384)
!3564 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3565, size: 32)
!3565 = !DISubroutineType(types: !3566)
!3566 = !{!3506, !3506}
!3567 = !DIDerivedType(tag: DW_TAG_member, name: "graph_parse_endpoint", scope: !3510, file: !3503, line: 102, baseType: !3568, size: 32, offset: 416)
!3568 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3569, size: 32)
!3569 = !DISubroutineType(types: !3570)
!3570 = !{!206, !3521, !3571}
!3571 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3572, size: 32)
!3572 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fwnode_endpoint", file: !3503, line: 30, size: 96, elements: !3573)
!3573 = !{!3574, !3575, !3576}
!3574 = !DIDerivedType(tag: DW_TAG_member, name: "port", scope: !3572, file: !3503, line: 31, baseType: !7, size: 32)
!3575 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !3572, file: !3503, line: 32, baseType: !7, size: 32, offset: 32)
!3576 = !DIDerivedType(tag: DW_TAG_member, name: "local_fwnode", scope: !3572, file: !3503, line: 33, baseType: !3521, size: 32, offset: 64)
!3577 = !DIDerivedType(tag: DW_TAG_member, name: "properties", scope: !3493, file: !3494, line: 56, baseType: !3578, size: 32, offset: 192)
!3578 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3579, size: 32)
!3579 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "property", file: !3494, line: 35, size: 416, elements: !3580)
!3580 = !{!3581, !3582, !3583, !3584, !3585, !3586, !3587}
!3581 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3579, file: !3494, line: 36, baseType: !296, size: 32)
!3582 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !3579, file: !3494, line: 37, baseType: !206, size: 32, offset: 32)
!3583 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !3579, file: !3494, line: 38, baseType: !363, size: 32, offset: 64)
!3584 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !3579, file: !3494, line: 39, baseType: !3578, size: 32, offset: 96)
!3585 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !3579, file: !3494, line: 40, baseType: !402, size: 32, offset: 128)
!3586 = !DIDerivedType(tag: DW_TAG_member, name: "unique_id", scope: !3579, file: !3494, line: 41, baseType: !7, size: 32, offset: 160)
!3587 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !3579, file: !3494, line: 42, baseType: !3181, size: 224, offset: 192)
!3588 = !DIDerivedType(tag: DW_TAG_member, name: "deadprops", scope: !3493, file: !3494, line: 57, baseType: !3578, size: 32, offset: 224)
!3589 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !3493, file: !3494, line: 58, baseType: !3492, size: 32, offset: 256)
!3590 = !DIDerivedType(tag: DW_TAG_member, name: "child", scope: !3493, file: !3494, line: 59, baseType: !3492, size: 32, offset: 288)
!3591 = !DIDerivedType(tag: DW_TAG_member, name: "sibling", scope: !3493, file: !3494, line: 60, baseType: !3492, size: 32, offset: 320)
!3592 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !3493, file: !3494, line: 61, baseType: !227, size: 288, offset: 352)
!3593 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !3493, file: !3494, line: 62, baseType: !402, size: 32, offset: 640)
!3594 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !3493, file: !3494, line: 63, baseType: !363, size: 32, offset: 672)
!3595 = !DIDerivedType(tag: DW_TAG_member, name: "fwnode", scope: !3150, file: !66, line: 948, baseType: !3506, size: 32, offset: 2624)
!3596 = !DIDerivedType(tag: DW_TAG_member, name: "devt", scope: !3150, file: !66, line: 950, baseType: !676, size: 32, offset: 2656)
!3597 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !3150, file: !66, line: 951, baseType: !261, size: 32, offset: 2688)
!3598 = !DIDerivedType(tag: DW_TAG_member, name: "devres_lock", scope: !3150, file: !66, line: 953, baseType: !242, size: 32, offset: 2720)
!3599 = !DIDerivedType(tag: DW_TAG_member, name: "devres_head", scope: !3150, file: !66, line: 954, baseType: !212, size: 64, offset: 2752)
!3600 = !DIDerivedType(tag: DW_TAG_member, name: "knode_class", scope: !3150, file: !66, line: 956, baseType: !3601, size: 128, offset: 2816)
!3601 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "klist_node", file: !3602, line: 39, size: 128, elements: !3603)
!3602 = !DIFile(filename: "./include/linux/klist.h", directory: "/home/swb/ldr-linux")
!3603 = !{!3604, !3605, !3606}
!3604 = !DIDerivedType(tag: DW_TAG_member, name: "n_klist", scope: !3601, file: !3602, line: 40, baseType: !363, size: 32)
!3605 = !DIDerivedType(tag: DW_TAG_member, name: "n_node", scope: !3601, file: !3602, line: 41, baseType: !212, size: 64, offset: 32)
!3606 = !DIDerivedType(tag: DW_TAG_member, name: "n_ref", scope: !3601, file: !3602, line: 42, baseType: !2874, size: 32, offset: 96)
!3607 = !DIDerivedType(tag: DW_TAG_member, name: "class", scope: !3150, file: !66, line: 957, baseType: !3608, size: 32, offset: 2944)
!3608 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3609, size: 32)
!3609 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "class", file: !66, line: 389, size: 512, elements: !3610)
!3610 = !{!3611, !3612, !3613, !3614, !3615, !3616, !3617, !3621, !3625, !3626, !3627, !3628, !3629, !3630, !3634, !3635}
!3611 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3609, file: !66, line: 390, baseType: !231, size: 32)
!3612 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3609, file: !66, line: 391, baseType: !207, size: 32, offset: 32)
!3613 = !DIDerivedType(tag: DW_TAG_member, name: "class_groups", scope: !3609, file: !66, line: 393, baseType: !3166, size: 32, offset: 64)
!3614 = !DIDerivedType(tag: DW_TAG_member, name: "dev_groups", scope: !3609, file: !66, line: 394, baseType: !3166, size: 32, offset: 96)
!3615 = !DIDerivedType(tag: DW_TAG_member, name: "dev_kobj", scope: !3609, file: !66, line: 395, baseType: !235, size: 32, offset: 128)
!3616 = !DIDerivedType(tag: DW_TAG_member, name: "dev_uevent", scope: !3609, file: !66, line: 397, baseType: !3199, size: 32, offset: 160)
!3617 = !DIDerivedType(tag: DW_TAG_member, name: "devnode", scope: !3609, file: !66, line: 398, baseType: !3618, size: 32, offset: 192)
!3618 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3619, size: 32)
!3619 = !DISubroutineType(types: !3620)
!3620 = !{!296, !3153, !3206}
!3621 = !DIDerivedType(tag: DW_TAG_member, name: "class_release", scope: !3609, file: !66, line: 400, baseType: !3622, size: 32, offset: 224)
!3622 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3623, size: 32)
!3623 = !DISubroutineType(types: !3624)
!3624 = !{null, !3608}
!3625 = !DIDerivedType(tag: DW_TAG_member, name: "dev_release", scope: !3609, file: !66, line: 401, baseType: !3210, size: 32, offset: 256)
!3626 = !DIDerivedType(tag: DW_TAG_member, name: "suspend", scope: !3609, file: !66, line: 403, baseType: !3298, size: 32, offset: 288)
!3627 = !DIDerivedType(tag: DW_TAG_member, name: "resume", scope: !3609, file: !66, line: 404, baseType: !3219, size: 32, offset: 320)
!3628 = !DIDerivedType(tag: DW_TAG_member, name: "shutdown_pre", scope: !3609, file: !66, line: 405, baseType: !3219, size: 32, offset: 352)
!3629 = !DIDerivedType(tag: DW_TAG_member, name: "ns_type", scope: !3609, file: !66, line: 407, baseType: !348, size: 32, offset: 384)
!3630 = !DIDerivedType(tag: DW_TAG_member, name: "namespace", scope: !3609, file: !66, line: 408, baseType: !3631, size: 32, offset: 416)
!3631 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3632, size: 32)
!3632 = !DISubroutineType(types: !3633)
!3633 = !{!368, !3153}
!3634 = !DIDerivedType(tag: DW_TAG_member, name: "pm", scope: !3609, file: !66, line: 410, baseType: !3214, size: 32, offset: 448)
!3635 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !3609, file: !66, line: 412, baseType: !3326, size: 32, offset: 480)
!3636 = !DIDerivedType(tag: DW_TAG_member, name: "groups", scope: !3150, file: !66, line: 958, baseType: !3166, size: 32, offset: 2976)
!3637 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !3150, file: !66, line: 960, baseType: !3210, size: 32, offset: 3008)
!3638 = !DIDerivedType(tag: DW_TAG_member, name: "iommu_group", scope: !3150, file: !66, line: 961, baseType: !3639, size: 32, offset: 3040)
!3639 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3640, size: 32)
!3640 = !DICompositeType(tag: DW_TAG_structure_type, name: "iommu_group", file: !66, line: 43, flags: DIFlagFwdDecl)
!3641 = !DIDerivedType(tag: DW_TAG_member, name: "iommu_fwspec", scope: !3150, file: !66, line: 962, baseType: !3642, size: 32, offset: 3072)
!3642 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3643, size: 32)
!3643 = !DICompositeType(tag: DW_TAG_structure_type, name: "iommu_fwspec", file: !66, line: 44, flags: DIFlagFwdDecl)
!3644 = !DIDerivedType(tag: DW_TAG_member, name: "offline_disabled", scope: !3150, file: !66, line: 964, baseType: !357, size: 1, offset: 3104, flags: DIFlagBitField, extraData: i64 3104)
!3645 = !DIDerivedType(tag: DW_TAG_member, name: "offline", scope: !3150, file: !66, line: 965, baseType: !357, size: 1, offset: 3105, flags: DIFlagBitField, extraData: i64 3104)
!3646 = !DIDerivedType(tag: DW_TAG_member, name: "of_node_reused", scope: !3150, file: !66, line: 966, baseType: !357, size: 1, offset: 3106, flags: DIFlagBitField, extraData: i64 3104)
!3647 = !DIDerivedType(tag: DW_TAG_member, name: "nr", scope: !3085, file: !123, line: 585, baseType: !206, size: 32, offset: 3648)
!3648 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3085, file: !123, line: 586, baseType: !3649, size: 384, offset: 3680)
!3649 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 384, elements: !3650)
!3650 = !{!3651}
!3651 = !DISubrange(count: 48)
!3652 = !DIDerivedType(tag: DW_TAG_member, name: "dev_released", scope: !3085, file: !123, line: 587, baseType: !1289, size: 128, offset: 4064)
!3653 = !DIDerivedType(tag: DW_TAG_member, name: "userspace_clients_lock", scope: !3085, file: !123, line: 589, baseType: !500, size: 160, offset: 4192)
!3654 = !DIDerivedType(tag: DW_TAG_member, name: "userspace_clients", scope: !3085, file: !123, line: 590, baseType: !212, size: 64, offset: 4352)
!3655 = !DIDerivedType(tag: DW_TAG_member, name: "bus_recovery_info", scope: !3085, file: !123, line: 592, baseType: !3656, size: 32, offset: 4416)
!3656 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3657, size: 32)
!3657 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_bus_recovery_info", file: !123, line: 501, size: 256, elements: !3658)
!3658 = !{!3659, !3660, !3661, !3665, !3666, !3670, !3671, !3672}
!3659 = !DIDerivedType(tag: DW_TAG_member, name: "recover_bus", scope: !3657, file: !123, line: 502, baseType: !3081, size: 32)
!3660 = !DIDerivedType(tag: DW_TAG_member, name: "get_scl", scope: !3657, file: !123, line: 504, baseType: !3081, size: 32, offset: 32)
!3661 = !DIDerivedType(tag: DW_TAG_member, name: "set_scl", scope: !3657, file: !123, line: 505, baseType: !3662, size: 32, offset: 64)
!3662 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3663, size: 32)
!3663 = !DISubroutineType(types: !3664)
!3664 = !{null, !3084, !206}
!3665 = !DIDerivedType(tag: DW_TAG_member, name: "get_sda", scope: !3657, file: !123, line: 506, baseType: !3081, size: 32, offset: 96)
!3666 = !DIDerivedType(tag: DW_TAG_member, name: "prepare_recovery", scope: !3657, file: !123, line: 508, baseType: !3667, size: 32, offset: 128)
!3667 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3668, size: 32)
!3668 = !DISubroutineType(types: !3669)
!3669 = !{null, !3084}
!3670 = !DIDerivedType(tag: DW_TAG_member, name: "unprepare_recovery", scope: !3657, file: !123, line: 509, baseType: !3667, size: 32, offset: 160)
!3671 = !DIDerivedType(tag: DW_TAG_member, name: "scl_gpio", scope: !3657, file: !123, line: 512, baseType: !206, size: 32, offset: 192)
!3672 = !DIDerivedType(tag: DW_TAG_member, name: "sda_gpio", scope: !3657, file: !123, line: 513, baseType: !206, size: 32, offset: 224)
!3673 = !DIDerivedType(tag: DW_TAG_member, name: "quirks", scope: !3085, file: !123, line: 593, baseType: !3674, size: 32, offset: 4448)
!3674 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3675, size: 32)
!3675 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3676)
!3676 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_adapter_quirks", file: !123, line: 543, size: 192, elements: !3677)
!3677 = !{!3678, !3679, !3680, !3681, !3682, !3683}
!3678 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3676, file: !123, line: 544, baseType: !497, size: 64)
!3679 = !DIDerivedType(tag: DW_TAG_member, name: "max_num_msgs", scope: !3676, file: !123, line: 545, baseType: !206, size: 32, offset: 64)
!3680 = !DIDerivedType(tag: DW_TAG_member, name: "max_write_len", scope: !3676, file: !123, line: 546, baseType: !267, size: 16, offset: 96)
!3681 = !DIDerivedType(tag: DW_TAG_member, name: "max_read_len", scope: !3676, file: !123, line: 547, baseType: !267, size: 16, offset: 112)
!3682 = !DIDerivedType(tag: DW_TAG_member, name: "max_comb_1st_msg_len", scope: !3676, file: !123, line: 548, baseType: !267, size: 16, offset: 128)
!3683 = !DIDerivedType(tag: DW_TAG_member, name: "max_comb_2nd_msg_len", scope: !3676, file: !123, line: 549, baseType: !267, size: 16, offset: 144)
!3684 = !DIDerivedType(tag: DW_TAG_member, name: "host_notify_domain", scope: !3085, file: !123, line: 595, baseType: !3685, size: 32, offset: 4480)
!3685 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3686, size: 32)
!3686 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_domain", file: !92, line: 152, size: 512, elements: !3687)
!3687 = !{!3688, !3689, !3690, !3841, !3842, !3843, !3844, !3845, !3846, !3990, !3991, !3992, !3993, !3994, !3995}
!3688 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !3686, file: !92, line: 153, baseType: !212, size: 64)
!3689 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3686, file: !92, line: 154, baseType: !231, size: 32, offset: 64)
!3690 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !3686, file: !92, line: 155, baseType: !3691, size: 32, offset: 96)
!3691 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3692, size: 32)
!3692 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3693)
!3693 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_domain_ops", file: !92, line: 98, size: 320, elements: !3694)
!3694 = !{!3695, !3699, !3710, !3715, !3719, !3726, !3730, !3734, !3836, !3837}
!3695 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !3693, file: !92, line: 99, baseType: !3696, size: 32)
!3696 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3697, size: 32)
!3697 = !DISubroutineType(types: !3698)
!3698 = !{!206, !3685, !3492, !91}
!3699 = !DIDerivedType(tag: DW_TAG_member, name: "select", scope: !3693, file: !92, line: 101, baseType: !3700, size: 32, offset: 32)
!3700 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3701, size: 32)
!3701 = !DISubroutineType(types: !3702)
!3702 = !{!206, !3685, !3703, !91}
!3703 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3704, size: 32)
!3704 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_fwspec", file: !92, line: 60, size: 576, elements: !3705)
!3705 = !{!3706, !3707, !3708}
!3706 = !DIDerivedType(tag: DW_TAG_member, name: "fwnode", scope: !3704, file: !92, line: 61, baseType: !3506, size: 32)
!3707 = !DIDerivedType(tag: DW_TAG_member, name: "param_count", scope: !3704, file: !92, line: 62, baseType: !206, size: 32, offset: 32)
!3708 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !3704, file: !92, line: 63, baseType: !3709, size: 512, offset: 64)
!3709 = !DICompositeType(tag: DW_TAG_array_type, baseType: !261, size: 512, elements: !1616)
!3710 = !DIDerivedType(tag: DW_TAG_member, name: "map", scope: !3693, file: !92, line: 103, baseType: !3711, size: 32, offset: 64)
!3711 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3712, size: 32)
!3712 = !DISubroutineType(types: !3713)
!3713 = !{!206, !3685, !7, !3714}
!3714 = !DIDerivedType(tag: DW_TAG_typedef, name: "irq_hw_number_t", file: !213, line: 173, baseType: !402)
!3715 = !DIDerivedType(tag: DW_TAG_member, name: "unmap", scope: !3693, file: !92, line: 104, baseType: !3716, size: 32, offset: 96)
!3716 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3717, size: 32)
!3717 = !DISubroutineType(types: !3718)
!3718 = !{null, !3685, !7}
!3719 = !DIDerivedType(tag: DW_TAG_member, name: "xlate", scope: !3693, file: !92, line: 105, baseType: !3720, size: 32, offset: 128)
!3720 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3721, size: 32)
!3721 = !DISubroutineType(types: !3722)
!3722 = !{!206, !3685, !3492, !3723, !7, !3725, !2286}
!3723 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3724, size: 32)
!3724 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !261)
!3725 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !402, size: 32)
!3726 = !DIDerivedType(tag: DW_TAG_member, name: "alloc", scope: !3693, file: !92, line: 111, baseType: !3727, size: 32, offset: 160)
!3727 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3728, size: 32)
!3728 = !DISubroutineType(types: !3729)
!3729 = !{!206, !3685, !7, !7, !363}
!3730 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !3693, file: !92, line: 113, baseType: !3731, size: 32, offset: 192)
!3731 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3732, size: 32)
!3732 = !DISubroutineType(types: !3733)
!3733 = !{null, !3685, !7, !7}
!3734 = !DIDerivedType(tag: DW_TAG_member, name: "activate", scope: !3693, file: !92, line: 115, baseType: !3735, size: 32, offset: 224)
!3735 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3736, size: 32)
!3736 = !DISubroutineType(types: !3737)
!3737 = !{null, !3685, !3738}
!3738 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3739, size: 32)
!3739 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_data", file: !109, line: 177, size: 256, elements: !3740)
!3740 = !{!3741, !3742, !3743, !3744, !3755, !3833, !3834, !3835}
!3741 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !3739, file: !109, line: 178, baseType: !261, size: 32)
!3742 = !DIDerivedType(tag: DW_TAG_member, name: "irq", scope: !3739, file: !109, line: 179, baseType: !7, size: 32, offset: 32)
!3743 = !DIDerivedType(tag: DW_TAG_member, name: "hwirq", scope: !3739, file: !109, line: 180, baseType: !402, size: 32, offset: 64)
!3744 = !DIDerivedType(tag: DW_TAG_member, name: "common", scope: !3739, file: !109, line: 181, baseType: !3745, size: 32, offset: 96)
!3745 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3746, size: 32)
!3746 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_common_data", file: !109, line: 147, size: 160, elements: !3747)
!3747 = !{!3748, !3749, !3750, !3753, !3754}
!3748 = !DIDerivedType(tag: DW_TAG_member, name: "state_use_accessors", scope: !3746, file: !109, line: 148, baseType: !7, size: 32)
!3749 = !DIDerivedType(tag: DW_TAG_member, name: "handler_data", scope: !3746, file: !109, line: 152, baseType: !363, size: 32, offset: 32)
!3750 = !DIDerivedType(tag: DW_TAG_member, name: "msi_desc", scope: !3746, file: !109, line: 153, baseType: !3751, size: 32, offset: 64)
!3751 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3752, size: 32)
!3752 = !DICompositeType(tag: DW_TAG_structure_type, name: "msi_desc", file: !109, line: 129, flags: DIFlagFwdDecl)
!3753 = !DIDerivedType(tag: DW_TAG_member, name: "affinity", scope: !3746, file: !109, line: 154, baseType: !1260, size: 32, offset: 96)
!3754 = !DIDerivedType(tag: DW_TAG_member, name: "effective_affinity", scope: !3746, file: !109, line: 156, baseType: !1260, size: 32, offset: 128)
!3755 = !DIDerivedType(tag: DW_TAG_member, name: "chip", scope: !3739, file: !109, line: 182, baseType: !3756, size: 32, offset: 128)
!3756 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3757, size: 32)
!3757 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_chip", file: !109, line: 434, size: 1088, elements: !3758)
!3758 = !{!3759, !3760, !3761, !3765, !3769, !3770, !3771, !3772, !3773, !3774, !3775, !3776, !3782, !3786, !3790, !3791, !3792, !3793, !3794, !3795, !3796, !3797, !3798, !3799, !3803, !3804, !3805, !3811, !3812, !3816, !3820, !3824, !3828, !3832}
!3759 = !DIDerivedType(tag: DW_TAG_member, name: "parent_device", scope: !3757, file: !109, line: 435, baseType: !3153, size: 32)
!3760 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3757, file: !109, line: 436, baseType: !231, size: 32, offset: 32)
!3761 = !DIDerivedType(tag: DW_TAG_member, name: "irq_startup", scope: !3757, file: !109, line: 437, baseType: !3762, size: 32, offset: 64)
!3762 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3763, size: 32)
!3763 = !DISubroutineType(types: !3764)
!3764 = !{!7, !3738}
!3765 = !DIDerivedType(tag: DW_TAG_member, name: "irq_shutdown", scope: !3757, file: !109, line: 438, baseType: !3766, size: 32, offset: 96)
!3766 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3767, size: 32)
!3767 = !DISubroutineType(types: !3768)
!3768 = !{null, !3738}
!3769 = !DIDerivedType(tag: DW_TAG_member, name: "irq_enable", scope: !3757, file: !109, line: 439, baseType: !3766, size: 32, offset: 128)
!3770 = !DIDerivedType(tag: DW_TAG_member, name: "irq_disable", scope: !3757, file: !109, line: 440, baseType: !3766, size: 32, offset: 160)
!3771 = !DIDerivedType(tag: DW_TAG_member, name: "irq_ack", scope: !3757, file: !109, line: 442, baseType: !3766, size: 32, offset: 192)
!3772 = !DIDerivedType(tag: DW_TAG_member, name: "irq_mask", scope: !3757, file: !109, line: 443, baseType: !3766, size: 32, offset: 224)
!3773 = !DIDerivedType(tag: DW_TAG_member, name: "irq_mask_ack", scope: !3757, file: !109, line: 444, baseType: !3766, size: 32, offset: 256)
!3774 = !DIDerivedType(tag: DW_TAG_member, name: "irq_unmask", scope: !3757, file: !109, line: 445, baseType: !3766, size: 32, offset: 288)
!3775 = !DIDerivedType(tag: DW_TAG_member, name: "irq_eoi", scope: !3757, file: !109, line: 446, baseType: !3766, size: 32, offset: 320)
!3776 = !DIDerivedType(tag: DW_TAG_member, name: "irq_set_affinity", scope: !3757, file: !109, line: 448, baseType: !3777, size: 32, offset: 352)
!3777 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3778, size: 32)
!3778 = !DISubroutineType(types: !3779)
!3779 = !{!206, !3738, !3780, !357}
!3780 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3781, size: 32)
!3781 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1127)
!3782 = !DIDerivedType(tag: DW_TAG_member, name: "irq_retrigger", scope: !3757, file: !109, line: 449, baseType: !3783, size: 32, offset: 384)
!3783 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3784, size: 32)
!3784 = !DISubroutineType(types: !3785)
!3785 = !{!206, !3738}
!3786 = !DIDerivedType(tag: DW_TAG_member, name: "irq_set_type", scope: !3757, file: !109, line: 450, baseType: !3787, size: 32, offset: 416)
!3787 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3788, size: 32)
!3788 = !DISubroutineType(types: !3789)
!3789 = !{!206, !3738, !7}
!3790 = !DIDerivedType(tag: DW_TAG_member, name: "irq_set_wake", scope: !3757, file: !109, line: 451, baseType: !3787, size: 32, offset: 448)
!3791 = !DIDerivedType(tag: DW_TAG_member, name: "irq_bus_lock", scope: !3757, file: !109, line: 453, baseType: !3766, size: 32, offset: 480)
!3792 = !DIDerivedType(tag: DW_TAG_member, name: "irq_bus_sync_unlock", scope: !3757, file: !109, line: 454, baseType: !3766, size: 32, offset: 512)
!3793 = !DIDerivedType(tag: DW_TAG_member, name: "irq_cpu_online", scope: !3757, file: !109, line: 456, baseType: !3766, size: 32, offset: 544)
!3794 = !DIDerivedType(tag: DW_TAG_member, name: "irq_cpu_offline", scope: !3757, file: !109, line: 457, baseType: !3766, size: 32, offset: 576)
!3795 = !DIDerivedType(tag: DW_TAG_member, name: "irq_suspend", scope: !3757, file: !109, line: 459, baseType: !3766, size: 32, offset: 608)
!3796 = !DIDerivedType(tag: DW_TAG_member, name: "irq_resume", scope: !3757, file: !109, line: 460, baseType: !3766, size: 32, offset: 640)
!3797 = !DIDerivedType(tag: DW_TAG_member, name: "irq_pm_shutdown", scope: !3757, file: !109, line: 461, baseType: !3766, size: 32, offset: 672)
!3798 = !DIDerivedType(tag: DW_TAG_member, name: "irq_calc_mask", scope: !3757, file: !109, line: 463, baseType: !3766, size: 32, offset: 704)
!3799 = !DIDerivedType(tag: DW_TAG_member, name: "irq_print_chip", scope: !3757, file: !109, line: 465, baseType: !3800, size: 32, offset: 736)
!3800 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3801, size: 32)
!3801 = !DISubroutineType(types: !3802)
!3802 = !{null, !3738, !483}
!3803 = !DIDerivedType(tag: DW_TAG_member, name: "irq_request_resources", scope: !3757, file: !109, line: 466, baseType: !3783, size: 32, offset: 768)
!3804 = !DIDerivedType(tag: DW_TAG_member, name: "irq_release_resources", scope: !3757, file: !109, line: 467, baseType: !3766, size: 32, offset: 800)
!3805 = !DIDerivedType(tag: DW_TAG_member, name: "irq_compose_msi_msg", scope: !3757, file: !109, line: 469, baseType: !3806, size: 32, offset: 832)
!3806 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3807, size: 32)
!3807 = !DISubroutineType(types: !3808)
!3808 = !{null, !3738, !3809}
!3809 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3810, size: 32)
!3810 = !DICompositeType(tag: DW_TAG_structure_type, name: "msi_msg", file: !109, line: 34, flags: DIFlagFwdDecl)
!3811 = !DIDerivedType(tag: DW_TAG_member, name: "irq_write_msi_msg", scope: !3757, file: !109, line: 470, baseType: !3806, size: 32, offset: 864)
!3812 = !DIDerivedType(tag: DW_TAG_member, name: "irq_get_irqchip_state", scope: !3757, file: !109, line: 472, baseType: !3813, size: 32, offset: 896)
!3813 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3814, size: 32)
!3814 = !DISubroutineType(types: !3815)
!3815 = !{!206, !3738, !101, !1943}
!3816 = !DIDerivedType(tag: DW_TAG_member, name: "irq_set_irqchip_state", scope: !3757, file: !109, line: 473, baseType: !3817, size: 32, offset: 928)
!3817 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3818, size: 32)
!3818 = !DISubroutineType(types: !3819)
!3819 = !{!206, !3738, !101, !357}
!3820 = !DIDerivedType(tag: DW_TAG_member, name: "irq_set_vcpu_affinity", scope: !3757, file: !109, line: 475, baseType: !3821, size: 32, offset: 960)
!3821 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3822, size: 32)
!3822 = !DISubroutineType(types: !3823)
!3823 = !{!206, !3738, !363}
!3824 = !DIDerivedType(tag: DW_TAG_member, name: "ipi_send_single", scope: !3757, file: !109, line: 477, baseType: !3825, size: 32, offset: 992)
!3825 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3826, size: 32)
!3826 = !DISubroutineType(types: !3827)
!3827 = !{null, !3738, !7}
!3828 = !DIDerivedType(tag: DW_TAG_member, name: "ipi_send_mask", scope: !3757, file: !109, line: 478, baseType: !3829, size: 32, offset: 1024)
!3829 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3830, size: 32)
!3830 = !DISubroutineType(types: !3831)
!3831 = !{null, !3738, !3780}
!3832 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3757, file: !109, line: 480, baseType: !402, size: 32, offset: 1056)
!3833 = !DIDerivedType(tag: DW_TAG_member, name: "domain", scope: !3739, file: !109, line: 183, baseType: !3685, size: 32, offset: 160)
!3834 = !DIDerivedType(tag: DW_TAG_member, name: "parent_data", scope: !3739, file: !109, line: 185, baseType: !3738, size: 32, offset: 192)
!3835 = !DIDerivedType(tag: DW_TAG_member, name: "chip_data", scope: !3739, file: !109, line: 187, baseType: !363, size: 32, offset: 224)
!3836 = !DIDerivedType(tag: DW_TAG_member, name: "deactivate", scope: !3693, file: !92, line: 116, baseType: !3735, size: 32, offset: 256)
!3837 = !DIDerivedType(tag: DW_TAG_member, name: "translate", scope: !3693, file: !92, line: 117, baseType: !3838, size: 32, offset: 288)
!3838 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3839, size: 32)
!3839 = !DISubroutineType(types: !3840)
!3840 = !{!206, !3685, !3703, !3725, !2286}
!3841 = !DIDerivedType(tag: DW_TAG_member, name: "host_data", scope: !3686, file: !92, line: 156, baseType: !363, size: 32, offset: 128)
!3842 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3686, file: !92, line: 157, baseType: !7, size: 32, offset: 160)
!3843 = !DIDerivedType(tag: DW_TAG_member, name: "mapcount", scope: !3686, file: !92, line: 158, baseType: !7, size: 32, offset: 192)
!3844 = !DIDerivedType(tag: DW_TAG_member, name: "fwnode", scope: !3686, file: !92, line: 161, baseType: !3506, size: 32, offset: 224)
!3845 = !DIDerivedType(tag: DW_TAG_member, name: "bus_token", scope: !3686, file: !92, line: 162, baseType: !91, size: 32, offset: 256)
!3846 = !DIDerivedType(tag: DW_TAG_member, name: "gc", scope: !3686, file: !92, line: 163, baseType: !3847, size: 32, offset: 288)
!3847 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3848, size: 32)
!3848 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_domain_chip_generic", file: !109, line: 1005, size: 160, elements: !3849)
!3849 = !{!3850, !3851, !3852, !3853, !3854, !3855}
!3850 = !DIDerivedType(tag: DW_TAG_member, name: "irqs_per_chip", scope: !3848, file: !109, line: 1006, baseType: !7, size: 32)
!3851 = !DIDerivedType(tag: DW_TAG_member, name: "num_chips", scope: !3848, file: !109, line: 1007, baseType: !7, size: 32, offset: 32)
!3852 = !DIDerivedType(tag: DW_TAG_member, name: "irq_flags_to_clear", scope: !3848, file: !109, line: 1008, baseType: !7, size: 32, offset: 64)
!3853 = !DIDerivedType(tag: DW_TAG_member, name: "irq_flags_to_set", scope: !3848, file: !109, line: 1009, baseType: !7, size: 32, offset: 96)
!3854 = !DIDerivedType(tag: DW_TAG_member, name: "gc_flags", scope: !3848, file: !109, line: 1010, baseType: !108, size: 32, offset: 128)
!3855 = !DIDerivedType(tag: DW_TAG_member, name: "gc", scope: !3848, file: !109, line: 1011, baseType: !3856, offset: 160)
!3856 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3857, elements: !1609)
!3857 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3858, size: 32)
!3858 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_chip_generic", file: !109, line: 955, size: 640, elements: !3859)
!3859 = !{!3860, !3861, !3862, !3866, !3870, !3874, !3875, !3876, !3877, !3878, !3879, !3880, !3881, !3882, !3883, !3884, !3885, !3886, !3887, !3888}
!3860 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3858, file: !109, line: 956, baseType: !974, size: 32)
!3861 = !DIDerivedType(tag: DW_TAG_member, name: "reg_base", scope: !3858, file: !109, line: 957, baseType: !363, size: 32, offset: 32)
!3862 = !DIDerivedType(tag: DW_TAG_member, name: "reg_readl", scope: !3858, file: !109, line: 958, baseType: !3863, size: 32, offset: 64)
!3863 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3864, size: 32)
!3864 = !DISubroutineType(types: !3865)
!3865 = !{!261, !363}
!3866 = !DIDerivedType(tag: DW_TAG_member, name: "reg_writel", scope: !3858, file: !109, line: 959, baseType: !3867, size: 32, offset: 96)
!3867 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3868, size: 32)
!3868 = !DISubroutineType(types: !3869)
!3869 = !{null, !261, !363}
!3870 = !DIDerivedType(tag: DW_TAG_member, name: "suspend", scope: !3858, file: !109, line: 960, baseType: !3871, size: 32, offset: 128)
!3871 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3872, size: 32)
!3872 = !DISubroutineType(types: !3873)
!3873 = !{null, !3857}
!3874 = !DIDerivedType(tag: DW_TAG_member, name: "resume", scope: !3858, file: !109, line: 961, baseType: !3871, size: 32, offset: 160)
!3875 = !DIDerivedType(tag: DW_TAG_member, name: "irq_base", scope: !3858, file: !109, line: 962, baseType: !7, size: 32, offset: 192)
!3876 = !DIDerivedType(tag: DW_TAG_member, name: "irq_cnt", scope: !3858, file: !109, line: 963, baseType: !7, size: 32, offset: 224)
!3877 = !DIDerivedType(tag: DW_TAG_member, name: "mask_cache", scope: !3858, file: !109, line: 964, baseType: !261, size: 32, offset: 256)
!3878 = !DIDerivedType(tag: DW_TAG_member, name: "type_cache", scope: !3858, file: !109, line: 965, baseType: !261, size: 32, offset: 288)
!3879 = !DIDerivedType(tag: DW_TAG_member, name: "polarity_cache", scope: !3858, file: !109, line: 966, baseType: !261, size: 32, offset: 320)
!3880 = !DIDerivedType(tag: DW_TAG_member, name: "wake_enabled", scope: !3858, file: !109, line: 967, baseType: !261, size: 32, offset: 352)
!3881 = !DIDerivedType(tag: DW_TAG_member, name: "wake_active", scope: !3858, file: !109, line: 968, baseType: !261, size: 32, offset: 384)
!3882 = !DIDerivedType(tag: DW_TAG_member, name: "num_ct", scope: !3858, file: !109, line: 969, baseType: !7, size: 32, offset: 416)
!3883 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !3858, file: !109, line: 970, baseType: !363, size: 32, offset: 448)
!3884 = !DIDerivedType(tag: DW_TAG_member, name: "installed", scope: !3858, file: !109, line: 971, baseType: !402, size: 32, offset: 480)
!3885 = !DIDerivedType(tag: DW_TAG_member, name: "unused", scope: !3858, file: !109, line: 972, baseType: !402, size: 32, offset: 512)
!3886 = !DIDerivedType(tag: DW_TAG_member, name: "domain", scope: !3858, file: !109, line: 973, baseType: !3685, size: 32, offset: 544)
!3887 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !3858, file: !109, line: 974, baseType: !212, size: 64, offset: 576)
!3888 = !DIDerivedType(tag: DW_TAG_member, name: "chip_types", scope: !3858, file: !109, line: 975, baseType: !3889, offset: 640)
!3889 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3890, elements: !1609)
!3890 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_chip_type", file: !109, line: 913, size: 1440, elements: !3891)
!3891 = !{!3892, !3893, !3903, !3987, !3988, !3989}
!3892 = !DIDerivedType(tag: DW_TAG_member, name: "chip", scope: !3890, file: !109, line: 914, baseType: !3757, size: 1088)
!3893 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !3890, file: !109, line: 915, baseType: !3894, size: 224, offset: 1088)
!3894 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_chip_regs", file: !109, line: 890, size: 224, elements: !3895)
!3895 = !{!3896, !3897, !3898, !3899, !3900, !3901, !3902}
!3896 = !DIDerivedType(tag: DW_TAG_member, name: "enable", scope: !3894, file: !109, line: 891, baseType: !402, size: 32)
!3897 = !DIDerivedType(tag: DW_TAG_member, name: "disable", scope: !3894, file: !109, line: 892, baseType: !402, size: 32, offset: 32)
!3898 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !3894, file: !109, line: 893, baseType: !402, size: 32, offset: 64)
!3899 = !DIDerivedType(tag: DW_TAG_member, name: "ack", scope: !3894, file: !109, line: 894, baseType: !402, size: 32, offset: 96)
!3900 = !DIDerivedType(tag: DW_TAG_member, name: "eoi", scope: !3894, file: !109, line: 895, baseType: !402, size: 32, offset: 128)
!3901 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3894, file: !109, line: 896, baseType: !402, size: 32, offset: 160)
!3902 = !DIDerivedType(tag: DW_TAG_member, name: "polarity", scope: !3894, file: !109, line: 897, baseType: !402, size: 32, offset: 192)
!3903 = !DIDerivedType(tag: DW_TAG_member, name: "handler", scope: !3890, file: !109, line: 916, baseType: !3904, size: 32, offset: 1312)
!3904 = !DIDerivedType(tag: DW_TAG_typedef, name: "irq_flow_handler_t", file: !3905, line: 12, baseType: !3906)
!3905 = !DIFile(filename: "./include/linux/irqhandler.h", directory: "/home/swb/ldr-linux")
!3906 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3907, size: 32)
!3907 = !DISubroutineType(types: !3908)
!3908 = !{null, !3909}
!3909 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3910, size: 32)
!3910 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_desc", file: !3911, line: 55, size: 2048, align: 512, elements: !3912)
!3911 = !DIFile(filename: "./include/linux/irqdesc.h", directory: "/home/swb/ldr-linux")
!3912 = !{!3913, !3914, !3915, !3916, !3917, !3941, !3942, !3943, !3944, !3945, !3946, !3947, !3948, !3949, !3950, !3951, !3953, !3954, !3955, !3973, !3974, !3975, !3976, !3977, !3978, !3979, !3980, !3981, !3982, !3983, !3984, !3985, !3986}
!3913 = !DIDerivedType(tag: DW_TAG_member, name: "irq_common_data", scope: !3910, file: !3911, line: 56, baseType: !3746, size: 160)
!3914 = !DIDerivedType(tag: DW_TAG_member, name: "irq_data", scope: !3910, file: !3911, line: 57, baseType: !3739, size: 256, offset: 160)
!3915 = !DIDerivedType(tag: DW_TAG_member, name: "kstat_irqs", scope: !3910, file: !3911, line: 58, baseType: !2286, size: 32, offset: 416)
!3916 = !DIDerivedType(tag: DW_TAG_member, name: "handle_irq", scope: !3910, file: !3911, line: 59, baseType: !3904, size: 32, offset: 448)
!3917 = !DIDerivedType(tag: DW_TAG_member, name: "action", scope: !3910, file: !3911, line: 63, baseType: !3918, size: 32, offset: 480)
!3918 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3919, size: 32)
!3919 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irqaction", file: !102, line: 112, size: 512, align: 512, elements: !3920)
!3920 = !{!3921, !3927, !3928, !3929, !3930, !3931, !3932, !3933, !3934, !3935, !3936, !3937, !3938}
!3921 = !DIDerivedType(tag: DW_TAG_member, name: "handler", scope: !3919, file: !102, line: 113, baseType: !3922, size: 32)
!3922 = !DIDerivedType(tag: DW_TAG_typedef, name: "irq_handler_t", file: !102, line: 94, baseType: !3923)
!3923 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3924, size: 32)
!3924 = !DISubroutineType(types: !3925)
!3925 = !{!3926, !206, !363}
!3926 = !DIDerivedType(tag: DW_TAG_typedef, name: "irqreturn_t", file: !117, line: 17, baseType: !116)
!3927 = !DIDerivedType(tag: DW_TAG_member, name: "dev_id", scope: !3919, file: !102, line: 114, baseType: !363, size: 32, offset: 32)
!3928 = !DIDerivedType(tag: DW_TAG_member, name: "percpu_dev_id", scope: !3919, file: !102, line: 115, baseType: !363, size: 32, offset: 64)
!3929 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !3919, file: !102, line: 116, baseType: !3918, size: 32, offset: 96)
!3930 = !DIDerivedType(tag: DW_TAG_member, name: "thread_fn", scope: !3919, file: !102, line: 117, baseType: !3922, size: 32, offset: 128)
!3931 = !DIDerivedType(tag: DW_TAG_member, name: "thread", scope: !3919, file: !102, line: 118, baseType: !977, size: 32, offset: 160)
!3932 = !DIDerivedType(tag: DW_TAG_member, name: "secondary", scope: !3919, file: !102, line: 119, baseType: !3918, size: 32, offset: 192)
!3933 = !DIDerivedType(tag: DW_TAG_member, name: "irq", scope: !3919, file: !102, line: 120, baseType: !7, size: 32, offset: 224)
!3934 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3919, file: !102, line: 121, baseType: !7, size: 32, offset: 256)
!3935 = !DIDerivedType(tag: DW_TAG_member, name: "thread_flags", scope: !3919, file: !102, line: 122, baseType: !402, size: 32, offset: 288)
!3936 = !DIDerivedType(tag: DW_TAG_member, name: "thread_mask", scope: !3919, file: !102, line: 123, baseType: !402, size: 32, offset: 320)
!3937 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3919, file: !102, line: 124, baseType: !231, size: 32, offset: 352)
!3938 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !3919, file: !102, line: 125, baseType: !3939, size: 32, offset: 384)
!3939 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3940, size: 32)
!3940 = !DICompositeType(tag: DW_TAG_structure_type, name: "proc_dir_entry", file: !102, line: 125, flags: DIFlagFwdDecl)
!3941 = !DIDerivedType(tag: DW_TAG_member, name: "status_use_accessors", scope: !3910, file: !3911, line: 64, baseType: !7, size: 32, offset: 512)
!3942 = !DIDerivedType(tag: DW_TAG_member, name: "core_internal_state__do_not_mess_with_it", scope: !3910, file: !3911, line: 65, baseType: !7, size: 32, offset: 544)
!3943 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !3910, file: !3911, line: 66, baseType: !7, size: 32, offset: 576)
!3944 = !DIDerivedType(tag: DW_TAG_member, name: "wake_depth", scope: !3910, file: !3911, line: 67, baseType: !7, size: 32, offset: 608)
!3945 = !DIDerivedType(tag: DW_TAG_member, name: "irq_count", scope: !3910, file: !3911, line: 68, baseType: !7, size: 32, offset: 640)
!3946 = !DIDerivedType(tag: DW_TAG_member, name: "last_unhandled", scope: !3910, file: !3911, line: 69, baseType: !402, size: 32, offset: 672)
!3947 = !DIDerivedType(tag: DW_TAG_member, name: "irqs_unhandled", scope: !3910, file: !3911, line: 70, baseType: !7, size: 32, offset: 704)
!3948 = !DIDerivedType(tag: DW_TAG_member, name: "threads_handled", scope: !3910, file: !3911, line: 71, baseType: !390, size: 32, offset: 736)
!3949 = !DIDerivedType(tag: DW_TAG_member, name: "threads_handled_last", scope: !3910, file: !3911, line: 72, baseType: !206, size: 32, offset: 768)
!3950 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3910, file: !3911, line: 73, baseType: !974, size: 32, offset: 800)
!3951 = !DIDerivedType(tag: DW_TAG_member, name: "percpu_enabled", scope: !3910, file: !3911, line: 74, baseType: !3952, size: 32, offset: 832)
!3952 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1127, size: 32)
!3953 = !DIDerivedType(tag: DW_TAG_member, name: "percpu_affinity", scope: !3910, file: !3911, line: 75, baseType: !3780, size: 32, offset: 864)
!3954 = !DIDerivedType(tag: DW_TAG_member, name: "affinity_hint", scope: !3910, file: !3911, line: 77, baseType: !3780, size: 32, offset: 896)
!3955 = !DIDerivedType(tag: DW_TAG_member, name: "affinity_notify", scope: !3910, file: !3911, line: 78, baseType: !3956, size: 32, offset: 928)
!3956 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3957, size: 32)
!3957 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_affinity_notify", file: !102, line: 238, size: 256, elements: !3958)
!3958 = !{!3959, !3960, !3961, !3962, !3968}
!3959 = !DIDerivedType(tag: DW_TAG_member, name: "irq", scope: !3957, file: !102, line: 239, baseType: !7, size: 32)
!3960 = !DIDerivedType(tag: DW_TAG_member, name: "kref", scope: !3957, file: !102, line: 240, baseType: !2874, size: 32, offset: 32)
!3961 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !3957, file: !102, line: 241, baseType: !1315, size: 128, offset: 64)
!3962 = !DIDerivedType(tag: DW_TAG_member, name: "notify", scope: !3957, file: !102, line: 242, baseType: !3963, size: 32, offset: 192)
!3963 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3964, size: 32)
!3964 = !DISubroutineType(types: !3965)
!3965 = !{null, !3956, !3966}
!3966 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3967, size: 32)
!3967 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1125)
!3968 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !3957, file: !102, line: 243, baseType: !3969, size: 32, offset: 224)
!3969 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3970, size: 32)
!3970 = !DISubroutineType(types: !3971)
!3971 = !{null, !3972}
!3972 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2874, size: 32)
!3973 = !DIDerivedType(tag: DW_TAG_member, name: "threads_oneshot", scope: !3910, file: !3911, line: 83, baseType: !402, size: 32, offset: 960)
!3974 = !DIDerivedType(tag: DW_TAG_member, name: "threads_active", scope: !3910, file: !3911, line: 84, baseType: !390, size: 32, offset: 992)
!3975 = !DIDerivedType(tag: DW_TAG_member, name: "wait_for_threads", scope: !3910, file: !3911, line: 85, baseType: !1294, size: 96, offset: 1024)
!3976 = !DIDerivedType(tag: DW_TAG_member, name: "nr_actions", scope: !3910, file: !3911, line: 87, baseType: !7, size: 32, offset: 1120)
!3977 = !DIDerivedType(tag: DW_TAG_member, name: "no_suspend_depth", scope: !3910, file: !3911, line: 88, baseType: !7, size: 32, offset: 1152)
!3978 = !DIDerivedType(tag: DW_TAG_member, name: "cond_suspend_depth", scope: !3910, file: !3911, line: 89, baseType: !7, size: 32, offset: 1184)
!3979 = !DIDerivedType(tag: DW_TAG_member, name: "force_resume_depth", scope: !3910, file: !3911, line: 90, baseType: !7, size: 32, offset: 1216)
!3980 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !3910, file: !3911, line: 93, baseType: !3939, size: 32, offset: 1248)
!3981 = !DIDerivedType(tag: DW_TAG_member, name: "rcu", scope: !3910, file: !3911, line: 99, baseType: !452, size: 64, align: 32, offset: 1280)
!3982 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !3910, file: !3911, line: 100, baseType: !227, size: 288, offset: 1344)
!3983 = !DIDerivedType(tag: DW_TAG_member, name: "request_mutex", scope: !3910, file: !3911, line: 102, baseType: !500, size: 160, offset: 1632)
!3984 = !DIDerivedType(tag: DW_TAG_member, name: "parent_irq", scope: !3910, file: !3911, line: 103, baseType: !206, size: 32, offset: 1792)
!3985 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3910, file: !3911, line: 104, baseType: !207, size: 32, offset: 1824)
!3986 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3910, file: !3911, line: 105, baseType: !231, size: 32, offset: 1856)
!3987 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3890, file: !109, line: 917, baseType: !261, size: 32, offset: 1344)
!3988 = !DIDerivedType(tag: DW_TAG_member, name: "mask_cache_priv", scope: !3890, file: !109, line: 918, baseType: !261, size: 32, offset: 1376)
!3989 = !DIDerivedType(tag: DW_TAG_member, name: "mask_cache", scope: !3890, file: !109, line: 919, baseType: !1369, size: 32, offset: 1408)
!3990 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !3686, file: !92, line: 165, baseType: !3685, size: 32, offset: 320)
!3991 = !DIDerivedType(tag: DW_TAG_member, name: "hwirq_max", scope: !3686, file: !92, line: 172, baseType: !3714, size: 32, offset: 352)
!3992 = !DIDerivedType(tag: DW_TAG_member, name: "revmap_direct_max_irq", scope: !3686, file: !92, line: 173, baseType: !7, size: 32, offset: 384)
!3993 = !DIDerivedType(tag: DW_TAG_member, name: "revmap_size", scope: !3686, file: !92, line: 174, baseType: !7, size: 32, offset: 416)
!3994 = !DIDerivedType(tag: DW_TAG_member, name: "revmap_tree", scope: !3686, file: !92, line: 175, baseType: !430, size: 64, offset: 448)
!3995 = !DIDerivedType(tag: DW_TAG_member, name: "linear_revmap", scope: !3686, file: !92, line: 176, baseType: !3996, offset: 512)
!3996 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, elements: !3997)
!3997 = !{!3998}
!3998 = !DISubrange(count: -1)
!3999 = !DIDerivedType(tag: DW_TAG_member, name: "probe", scope: !3077, file: !123, line: 184, baseType: !4000, size: 32, offset: 64)
!4000 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4001, size: 32)
!4001 = !DISubroutineType(types: !4002)
!4002 = !{!206, !4003, !4016}
!4003 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4004, size: 32)
!4004 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_client", file: !123, line: 241, size: 3520, elements: !4005)
!4005 = !{!4006, !4007, !4008, !4012, !4013, !4014, !4015}
!4006 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4004, file: !123, line: 242, baseType: !268, size: 16)
!4007 = !DIDerivedType(tag: DW_TAG_member, name: "addr", scope: !4004, file: !123, line: 243, baseType: !268, size: 16, offset: 16)
!4008 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4004, file: !123, line: 246, baseType: !4009, size: 160, offset: 32)
!4009 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 160, elements: !4010)
!4010 = !{!4011}
!4011 = !DISubrange(count: 20)
!4012 = !DIDerivedType(tag: DW_TAG_member, name: "adapter", scope: !4004, file: !123, line: 247, baseType: !3084, size: 32, offset: 192)
!4013 = !DIDerivedType(tag: DW_TAG_member, name: "dev", scope: !4004, file: !123, line: 248, baseType: !3150, size: 3136, offset: 256)
!4014 = !DIDerivedType(tag: DW_TAG_member, name: "irq", scope: !4004, file: !123, line: 249, baseType: !206, size: 32, offset: 3392)
!4015 = !DIDerivedType(tag: DW_TAG_member, name: "detected", scope: !4004, file: !123, line: 250, baseType: !212, size: 64, offset: 3424)
!4016 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4017, size: 32)
!4017 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4018)
!4018 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_device_id", file: !3272, line: 430, size: 192, elements: !4019)
!4019 = !{!4020, !4021}
!4020 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4018, file: !3272, line: 431, baseType: !4009, size: 160)
!4021 = !DIDerivedType(tag: DW_TAG_member, name: "driver_data", scope: !4018, file: !3272, line: 432, baseType: !3291, size: 32, offset: 160)
!4022 = !DIDerivedType(tag: DW_TAG_member, name: "remove", scope: !3077, file: !123, line: 185, baseType: !4023, size: 32, offset: 96)
!4023 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4024, size: 32)
!4024 = !DISubroutineType(types: !4025)
!4025 = !{!206, !4003}
!4026 = !DIDerivedType(tag: DW_TAG_member, name: "probe_new", scope: !3077, file: !123, line: 190, baseType: !4023, size: 32, offset: 128)
!4027 = !DIDerivedType(tag: DW_TAG_member, name: "shutdown", scope: !3077, file: !123, line: 193, baseType: !4028, size: 32, offset: 160)
!4028 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4029, size: 32)
!4029 = !DISubroutineType(types: !4030)
!4030 = !{null, !4003}
!4031 = !DIDerivedType(tag: DW_TAG_member, name: "alert", scope: !3077, file: !123, line: 202, baseType: !4032, size: 32, offset: 192)
!4032 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4033, size: 32)
!4033 = !DISubroutineType(types: !4034)
!4034 = !{null, !4003, !122, !7}
!4035 = !DIDerivedType(tag: DW_TAG_member, name: "command", scope: !3077, file: !123, line: 208, baseType: !4036, size: 32, offset: 224)
!4036 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4037, size: 32)
!4037 = !DISubroutineType(types: !4038)
!4038 = !{!206, !4003, !7, !363}
!4039 = !DIDerivedType(tag: DW_TAG_member, name: "driver", scope: !3077, file: !123, line: 210, baseType: !3260, size: 512, offset: 256)
!4040 = !DIDerivedType(tag: DW_TAG_member, name: "id_table", scope: !3077, file: !123, line: 211, baseType: !4016, size: 32, offset: 768)
!4041 = !DIDerivedType(tag: DW_TAG_member, name: "detect", scope: !3077, file: !123, line: 214, baseType: !4042, size: 32, offset: 800)
!4042 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4043, size: 32)
!4043 = !DISubroutineType(types: !4044)
!4044 = !{!206, !4003, !4045}
!4045 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4046, size: 32)
!4046 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_board_info", file: !123, line: 327, size: 448, elements: !4047)
!4047 = !{!4048, !4049, !4050, !4051, !4052, !4054, !4055, !4056, !4094, !4111, !4112}
!4048 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !4046, file: !123, line: 328, baseType: !4009, size: 160)
!4049 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4046, file: !123, line: 329, baseType: !268, size: 16, offset: 160)
!4050 = !DIDerivedType(tag: DW_TAG_member, name: "addr", scope: !4046, file: !123, line: 330, baseType: !268, size: 16, offset: 176)
!4051 = !DIDerivedType(tag: DW_TAG_member, name: "platform_data", scope: !4046, file: !123, line: 331, baseType: !363, size: 32, offset: 192)
!4052 = !DIDerivedType(tag: DW_TAG_member, name: "archdata", scope: !4046, file: !123, line: 332, baseType: !4053, size: 32, offset: 224)
!4053 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3486, size: 32)
!4054 = !DIDerivedType(tag: DW_TAG_member, name: "of_node", scope: !4046, file: !123, line: 333, baseType: !3492, size: 32, offset: 256)
!4055 = !DIDerivedType(tag: DW_TAG_member, name: "fwnode", scope: !4046, file: !123, line: 334, baseType: !3506, size: 32, offset: 288)
!4056 = !DIDerivedType(tag: DW_TAG_member, name: "properties", scope: !4046, file: !123, line: 335, baseType: !4057, size: 32, offset: 320)
!4057 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4058, size: 32)
!4058 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4059)
!4059 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "property_entry", file: !4060, line: 177, size: 192, elements: !4061)
!4060 = !DIFile(filename: "./include/linux/property.h", directory: "/home/swb/ldr-linux")
!4061 = !{!4062, !4063, !4064, !4065, !4066}
!4062 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4059, file: !4060, line: 178, baseType: !231, size: 32)
!4063 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !4059, file: !4060, line: 179, baseType: !340, size: 32, offset: 32)
!4064 = !DIDerivedType(tag: DW_TAG_member, name: "is_array", scope: !4059, file: !4060, line: 180, baseType: !357, size: 8, offset: 64)
!4065 = !DIDerivedType(tag: DW_TAG_member, name: "is_string", scope: !4059, file: !4060, line: 181, baseType: !357, size: 8, offset: 72)
!4066 = !DIDerivedType(tag: DW_TAG_member, scope: !4059, file: !4060, line: 182, baseType: !4067, size: 64, offset: 128)
!4067 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4059, file: !4060, line: 182, size: 64, elements: !4068)
!4068 = !{!4069, !4085}
!4069 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !4067, file: !4060, line: 190, baseType: !4070, size: 32)
!4070 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4067, file: !4060, line: 183, size: 32, elements: !4071)
!4071 = !{!4072, !4073, !4076, !4078, !4079, !4082}
!4072 = !DIDerivedType(tag: DW_TAG_member, name: "raw_data", scope: !4070, file: !4060, line: 184, baseType: !368, size: 32)
!4073 = !DIDerivedType(tag: DW_TAG_member, name: "u8_data", scope: !4070, file: !4060, line: 185, baseType: !4074, size: 32)
!4074 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4075, size: 32)
!4075 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1119)
!4076 = !DIDerivedType(tag: DW_TAG_member, name: "u16_data", scope: !4070, file: !4060, line: 186, baseType: !4077, size: 32)
!4077 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2957, size: 32)
!4078 = !DIDerivedType(tag: DW_TAG_member, name: "u32_data", scope: !4070, file: !4060, line: 187, baseType: !3723, size: 32)
!4079 = !DIDerivedType(tag: DW_TAG_member, name: "u64_data", scope: !4070, file: !4060, line: 188, baseType: !4080, size: 32)
!4080 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4081, size: 32)
!4081 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !497)
!4082 = !DIDerivedType(tag: DW_TAG_member, name: "str", scope: !4070, file: !4060, line: 189, baseType: !4083, size: 32)
!4083 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4084, size: 32)
!4084 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !231)
!4085 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !4067, file: !4060, line: 198, baseType: !4086, size: 64)
!4086 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4067, file: !4060, line: 191, size: 64, elements: !4087)
!4087 = !{!4088, !4089, !4090, !4091, !4092, !4093}
!4088 = !DIDerivedType(tag: DW_TAG_member, name: "raw_data", scope: !4086, file: !4060, line: 192, baseType: !498, size: 64)
!4089 = !DIDerivedType(tag: DW_TAG_member, name: "u8_data", scope: !4086, file: !4060, line: 193, baseType: !1119, size: 8)
!4090 = !DIDerivedType(tag: DW_TAG_member, name: "u16_data", scope: !4086, file: !4060, line: 194, baseType: !267, size: 16)
!4091 = !DIDerivedType(tag: DW_TAG_member, name: "u32_data", scope: !4086, file: !4060, line: 195, baseType: !261, size: 32)
!4092 = !DIDerivedType(tag: DW_TAG_member, name: "u64_data", scope: !4086, file: !4060, line: 196, baseType: !497, size: 64)
!4093 = !DIDerivedType(tag: DW_TAG_member, name: "str", scope: !4086, file: !4060, line: 197, baseType: !231, size: 32)
!4094 = !DIDerivedType(tag: DW_TAG_member, name: "resources", scope: !4046, file: !123, line: 336, baseType: !4095, size: 32, offset: 352)
!4095 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4096, size: 32)
!4096 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4097)
!4097 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "resource", file: !4098, line: 19, size: 256, elements: !4099)
!4098 = !DIFile(filename: "./include/linux/ioport.h", directory: "/home/swb/ldr-linux")
!4099 = !{!4100, !4103, !4104, !4105, !4106, !4107, !4109, !4110}
!4100 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !4097, file: !4098, line: 20, baseType: !4101, size: 32)
!4101 = !DIDerivedType(tag: DW_TAG_typedef, name: "resource_size_t", file: !213, line: 167, baseType: !4102)
!4102 = !DIDerivedType(tag: DW_TAG_typedef, name: "phys_addr_t", file: !213, line: 164, baseType: !261)
!4103 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !4097, file: !4098, line: 21, baseType: !4101, size: 32, offset: 32)
!4104 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4097, file: !4098, line: 22, baseType: !231, size: 32, offset: 64)
!4105 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4097, file: !4098, line: 23, baseType: !402, size: 32, offset: 96)
!4106 = !DIDerivedType(tag: DW_TAG_member, name: "desc", scope: !4097, file: !4098, line: 24, baseType: !402, size: 32, offset: 128)
!4107 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !4097, file: !4098, line: 25, baseType: !4108, size: 32, offset: 160)
!4108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4097, size: 32)
!4109 = !DIDerivedType(tag: DW_TAG_member, name: "sibling", scope: !4097, file: !4098, line: 25, baseType: !4108, size: 32, offset: 192)
!4110 = !DIDerivedType(tag: DW_TAG_member, name: "child", scope: !4097, file: !4098, line: 25, baseType: !4108, size: 32, offset: 224)
!4111 = !DIDerivedType(tag: DW_TAG_member, name: "num_resources", scope: !4046, file: !123, line: 337, baseType: !7, size: 32, offset: 384)
!4112 = !DIDerivedType(tag: DW_TAG_member, name: "irq", scope: !4046, file: !123, line: 338, baseType: !206, size: 32, offset: 416)
!4113 = !DIDerivedType(tag: DW_TAG_member, name: "address_list", scope: !3077, file: !123, line: 215, baseType: !4114, size: 32, offset: 832)
!4114 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4115, size: 32)
!4115 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !268)
!4116 = !DIDerivedType(tag: DW_TAG_member, name: "clients", scope: !3077, file: !123, line: 216, baseType: !212, size: 64, offset: 864)
!4117 = !DIDerivedType(tag: DW_TAG_member, name: "disable_i2c_core_irq_mapping", scope: !3077, file: !123, line: 218, baseType: !357, size: 8, offset: 928)
!4118 = !DISubprogram(name: "irq_get_irq_data", scope: !109, file: !109, line: 714, type: !4119, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4119 = !DISubroutineType(types: !4120)
!4120 = !{!3738, !7}
!4121 = !DISubprogram(name: "devm_regulator_get", scope: !4122, file: !4122, line: 187, type: !4123, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4122 = !DIFile(filename: "./include/linux/regulator/consumer.h", directory: "/home/swb/ldr-linux")
!4123 = !DISubroutineType(types: !4124)
!4124 = !{!4125, !3153, !231}
!4125 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4126, size: 32)
!4126 = !DICompositeType(tag: DW_TAG_structure_type, name: "regulator", file: !4122, line: 160, flags: DIFlagFwdDecl)
!4127 = !DISubprogram(name: "regulator_enable", scope: !4122, file: !4122, line: 229, type: !4128, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4128 = !DISubroutineType(types: !4129)
!4129 = !{!206, !4125}
!4130 = !DISubprogram(name: "dev_err", scope: !66, file: !66, line: 1289, type: !4131, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4131 = !DISubroutineType(types: !4132)
!4132 = !{null, !4133, !231, null}
!4133 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4134, size: 32)
!4134 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3150)
!4135 = !DISubprogram(name: "sysfs_create_group", scope: !321, file: !321, line: 269, type: !4136, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4136 = !DISubroutineType(types: !4137)
!4137 = !{!206, !235, !3167}
!4138 = !DISubprogram(name: "input_allocate_device", scope: !4139, file: !4139, line: 337, type: !4140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4139 = !DIFile(filename: "./include/linux/input.h", directory: "/home/swb/ldr-linux")
!4140 = !DISubroutineType(types: !4141)
!4141 = !{!4142}
!4142 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4143, size: 32)
!4143 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_dev", file: !4139, line: 121, size: 6592, elements: !4144)
!4144 = !{!4145, !4146, !4147, !4148, !4156, !4157, !4158, !4162, !4163, !4164, !4165, !4166, !4167, !4169, !4170, !4171, !4172, !4173, !4174, !4188, !4193, !4289, !4290, !4291, !4293, !4296, !4306, !4307, !4308, !4309, !4310, !4314, !4318, !4322, !4326, !4403, !4404, !4405, !4406, !4407, !4408, !4409, !4410, !4411, !4412, !4414}
!4145 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4143, file: !4139, line: 122, baseType: !231, size: 32)
!4146 = !DIDerivedType(tag: DW_TAG_member, name: "phys", scope: !4143, file: !4139, line: 123, baseType: !231, size: 32, offset: 32)
!4147 = !DIDerivedType(tag: DW_TAG_member, name: "uniq", scope: !4143, file: !4139, line: 124, baseType: !231, size: 32, offset: 64)
!4148 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !4143, file: !4139, line: 125, baseType: !4149, size: 64, offset: 96)
!4149 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_id", file: !4150, line: 43, size: 64, elements: !4151)
!4150 = !DIFile(filename: "./include/uapi/linux/input.h", directory: "/home/swb/ldr-linux")
!4151 = !{!4152, !4153, !4154, !4155}
!4152 = !DIDerivedType(tag: DW_TAG_member, name: "bustype", scope: !4149, file: !4150, line: 44, baseType: !1819, size: 16)
!4153 = !DIDerivedType(tag: DW_TAG_member, name: "vendor", scope: !4149, file: !4150, line: 45, baseType: !1819, size: 16, offset: 16)
!4154 = !DIDerivedType(tag: DW_TAG_member, name: "product", scope: !4149, file: !4150, line: 46, baseType: !1819, size: 16, offset: 32)
!4155 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !4149, file: !4150, line: 47, baseType: !1819, size: 16, offset: 48)
!4156 = !DIDerivedType(tag: DW_TAG_member, name: "propbit", scope: !4143, file: !4139, line: 127, baseType: !1130, size: 32, offset: 160)
!4157 = !DIDerivedType(tag: DW_TAG_member, name: "evbit", scope: !4143, file: !4139, line: 129, baseType: !1130, size: 32, offset: 192)
!4158 = !DIDerivedType(tag: DW_TAG_member, name: "keybit", scope: !4143, file: !4139, line: 130, baseType: !4159, size: 768, offset: 224)
!4159 = !DICompositeType(tag: DW_TAG_array_type, baseType: !402, size: 768, elements: !4160)
!4160 = !{!4161}
!4161 = !DISubrange(count: 24)
!4162 = !DIDerivedType(tag: DW_TAG_member, name: "relbit", scope: !4143, file: !4139, line: 131, baseType: !1130, size: 32, offset: 992)
!4163 = !DIDerivedType(tag: DW_TAG_member, name: "absbit", scope: !4143, file: !4139, line: 132, baseType: !1655, size: 64, offset: 1024)
!4164 = !DIDerivedType(tag: DW_TAG_member, name: "mscbit", scope: !4143, file: !4139, line: 133, baseType: !1130, size: 32, offset: 1088)
!4165 = !DIDerivedType(tag: DW_TAG_member, name: "ledbit", scope: !4143, file: !4139, line: 134, baseType: !1130, size: 32, offset: 1120)
!4166 = !DIDerivedType(tag: DW_TAG_member, name: "sndbit", scope: !4143, file: !4139, line: 135, baseType: !1130, size: 32, offset: 1152)
!4167 = !DIDerivedType(tag: DW_TAG_member, name: "ffbit", scope: !4143, file: !4139, line: 136, baseType: !4168, size: 128, offset: 1184)
!4168 = !DICompositeType(tag: DW_TAG_array_type, baseType: !402, size: 128, elements: !1101)
!4169 = !DIDerivedType(tag: DW_TAG_member, name: "swbit", scope: !4143, file: !4139, line: 137, baseType: !1130, size: 32, offset: 1312)
!4170 = !DIDerivedType(tag: DW_TAG_member, name: "hint_events_per_packet", scope: !4143, file: !4139, line: 139, baseType: !7, size: 32, offset: 1344)
!4171 = !DIDerivedType(tag: DW_TAG_member, name: "keycodemax", scope: !4143, file: !4139, line: 141, baseType: !7, size: 32, offset: 1376)
!4172 = !DIDerivedType(tag: DW_TAG_member, name: "keycodesize", scope: !4143, file: !4139, line: 142, baseType: !7, size: 32, offset: 1408)
!4173 = !DIDerivedType(tag: DW_TAG_member, name: "keycode", scope: !4143, file: !4139, line: 143, baseType: !363, size: 32, offset: 1440)
!4174 = !DIDerivedType(tag: DW_TAG_member, name: "setkeycode", scope: !4143, file: !4139, line: 145, baseType: !4175, size: 32, offset: 1472)
!4175 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4176, size: 32)
!4176 = !DISubroutineType(types: !4177)
!4177 = !{!206, !4142, !4178, !2286}
!4178 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4179, size: 32)
!4179 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4180)
!4180 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_keymap_entry", file: !4150, line: 98, size: 320, elements: !4181)
!4181 = !{!4182, !4183, !4184, !4185, !4186}
!4182 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4180, file: !4150, line: 100, baseType: !2303, size: 8)
!4183 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !4180, file: !4150, line: 101, baseType: !2303, size: 8, offset: 8)
!4184 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !4180, file: !4150, line: 102, baseType: !1819, size: 16, offset: 16)
!4185 = !DIDerivedType(tag: DW_TAG_member, name: "keycode", scope: !4180, file: !4150, line: 103, baseType: !678, size: 32, offset: 32)
!4186 = !DIDerivedType(tag: DW_TAG_member, name: "scancode", scope: !4180, file: !4150, line: 104, baseType: !4187, size: 256, offset: 64)
!4187 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2303, size: 256, elements: !301)
!4188 = !DIDerivedType(tag: DW_TAG_member, name: "getkeycode", scope: !4143, file: !4139, line: 148, baseType: !4189, size: 32, offset: 1504)
!4189 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4190, size: 32)
!4190 = !DISubroutineType(types: !4191)
!4191 = !{!206, !4142, !4192}
!4192 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4180, size: 32)
!4193 = !DIDerivedType(tag: DW_TAG_member, name: "ff", scope: !4143, file: !4139, line: 151, baseType: !4194, size: 32, offset: 1536)
!4194 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4195, size: 32)
!4195 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_device", file: !4139, line: 510, size: 576, elements: !4196)
!4196 = !{!4197, !4265, !4269, !4273, !4277, !4278, !4282, !4283, !4284, !4285, !4286, !4287}
!4197 = !DIDerivedType(tag: DW_TAG_member, name: "upload", scope: !4195, file: !4139, line: 511, baseType: !4198, size: 32)
!4198 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4199, size: 32)
!4199 = !DISubroutineType(types: !4200)
!4200 = !{!206, !4142, !4201, !4201}
!4201 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4202, size: 32)
!4202 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_effect", file: !4150, line: 433, size: 352, elements: !4203)
!4203 = !{!4204, !4205, !4207, !4208, !4213, !4218}
!4204 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !4202, file: !4150, line: 434, baseType: !1819, size: 16)
!4205 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !4202, file: !4150, line: 435, baseType: !4206, size: 16, offset: 16)
!4206 = !DIDerivedType(tag: DW_TAG_typedef, name: "__s16", file: !679, line: 23, baseType: !1525)
!4207 = !DIDerivedType(tag: DW_TAG_member, name: "direction", scope: !4202, file: !4150, line: 436, baseType: !1819, size: 16, offset: 32)
!4208 = !DIDerivedType(tag: DW_TAG_member, name: "trigger", scope: !4202, file: !4150, line: 437, baseType: !4209, size: 32, offset: 48)
!4209 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_trigger", file: !4150, line: 299, size: 32, elements: !4210)
!4210 = !{!4211, !4212}
!4211 = !DIDerivedType(tag: DW_TAG_member, name: "button", scope: !4209, file: !4150, line: 300, baseType: !1819, size: 16)
!4212 = !DIDerivedType(tag: DW_TAG_member, name: "interval", scope: !4209, file: !4150, line: 301, baseType: !1819, size: 16, offset: 16)
!4213 = !DIDerivedType(tag: DW_TAG_member, name: "replay", scope: !4202, file: !4150, line: 438, baseType: !4214, size: 32, offset: 80)
!4214 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_replay", file: !4150, line: 289, size: 32, elements: !4215)
!4215 = !{!4216, !4217}
!4216 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !4214, file: !4150, line: 290, baseType: !1819, size: 16)
!4217 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !4214, file: !4150, line: 291, baseType: !1819, size: 16, offset: 16)
!4218 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !4202, file: !4150, line: 446, baseType: !4219, size: 224, offset: 128)
!4219 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4202, file: !4150, line: 440, size: 224, elements: !4220)
!4220 = !{!4221, !4232, !4238, !4250, !4260}
!4221 = !DIDerivedType(tag: DW_TAG_member, name: "constant", scope: !4219, file: !4150, line: 441, baseType: !4222, size: 80)
!4222 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_constant_effect", file: !4150, line: 328, size: 80, elements: !4223)
!4223 = !{!4224, !4225}
!4224 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !4222, file: !4150, line: 329, baseType: !4206, size: 16)
!4225 = !DIDerivedType(tag: DW_TAG_member, name: "envelope", scope: !4222, file: !4150, line: 330, baseType: !4226, size: 64, offset: 16)
!4226 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_envelope", file: !4150, line: 316, size: 64, elements: !4227)
!4227 = !{!4228, !4229, !4230, !4231}
!4228 = !DIDerivedType(tag: DW_TAG_member, name: "attack_length", scope: !4226, file: !4150, line: 317, baseType: !1819, size: 16)
!4229 = !DIDerivedType(tag: DW_TAG_member, name: "attack_level", scope: !4226, file: !4150, line: 318, baseType: !1819, size: 16, offset: 16)
!4230 = !DIDerivedType(tag: DW_TAG_member, name: "fade_length", scope: !4226, file: !4150, line: 319, baseType: !1819, size: 16, offset: 32)
!4231 = !DIDerivedType(tag: DW_TAG_member, name: "fade_level", scope: !4226, file: !4150, line: 320, baseType: !1819, size: 16, offset: 48)
!4232 = !DIDerivedType(tag: DW_TAG_member, name: "ramp", scope: !4219, file: !4150, line: 442, baseType: !4233, size: 96)
!4233 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_ramp_effect", file: !4150, line: 339, size: 96, elements: !4234)
!4234 = !{!4235, !4236, !4237}
!4235 = !DIDerivedType(tag: DW_TAG_member, name: "start_level", scope: !4233, file: !4150, line: 340, baseType: !4206, size: 16)
!4236 = !DIDerivedType(tag: DW_TAG_member, name: "end_level", scope: !4233, file: !4150, line: 341, baseType: !4206, size: 16, offset: 16)
!4237 = !DIDerivedType(tag: DW_TAG_member, name: "envelope", scope: !4233, file: !4150, line: 342, baseType: !4226, size: 64, offset: 32)
!4238 = !DIDerivedType(tag: DW_TAG_member, name: "periodic", scope: !4219, file: !4150, line: 443, baseType: !4239, size: 224)
!4239 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_periodic_effect", file: !4150, line: 384, size: 224, elements: !4240)
!4240 = !{!4241, !4242, !4243, !4244, !4245, !4246, !4247, !4248}
!4241 = !DIDerivedType(tag: DW_TAG_member, name: "waveform", scope: !4239, file: !4150, line: 385, baseType: !1819, size: 16)
!4242 = !DIDerivedType(tag: DW_TAG_member, name: "period", scope: !4239, file: !4150, line: 386, baseType: !1819, size: 16, offset: 16)
!4243 = !DIDerivedType(tag: DW_TAG_member, name: "magnitude", scope: !4239, file: !4150, line: 387, baseType: !4206, size: 16, offset: 32)
!4244 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !4239, file: !4150, line: 388, baseType: !4206, size: 16, offset: 48)
!4245 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !4239, file: !4150, line: 389, baseType: !1819, size: 16, offset: 64)
!4246 = !DIDerivedType(tag: DW_TAG_member, name: "envelope", scope: !4239, file: !4150, line: 391, baseType: !4226, size: 64, offset: 80)
!4247 = !DIDerivedType(tag: DW_TAG_member, name: "custom_len", scope: !4239, file: !4150, line: 393, baseType: !678, size: 32, offset: 160)
!4248 = !DIDerivedType(tag: DW_TAG_member, name: "custom_data", scope: !4239, file: !4150, line: 394, baseType: !4249, size: 32, offset: 192)
!4249 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4206, size: 32)
!4250 = !DIDerivedType(tag: DW_TAG_member, name: "condition", scope: !4219, file: !4150, line: 444, baseType: !4251, size: 192)
!4251 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4252, size: 192, elements: !762)
!4252 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_condition_effect", file: !4150, line: 355, size: 96, elements: !4253)
!4253 = !{!4254, !4255, !4256, !4257, !4258, !4259}
!4254 = !DIDerivedType(tag: DW_TAG_member, name: "right_saturation", scope: !4252, file: !4150, line: 356, baseType: !1819, size: 16)
!4255 = !DIDerivedType(tag: DW_TAG_member, name: "left_saturation", scope: !4252, file: !4150, line: 357, baseType: !1819, size: 16, offset: 16)
!4256 = !DIDerivedType(tag: DW_TAG_member, name: "right_coeff", scope: !4252, file: !4150, line: 359, baseType: !4206, size: 16, offset: 32)
!4257 = !DIDerivedType(tag: DW_TAG_member, name: "left_coeff", scope: !4252, file: !4150, line: 360, baseType: !4206, size: 16, offset: 48)
!4258 = !DIDerivedType(tag: DW_TAG_member, name: "deadband", scope: !4252, file: !4150, line: 362, baseType: !1819, size: 16, offset: 64)
!4259 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !4252, file: !4150, line: 363, baseType: !4206, size: 16, offset: 80)
!4260 = !DIDerivedType(tag: DW_TAG_member, name: "rumble", scope: !4219, file: !4150, line: 445, baseType: !4261, size: 32)
!4261 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_rumble_effect", file: !4150, line: 405, size: 32, elements: !4262)
!4262 = !{!4263, !4264}
!4263 = !DIDerivedType(tag: DW_TAG_member, name: "strong_magnitude", scope: !4261, file: !4150, line: 406, baseType: !1819, size: 16)
!4264 = !DIDerivedType(tag: DW_TAG_member, name: "weak_magnitude", scope: !4261, file: !4150, line: 407, baseType: !1819, size: 16, offset: 16)
!4265 = !DIDerivedType(tag: DW_TAG_member, name: "erase", scope: !4195, file: !4139, line: 513, baseType: !4266, size: 32, offset: 32)
!4266 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4267, size: 32)
!4267 = !DISubroutineType(types: !4268)
!4268 = !{!206, !4142, !206}
!4269 = !DIDerivedType(tag: DW_TAG_member, name: "playback", scope: !4195, file: !4139, line: 515, baseType: !4270, size: 32, offset: 64)
!4270 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4271, size: 32)
!4271 = !DISubroutineType(types: !4272)
!4272 = !{!206, !4142, !206, !206}
!4273 = !DIDerivedType(tag: DW_TAG_member, name: "set_gain", scope: !4195, file: !4139, line: 516, baseType: !4274, size: 32, offset: 96)
!4274 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4275, size: 32)
!4275 = !DISubroutineType(types: !4276)
!4276 = !{null, !4142, !267}
!4277 = !DIDerivedType(tag: DW_TAG_member, name: "set_autocenter", scope: !4195, file: !4139, line: 517, baseType: !4274, size: 32, offset: 128)
!4278 = !DIDerivedType(tag: DW_TAG_member, name: "destroy", scope: !4195, file: !4139, line: 519, baseType: !4279, size: 32, offset: 160)
!4279 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4280, size: 32)
!4280 = !DISubroutineType(types: !4281)
!4281 = !{null, !4194}
!4282 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !4195, file: !4139, line: 521, baseType: !363, size: 32, offset: 192)
!4283 = !DIDerivedType(tag: DW_TAG_member, name: "ffbit", scope: !4195, file: !4139, line: 523, baseType: !4168, size: 128, offset: 224)
!4284 = !DIDerivedType(tag: DW_TAG_member, name: "mutex", scope: !4195, file: !4139, line: 525, baseType: !500, size: 160, offset: 352)
!4285 = !DIDerivedType(tag: DW_TAG_member, name: "max_effects", scope: !4195, file: !4139, line: 527, baseType: !206, size: 32, offset: 512)
!4286 = !DIDerivedType(tag: DW_TAG_member, name: "effects", scope: !4195, file: !4139, line: 528, baseType: !4201, size: 32, offset: 544)
!4287 = !DIDerivedType(tag: DW_TAG_member, name: "effect_owners", scope: !4195, file: !4139, line: 529, baseType: !4288, offset: 576)
!4288 = !DICompositeType(tag: DW_TAG_array_type, baseType: !708, elements: !3997)
!4289 = !DIDerivedType(tag: DW_TAG_member, name: "repeat_key", scope: !4143, file: !4139, line: 153, baseType: !7, size: 32, offset: 1568)
!4290 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !4143, file: !4139, line: 154, baseType: !3366, size: 192, offset: 1600)
!4291 = !DIDerivedType(tag: DW_TAG_member, name: "rep", scope: !4143, file: !4139, line: 156, baseType: !4292, size: 64, offset: 1792)
!4292 = !DICompositeType(tag: DW_TAG_array_type, baseType: !206, size: 64, elements: !762)
!4293 = !DIDerivedType(tag: DW_TAG_member, name: "mt", scope: !4143, file: !4139, line: 158, baseType: !4294, size: 32, offset: 1856)
!4294 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4295, size: 32)
!4295 = !DICompositeType(tag: DW_TAG_structure_type, name: "input_mt", file: !4139, line: 158, flags: DIFlagFwdDecl)
!4296 = !DIDerivedType(tag: DW_TAG_member, name: "absinfo", scope: !4143, file: !4139, line: 160, baseType: !4297, size: 32, offset: 1888)
!4297 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4298, size: 32)
!4298 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_absinfo", file: !4150, line: 74, size: 192, elements: !4299)
!4299 = !{!4300, !4301, !4302, !4303, !4304, !4305}
!4300 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !4298, file: !4150, line: 75, baseType: !1500, size: 32)
!4301 = !DIDerivedType(tag: DW_TAG_member, name: "minimum", scope: !4298, file: !4150, line: 76, baseType: !1500, size: 32, offset: 32)
!4302 = !DIDerivedType(tag: DW_TAG_member, name: "maximum", scope: !4298, file: !4150, line: 77, baseType: !1500, size: 32, offset: 64)
!4303 = !DIDerivedType(tag: DW_TAG_member, name: "fuzz", scope: !4298, file: !4150, line: 78, baseType: !1500, size: 32, offset: 96)
!4304 = !DIDerivedType(tag: DW_TAG_member, name: "flat", scope: !4298, file: !4150, line: 79, baseType: !1500, size: 32, offset: 128)
!4305 = !DIDerivedType(tag: DW_TAG_member, name: "resolution", scope: !4298, file: !4150, line: 80, baseType: !1500, size: 32, offset: 160)
!4306 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !4143, file: !4139, line: 162, baseType: !4159, size: 768, offset: 1920)
!4307 = !DIDerivedType(tag: DW_TAG_member, name: "led", scope: !4143, file: !4139, line: 163, baseType: !1130, size: 32, offset: 2688)
!4308 = !DIDerivedType(tag: DW_TAG_member, name: "snd", scope: !4143, file: !4139, line: 164, baseType: !1130, size: 32, offset: 2720)
!4309 = !DIDerivedType(tag: DW_TAG_member, name: "sw", scope: !4143, file: !4139, line: 165, baseType: !1130, size: 32, offset: 2752)
!4310 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !4143, file: !4139, line: 167, baseType: !4311, size: 32, offset: 2784)
!4311 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4312, size: 32)
!4312 = !DISubroutineType(types: !4313)
!4313 = !{!206, !4142}
!4314 = !DIDerivedType(tag: DW_TAG_member, name: "close", scope: !4143, file: !4139, line: 168, baseType: !4315, size: 32, offset: 2816)
!4315 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4316, size: 32)
!4316 = !DISubroutineType(types: !4317)
!4317 = !{null, !4142}
!4318 = !DIDerivedType(tag: DW_TAG_member, name: "flush", scope: !4143, file: !4139, line: 169, baseType: !4319, size: 32, offset: 2848)
!4319 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4320, size: 32)
!4320 = !DISubroutineType(types: !4321)
!4321 = !{!206, !4142, !708}
!4322 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !4143, file: !4139, line: 170, baseType: !4323, size: 32, offset: 2880)
!4323 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4324, size: 32)
!4324 = !DISubroutineType(types: !4325)
!4325 = !{!206, !4142, !7, !7, !206}
!4326 = !DIDerivedType(tag: DW_TAG_member, name: "grab", scope: !4143, file: !4139, line: 172, baseType: !4327, size: 32, offset: 2912)
!4327 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4328, size: 32)
!4328 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_handle", file: !4139, line: 323, size: 288, elements: !4329)
!4329 = !{!4330, !4331, !4332, !4333, !4334, !4401, !4402}
!4330 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !4328, file: !4139, line: 325, baseType: !363, size: 32)
!4331 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !4328, file: !4139, line: 327, baseType: !206, size: 32, offset: 32)
!4332 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4328, file: !4139, line: 328, baseType: !231, size: 32, offset: 64)
!4333 = !DIDerivedType(tag: DW_TAG_member, name: "dev", scope: !4328, file: !4139, line: 330, baseType: !4142, size: 32, offset: 96)
!4334 = !DIDerivedType(tag: DW_TAG_member, name: "handler", scope: !4328, file: !4139, line: 331, baseType: !4335, size: 32, offset: 128)
!4335 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4336, size: 32)
!4336 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_handler", file: !4139, line: 288, size: 512, elements: !4337)
!4337 = !{!4338, !4339, !4343, !4354, !4358, !4362, !4390, !4394, !4395, !4396, !4397, !4398, !4399, !4400}
!4338 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !4336, file: !4139, line: 290, baseType: !363, size: 32)
!4339 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !4336, file: !4139, line: 292, baseType: !4340, size: 32, offset: 32)
!4340 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4341, size: 32)
!4341 = !DISubroutineType(types: !4342)
!4342 = !{null, !4327, !7, !7, !206}
!4343 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !4336, file: !4139, line: 293, baseType: !4344, size: 32, offset: 64)
!4344 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4345, size: 32)
!4345 = !DISubroutineType(types: !4346)
!4346 = !{null, !4327, !4347, !7}
!4347 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4348, size: 32)
!4348 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4349)
!4349 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_value", file: !4139, line: 33, size: 64, elements: !4350)
!4350 = !{!4351, !4352, !4353}
!4351 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !4349, file: !4139, line: 34, baseType: !1819, size: 16)
!4352 = !DIDerivedType(tag: DW_TAG_member, name: "code", scope: !4349, file: !4139, line: 35, baseType: !1819, size: 16, offset: 16)
!4353 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !4349, file: !4139, line: 36, baseType: !1500, size: 32, offset: 32)
!4354 = !DIDerivedType(tag: DW_TAG_member, name: "filter", scope: !4336, file: !4139, line: 295, baseType: !4355, size: 32, offset: 96)
!4355 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4356, size: 32)
!4356 = !DISubroutineType(types: !4357)
!4357 = !{!357, !4327, !7, !7, !206}
!4358 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !4336, file: !4139, line: 296, baseType: !4359, size: 32, offset: 128)
!4359 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4360, size: 32)
!4360 = !DISubroutineType(types: !4361)
!4361 = !{!357, !4335, !4142}
!4362 = !DIDerivedType(tag: DW_TAG_member, name: "connect", scope: !4336, file: !4139, line: 297, baseType: !4363, size: 32, offset: 160)
!4363 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4364, size: 32)
!4364 = !DISubroutineType(types: !4365)
!4365 = !{!206, !4335, !4142, !4366}
!4366 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4367, size: 32)
!4367 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4368)
!4368 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_device_id", file: !3272, line: 315, size: 1312, elements: !4369)
!4369 = !{!4370, !4371, !4372, !4373, !4374, !4375, !4377, !4379, !4380, !4382, !4383, !4384, !4385, !4387, !4388, !4389}
!4370 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4368, file: !3272, line: 317, baseType: !3291, size: 32)
!4371 = !DIDerivedType(tag: DW_TAG_member, name: "bustype", scope: !4368, file: !3272, line: 319, baseType: !1819, size: 16, offset: 32)
!4372 = !DIDerivedType(tag: DW_TAG_member, name: "vendor", scope: !4368, file: !3272, line: 320, baseType: !1819, size: 16, offset: 48)
!4373 = !DIDerivedType(tag: DW_TAG_member, name: "product", scope: !4368, file: !3272, line: 321, baseType: !1819, size: 16, offset: 64)
!4374 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !4368, file: !3272, line: 322, baseType: !1819, size: 16, offset: 80)
!4375 = !DIDerivedType(tag: DW_TAG_member, name: "evbit", scope: !4368, file: !3272, line: 324, baseType: !4376, size: 32, offset: 96)
!4376 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3291, size: 32, elements: !1131)
!4377 = !DIDerivedType(tag: DW_TAG_member, name: "keybit", scope: !4368, file: !3272, line: 325, baseType: !4378, size: 768, offset: 128)
!4378 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3291, size: 768, elements: !4160)
!4379 = !DIDerivedType(tag: DW_TAG_member, name: "relbit", scope: !4368, file: !3272, line: 326, baseType: !4376, size: 32, offset: 896)
!4380 = !DIDerivedType(tag: DW_TAG_member, name: "absbit", scope: !4368, file: !3272, line: 327, baseType: !4381, size: 64, offset: 928)
!4381 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3291, size: 64, elements: !762)
!4382 = !DIDerivedType(tag: DW_TAG_member, name: "mscbit", scope: !4368, file: !3272, line: 328, baseType: !4376, size: 32, offset: 992)
!4383 = !DIDerivedType(tag: DW_TAG_member, name: "ledbit", scope: !4368, file: !3272, line: 329, baseType: !4376, size: 32, offset: 1024)
!4384 = !DIDerivedType(tag: DW_TAG_member, name: "sndbit", scope: !4368, file: !3272, line: 330, baseType: !4376, size: 32, offset: 1056)
!4385 = !DIDerivedType(tag: DW_TAG_member, name: "ffbit", scope: !4368, file: !3272, line: 331, baseType: !4386, size: 128, offset: 1088)
!4386 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3291, size: 128, elements: !1101)
!4387 = !DIDerivedType(tag: DW_TAG_member, name: "swbit", scope: !4368, file: !3272, line: 332, baseType: !4376, size: 32, offset: 1216)
!4388 = !DIDerivedType(tag: DW_TAG_member, name: "propbit", scope: !4368, file: !3272, line: 333, baseType: !4376, size: 32, offset: 1248)
!4389 = !DIDerivedType(tag: DW_TAG_member, name: "driver_info", scope: !4368, file: !3272, line: 335, baseType: !3291, size: 32, offset: 1280)
!4390 = !DIDerivedType(tag: DW_TAG_member, name: "disconnect", scope: !4336, file: !4139, line: 298, baseType: !4391, size: 32, offset: 192)
!4391 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4392, size: 32)
!4392 = !DISubroutineType(types: !4393)
!4393 = !{null, !4327}
!4394 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !4336, file: !4139, line: 299, baseType: !4391, size: 32, offset: 224)
!4395 = !DIDerivedType(tag: DW_TAG_member, name: "legacy_minors", scope: !4336, file: !4139, line: 301, baseType: !357, size: 8, offset: 256)
!4396 = !DIDerivedType(tag: DW_TAG_member, name: "minor", scope: !4336, file: !4139, line: 302, baseType: !206, size: 32, offset: 288)
!4397 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4336, file: !4139, line: 303, baseType: !231, size: 32, offset: 320)
!4398 = !DIDerivedType(tag: DW_TAG_member, name: "id_table", scope: !4336, file: !4139, line: 305, baseType: !4366, size: 32, offset: 352)
!4399 = !DIDerivedType(tag: DW_TAG_member, name: "h_list", scope: !4336, file: !4139, line: 307, baseType: !212, size: 64, offset: 384)
!4400 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !4336, file: !4139, line: 308, baseType: !212, size: 64, offset: 448)
!4401 = !DIDerivedType(tag: DW_TAG_member, name: "d_node", scope: !4328, file: !4139, line: 333, baseType: !212, size: 64, offset: 160)
!4402 = !DIDerivedType(tag: DW_TAG_member, name: "h_node", scope: !4328, file: !4139, line: 334, baseType: !212, size: 64, offset: 224)
!4403 = !DIDerivedType(tag: DW_TAG_member, name: "event_lock", scope: !4143, file: !4139, line: 174, baseType: !242, size: 32, offset: 2944)
!4404 = !DIDerivedType(tag: DW_TAG_member, name: "mutex", scope: !4143, file: !4139, line: 175, baseType: !500, size: 160, offset: 2976)
!4405 = !DIDerivedType(tag: DW_TAG_member, name: "users", scope: !4143, file: !4139, line: 177, baseType: !7, size: 32, offset: 3136)
!4406 = !DIDerivedType(tag: DW_TAG_member, name: "going_away", scope: !4143, file: !4139, line: 178, baseType: !357, size: 8, offset: 3168)
!4407 = !DIDerivedType(tag: DW_TAG_member, name: "dev", scope: !4143, file: !4139, line: 180, baseType: !3150, size: 3136, offset: 3200)
!4408 = !DIDerivedType(tag: DW_TAG_member, name: "h_list", scope: !4143, file: !4139, line: 182, baseType: !212, size: 64, offset: 6336)
!4409 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !4143, file: !4139, line: 183, baseType: !212, size: 64, offset: 6400)
!4410 = !DIDerivedType(tag: DW_TAG_member, name: "num_vals", scope: !4143, file: !4139, line: 185, baseType: !7, size: 32, offset: 6464)
!4411 = !DIDerivedType(tag: DW_TAG_member, name: "max_vals", scope: !4143, file: !4139, line: 186, baseType: !7, size: 32, offset: 6496)
!4412 = !DIDerivedType(tag: DW_TAG_member, name: "vals", scope: !4143, file: !4139, line: 187, baseType: !4413, size: 32, offset: 6528)
!4413 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4349, size: 32)
!4414 = !DIDerivedType(tag: DW_TAG_member, name: "devres_managed", scope: !4143, file: !4139, line: 189, baseType: !357, size: 8, offset: 6560)
!4415 = !DISubprogram(name: "input_set_abs_params", scope: !4139, file: !4139, line: 444, type: !4416, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4416 = !DISubroutineType(types: !4417)
!4417 = !{null, !4142, !7, !206, !206, !206, !206}
!4418 = !DISubprogram(name: "input_register_device", scope: !4139, file: !4139, line: 362, type: !4312, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4419 = !DISubprogram(name: "request_threaded_irq", scope: !102, file: !102, line: 141, type: !4420, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4420 = !DISubroutineType(types: !4421)
!4421 = !{!206, !7, !4422, !4422, !402, !231, !363}
!4422 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4423, size: 32)
!4423 = !DISubroutineType(types: !4424)
!4424 = !{!116, !206, !363}
!4425 = !DISubprogram(name: "_dev_info", scope: !66, file: !66, line: 1295, type: !4131, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4426 = !DISubprogram(name: "free_irq", scope: !102, file: !102, line: 169, type: !4427, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4427 = !DISubroutineType(types: !4428)
!4428 = !{!368, !7, !363}
!4429 = !DISubprogram(name: "input_free_device", scope: !4139, file: !4139, line: 339, type: !4316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4430 = !DISubprogram(name: "kfree", scope: !1829, file: !1829, line: 151, type: !4431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4431 = !DISubroutineType(types: !4432)
!4432 = !{null, !368}
!4433 = !DISubprogram(name: "of_property_read_variable_u32_array", scope: !3494, file: !3494, line: 319, type: !4434, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4434 = !DISubroutineType(types: !4435)
!4435 = !{!206, !4436, !231, !2286, !7, !7}
!4436 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4437, size: 32)
!4437 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3493)
!4438 = !DISubprogram(name: "of_find_property", scope: !3494, file: !3494, line: 302, type: !4439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4439 = !DISubroutineType(types: !4440)
!4440 = !{!3578, !4436, !231, !478}
!4441 = !DISubprogram(name: "kmalloc_order", scope: !1829, file: !1829, line: 404, type: !4442, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4442 = !DISubroutineType(types: !4443)
!4443 = !{!363, !7, !7, !7}
!4444 = !DISubprogram(name: "kmem_cache_alloc", scope: !1829, file: !1829, line: 328, type: !4445, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4445 = !DISubroutineType(types: !4446)
!4446 = !{!363, !2020, !7}
!4447 = !DISubprogram(name: "i2c_smbus_read_byte_data", scope: !123, file: !123, line: 93, type: !4448, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4448 = !DISubroutineType(types: !4449)
!4449 = !{!206, !4450, !440}
!4450 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4451, size: 32)
!4451 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4004)
!4452 = !DISubprogram(name: "mutex_lock", scope: !501, file: !501, line: 177, type: !4453, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4453 = !DISubroutineType(types: !4454)
!4454 = !{null, !4455}
!4455 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !500, size: 32)
!4456 = !DISubprogram(name: "i2c_smbus_write_byte_data", scope: !123, file: !123, line: 95, type: !4457, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4457 = !DISubroutineType(types: !4458)
!4458 = !{!206, !4450, !440, !440}
!4459 = !DISubprogram(name: "mutex_unlock", scope: !501, file: !501, line: 196, type: !4453, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4460 = !DISubprogram(name: "_kstrtoul", scope: !4461, file: !4461, line: 310, type: !4462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4461 = !DIFile(filename: "./include/linux/kernel.h", directory: "/home/swb/ldr-linux")
!4462 = !DISubroutineType(types: !4463)
!4463 = !{!206, !231, !7, !3725}
!4464 = !DISubprogram(name: "queue_work_on", scope: !128, file: !128, line: 446, type: !4465, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4465 = !DISubroutineType(types: !4466)
!4466 = !{!358, !206, !2389, !1324}
!4467 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4468, size: 32)
!4468 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !2303)
!4469 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1819, size: 32)
!4470 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4471, size: 32)
!4471 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !1819)
!4472 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !678, size: 32)
!4473 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4474, size: 32)
!4474 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !678)
!4475 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !757, size: 32)
!4476 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4477, size: 32)
!4477 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !757)
!4478 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4479, size: 32)
!4479 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "isl29023_data", file: !4480, line: 62, size: 736, elements: !4481)
!4480 = !DIFile(filename: "pdg/arm_drivers/isl29023.c", directory: "/home/swb")
!4481 = !{!4482, !4483, !4484, !4485, !4486, !4487, !4488, !4490, !4491, !4492}
!4482 = !DIDerivedType(tag: DW_TAG_member, name: "client", scope: !4479, file: !4480, line: 63, baseType: !4003, size: 32)
!4483 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !4479, file: !4480, line: 64, baseType: !500, size: 160, offset: 32)
!4484 = !DIDerivedType(tag: DW_TAG_member, name: "input", scope: !4479, file: !4480, line: 65, baseType: !4142, size: 32, offset: 192)
!4485 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !4479, file: !4480, line: 66, baseType: !1315, size: 128, offset: 224)
!4486 = !DIDerivedType(tag: DW_TAG_member, name: "workqueue", scope: !4479, file: !4480, line: 67, baseType: !2389, size: 32, offset: 352)
!4487 = !DIDerivedType(tag: DW_TAG_member, name: "phys", scope: !4479, file: !4480, line: 68, baseType: !2295, size: 256, offset: 384)
!4488 = !DIDerivedType(tag: DW_TAG_member, name: "reg_cache", scope: !4479, file: !4480, line: 69, baseType: !4489, size: 64, offset: 640)
!4489 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1119, size: 64, elements: !3559)
!4490 = !DIDerivedType(tag: DW_TAG_member, name: "mode_before_suspend", scope: !4479, file: !4480, line: 70, baseType: !1119, size: 8, offset: 704)
!4491 = !DIDerivedType(tag: DW_TAG_member, name: "mode_before_interrupt", scope: !4479, file: !4480, line: 71, baseType: !1119, size: 8, offset: 712)
!4492 = !DIDerivedType(tag: DW_TAG_member, name: "rext", scope: !4479, file: !4480, line: 72, baseType: !267, size: 16, offset: 720)
!4493 = !DISubprogram(name: "msleep", scope: !4494, file: !4494, line: 58, type: !4495, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4494 = !DIFile(filename: "./include/linux/delay.h", directory: "/home/swb/ldr-linux")
!4495 = !DISubroutineType(types: !4496)
!4496 = !{null, !7}
!4497 = !DISubprogram(name: "input_event", scope: !4139, file: !4139, line: 388, type: !4498, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4498 = !DISubroutineType(types: !4499)
!4499 = !{null, !4142, !7, !7, !206}
!4500 = !DISubprogram(name: "cancel_work_sync", scope: !128, file: !128, line: 462, type: !4501, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4501 = !DISubroutineType(types: !4502)
!4502 = !{!358, !1324}
!4503 = !DISubprogram(name: "destroy_workqueue", scope: !128, file: !128, line: 438, type: !4504, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4504 = !DISubroutineType(types: !4505)
!4505 = !{null, !2389}
!4506 = !DISubprogram(name: "input_unregister_device", scope: !4139, file: !4139, line: 363, type: !4316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4507 = !DISubprogram(name: "sysfs_remove_group", scope: !321, file: !321, line: 275, type: !4508, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4508 = !DISubroutineType(types: !4509)
!4509 = !{null, !235, !3167}
!4510 = !DISubprogram(name: "i2c_del_driver", scope: !123, file: !123, line: 713, type: !4511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !818)
!4511 = !DISubroutineType(types: !4512)
!4512 = !{null, !3076}
!4513 = !{!0, !4514, !4519, !4524, !4526, !4529, !4531, !4554, !4556, !4559, !4573, !4575, !4577, !4579, !4581, !4583, !4585, !4587, !4589, !4591, !4593, !4595}
!4514 = !DIGlobalVariableExpression(var: !4515, expr: !DIExpression())
!4515 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_description9", scope: !2, file: !4480, line: 1070, type: !4516, isLocal: true, isDefinition: true, align: 8)
!4516 = !DICompositeType(tag: DW_TAG_array_type, baseType: !232, size: 392, elements: !4517)
!4517 = !{!4518}
!4518 = !DISubrange(count: 49)
!4519 = !DIGlobalVariableExpression(var: !4520, expr: !DIExpression())
!4520 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_license10", scope: !2, file: !4480, line: 1071, type: !4521, isLocal: true, isDefinition: true, align: 8)
!4521 = !DICompositeType(tag: DW_TAG_array_type, baseType: !232, size: 96, elements: !4522)
!4522 = !{!4523}
!4523 = !DISubrange(count: 12)
!4524 = !DIGlobalVariableExpression(var: !4525, expr: !DIExpression())
!4525 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_version11", scope: !2, file: !4480, line: 1072, type: !4521, isLocal: true, isDefinition: true, align: 8)
!4526 = !DIGlobalVariableExpression(var: !4527, expr: !DIExpression())
!4527 = distinct !DIGlobalVariable(name: "isl29023_id", scope: !2, file: !4480, line: 1042, type: !4528, isLocal: true, isDefinition: true)
!4528 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4017, size: 384, elements: !762)
!4529 = !DIGlobalVariableExpression(var: !4530, expr: !DIExpression())
!4530 = distinct !DIGlobalVariable(name: "isl29023_driver", scope: !2, file: !4480, line: 1048, type: !3077, isLocal: true, isDefinition: true)
!4531 = !DIGlobalVariableExpression(var: !4532, expr: !DIExpression())
!4532 = distinct !DIGlobalVariable(name: "__key", scope: !4533, file: !4480, line: 935, type: !816, isLocal: true, isDefinition: true)
!4533 = distinct !DISubprogram(name: "isl29023_probe", scope: !4480, file: !4480, line: 895, type: !4001, scopeLine: 897, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4534)
!4534 = !{!4535, !4536, !4537, !4538, !4540, !4542, !4543, !4544, !4545, !4546, !4547, !4548, !4549, !4550, !4551, !4552, !4553}
!4535 = !DILocalVariable(name: "client", arg: 1, scope: !4533, file: !4480, line: 895, type: !4003)
!4536 = !DILocalVariable(name: "id", arg: 2, scope: !4533, file: !4480, line: 896, type: !4016)
!4537 = !DILocalVariable(name: "adapter", scope: !4533, file: !4480, line: 898, type: !3084)
!4538 = !DILocalVariable(name: "__mptr", scope: !4539, file: !4480, line: 898, type: !363)
!4539 = distinct !DILexicalBlock(scope: !4533, file: !4480, line: 898, column: 32)
!4540 = !DILocalVariable(name: "__cond", scope: !4541, file: !4480, line: 898, type: !357)
!4541 = distinct !DILexicalBlock(scope: !4539, file: !4480, line: 898, column: 32)
!4542 = !DILocalVariable(name: "data", scope: !4533, file: !4480, line: 899, type: !4478)
!4543 = !DILocalVariable(name: "input_dev", scope: !4533, file: !4480, line: 900, type: !4142)
!4544 = !DILocalVariable(name: "err", scope: !4533, file: !4480, line: 901, type: !206)
!4545 = !DILocalVariable(name: "vdd", scope: !4533, file: !4480, line: 902, type: !4125)
!4546 = !DILocalVariable(name: "rext", scope: !4533, file: !4480, line: 903, type: !261)
!4547 = !DILocalVariable(name: "of_node", scope: !4533, file: !4480, line: 904, type: !3492)
!4548 = !DILocalVariable(name: "irq_data", scope: !4533, file: !4480, line: 905, type: !3738)
!4549 = !DILocalVariable(name: "irq_flag", scope: !4533, file: !4480, line: 906, type: !261)
!4550 = !DILocalVariable(name: "shared_irq", scope: !4533, file: !4480, line: 907, type: !357)
!4551 = !DILabel(scope: !4533, name: "exit_free_interrupt", file: !4480, line: 990)
!4552 = !DILabel(scope: !4533, name: "exit_free_input", file: !4480, line: 992)
!4553 = !DILabel(scope: !4533, name: "exit_kfree", file: !4480, line: 994)
!4554 = !DIGlobalVariableExpression(var: !4555, expr: !DIExpression())
!4555 = distinct !DIGlobalVariable(name: "isl29023_attr_group", scope: !2, file: !4480, line: 825, type: !3168, isLocal: true, isDefinition: true)
!4556 = !DIGlobalVariableExpression(var: !4557, expr: !DIExpression())
!4557 = distinct !DIGlobalVariable(name: "isl29023_attributes", scope: !2, file: !4480, line: 810, type: !4558, isLocal: true, isDefinition: true)
!4558 = !DICompositeType(tag: DW_TAG_array_type, baseType: !330, size: 384, elements: !4522)
!4559 = !DIGlobalVariableExpression(var: !4560, expr: !DIExpression())
!4560 = distinct !DIGlobalVariable(name: "dev_attr_int_persists", scope: !2, file: !4480, line: 429, type: !4561, isLocal: true, isDefinition: true)
!4561 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_attribute", file: !66, line: 551, size: 128, elements: !4562)
!4562 = !{!4563, !4564, !4569}
!4563 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !4561, file: !66, line: 552, baseType: !331, size: 64)
!4564 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !4561, file: !66, line: 553, baseType: !4565, size: 32, offset: 64)
!4565 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4566, size: 32)
!4566 = !DISubroutineType(types: !4567)
!4567 = !{!327, !3153, !4568, !296}
!4568 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4561, size: 32)
!4569 = !DIDerivedType(tag: DW_TAG_member, name: "store", scope: !4561, file: !66, line: 555, baseType: !4570, size: 32, offset: 96)
!4570 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4571, size: 32)
!4571 = !DISubroutineType(types: !4572)
!4572 = !{!327, !3153, !4568, !231, !340}
!4573 = !DIGlobalVariableExpression(var: !4574, expr: !DIExpression())
!4574 = distinct !DIGlobalVariable(name: "dev_attr_range", scope: !2, file: !4480, line: 554, type: !4561, isLocal: true, isDefinition: true)
!4575 = !DIGlobalVariableExpression(var: !4576, expr: !DIExpression())
!4576 = distinct !DIGlobalVariable(name: "dev_attr_resolution", scope: !2, file: !4480, line: 587, type: !4561, isLocal: true, isDefinition: true)
!4577 = !DIGlobalVariableExpression(var: !4578, expr: !DIExpression())
!4578 = distinct !DIGlobalVariable(name: "dev_attr_mode", scope: !2, file: !4480, line: 620, type: !4561, isLocal: true, isDefinition: true)
!4579 = !DIGlobalVariableExpression(var: !4580, expr: !DIExpression())
!4580 = distinct !DIGlobalVariable(name: "dev_attr_power_state", scope: !2, file: !4480, line: 650, type: !4561, isLocal: true, isDefinition: true)
!4581 = !DIGlobalVariableExpression(var: !4582, expr: !DIExpression())
!4582 = distinct !DIGlobalVariable(name: "dev_attr_lux", scope: !2, file: !4480, line: 668, type: !4561, isLocal: true, isDefinition: true)
!4583 = !DIGlobalVariableExpression(var: !4584, expr: !DIExpression())
!4584 = distinct !DIGlobalVariable(name: "dev_attr_int_lt_lux", scope: !2, file: !4480, line: 737, type: !4561, isLocal: true, isDefinition: true)
!4585 = !DIGlobalVariableExpression(var: !4586, expr: !DIExpression())
!4586 = distinct !DIGlobalVariable(name: "dev_attr_int_ht_lux", scope: !2, file: !4480, line: 807, type: !4561, isLocal: true, isDefinition: true)
!4587 = !DIGlobalVariableExpression(var: !4588, expr: !DIExpression())
!4588 = distinct !DIGlobalVariable(name: "dev_attr_int_lt", scope: !2, file: !4480, line: 492, type: !4561, isLocal: true, isDefinition: true)
!4589 = !DIGlobalVariableExpression(var: !4590, expr: !DIExpression())
!4590 = distinct !DIGlobalVariable(name: "dev_attr_int_ht", scope: !2, file: !4480, line: 523, type: !4561, isLocal: true, isDefinition: true)
!4591 = !DIGlobalVariableExpression(var: !4592, expr: !DIExpression())
!4592 = distinct !DIGlobalVariable(name: "dev_attr_int_flag", scope: !2, file: !4480, line: 461, type: !4561, isLocal: true, isDefinition: true)
!4593 = !DIGlobalVariableExpression(var: !4594, expr: !DIExpression())
!4594 = distinct !DIGlobalVariable(name: "gain_range", scope: !2, file: !4480, line: 75, type: !1337, isLocal: true, isDefinition: true)
!4595 = !DIGlobalVariableExpression(var: !4596, expr: !DIExpression())
!4596 = distinct !DIGlobalVariable(name: "isl29023_pm_ops", scope: !2, file: !4480, line: 1040, type: !3215, isLocal: true, isDefinition: true)
!4597 = !DICompositeType(tag: DW_TAG_array_type, baseType: !232, size: 296, elements: !4598)
!4598 = !{!4599}
!4599 = !DISubrange(count: 37)
!4600 = !DIGlobalVariableExpression(var: !4601, expr: !DIExpression())
!4601 = distinct !DIGlobalVariable(name: "__this_module", scope: !4602, file: !4608, line: 8, type: !4638, isLocal: false, isDefinition: true)
!4602 = distinct !DICompileUnit(language: DW_LANG_C89, file: !4603, producer: "clang version 10.0.1 ", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4604, globals: !4605, splitDebugInlining: false, nameTableKind: None)
!4603 = !DIFile(filename: "/home/swb/pdg/arm_drivers/isl29023_drv.mod.c", directory: "/home/swb/ldr-linux")
!4604 = !{!5, !13}
!4605 = !{!4606, !4610, !4600, !4615, !4625, !4628, !4633}
!4606 = !DIGlobalVariableExpression(var: !4607, expr: !DIExpression())
!4607 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_vermagic8", scope: !4602, file: !4608, line: 5, type: !4609, isLocal: true, isDefinition: true, align: 8)
!4608 = !DIFile(filename: "pdg/arm_drivers/isl29023_drv.mod.c", directory: "/home/swb")
!4609 = !DICompositeType(tag: DW_TAG_array_type, baseType: !232, size: 512, elements: !462)
!4610 = !DIGlobalVariableExpression(var: !4611, expr: !DIExpression())
!4611 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_name9", scope: !4602, file: !4608, line: 6, type: !4612, isLocal: true, isDefinition: true, align: 8)
!4612 = !DICompositeType(tag: DW_TAG_array_type, baseType: !232, size: 144, elements: !4613)
!4613 = !{!4614}
!4614 = !DISubrange(count: 18)
!4615 = !DIGlobalVariableExpression(var: !4616, expr: !DIExpression())
!4616 = distinct !DIGlobalVariable(name: "____versions", scope: !4602, file: !4608, line: 22, type: !4617, isLocal: true, isDefinition: true)
!4617 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4618, size: 19456, elements: !4623)
!4618 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4619)
!4619 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "modversion_info", file: !6, line: 34, size: 512, elements: !4620)
!4620 = !{!4621, !4622}
!4621 = !DIDerivedType(tag: DW_TAG_member, name: "crc", scope: !4619, file: !6, line: 35, baseType: !402, size: 32)
!4622 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4619, file: !6, line: 36, baseType: !219, size: 480, offset: 32)
!4623 = !{!4624}
!4624 = !DISubrange(count: 38)
!4625 = !DIGlobalVariableExpression(var: !4626, expr: !DIExpression())
!4626 = distinct !DIGlobalVariable(name: "__module_depends", scope: !4602, file: !4608, line: 65, type: !4627, isLocal: true, isDefinition: true)
!4627 = !DICompositeType(tag: DW_TAG_array_type, baseType: !232, size: 72, elements: !3288)
!4628 = !DIGlobalVariableExpression(var: !4629, expr: !DIExpression())
!4629 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_alias10", scope: !4602, file: !4608, line: 70, type: !4630, isLocal: true, isDefinition: true, align: 8)
!4630 = !DICompositeType(tag: DW_TAG_array_type, baseType: !232, size: 152, elements: !4631)
!4631 = !{!4632}
!4632 = !DISubrange(count: 19)
!4633 = !DIGlobalVariableExpression(var: !4634, expr: !DIExpression())
!4634 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_srcversion11", scope: !4602, file: !4608, line: 72, type: !4635, isLocal: true, isDefinition: true, align: 8)
!4635 = !DICompositeType(tag: DW_TAG_array_type, baseType: !232, size: 280, elements: !4636)
!4636 = !{!4637}
!4637 = !DISubrange(count: 35)
!4638 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module", file: !6, line: 328, size: 4096, align: 512, elements: !4639)
!4639 = !{!4640, !4641, !4647, !4648, !4990, !5016, !5017, !5018, !5019, !5026, !5027, !5028, !5029, !5076, !5077, !5078, !5079, !5080, !5081, !5082, !5083, !5084, !5085, !5086, !5087, !5104, !5105, !5109, !5110, !5111, !5112, !5118, !5135, !5136, !5137, !5138, !5139, !5140, !5141, !5142, !5143, !5144}
!4640 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !4638, file: !6, line: 329, baseType: !5, size: 32)
!4641 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !4638, file: !6, line: 332, baseType: !4642, size: 64, offset: 32)
!4642 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_head", file: !213, line: 185, size: 64, elements: !4643)
!4643 = !{!4644, !4646}
!4644 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !4642, file: !213, line: 186, baseType: !4645, size: 32)
!4645 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4642, size: 32)
!4646 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !4642, file: !213, line: 186, baseType: !4645, size: 32, offset: 32)
!4647 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4638, file: !6, line: 335, baseType: !219, size: 480, offset: 96)
!4648 = !DIDerivedType(tag: DW_TAG_member, name: "mkobj", scope: !4638, file: !6, line: 338, baseType: !4649, size: 416, offset: 576)
!4649 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_kobject", file: !6, line: 42, size: 416, elements: !4650)
!4650 = !{!4651, !4980, !4982, !4983, !4984}
!4651 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !4649, file: !6, line: 43, baseType: !4652, size: 288)
!4652 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobject", file: !228, line: 65, size: 288, elements: !4653)
!4653 = !{!4654, !4655, !4656, !4658, !4715, !4761, !4967, !4975, !4976, !4977, !4978, !4979}
!4654 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4652, file: !228, line: 66, baseType: !231, size: 32)
!4655 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !4652, file: !228, line: 67, baseType: !4642, size: 64, offset: 32)
!4656 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !4652, file: !228, line: 68, baseType: !4657, size: 32, offset: 96)
!4657 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4652, size: 32)
!4658 = !DIDerivedType(tag: DW_TAG_member, name: "kset", scope: !4652, file: !228, line: 69, baseType: !4659, size: 32, offset: 128)
!4659 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4660, size: 32)
!4660 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kset", file: !228, line: 189, size: 416, elements: !4661)
!4661 = !{!4662, !4663, !4686, !4687}
!4662 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !4660, file: !228, line: 190, baseType: !4642, size: 64)
!4663 = !DIDerivedType(tag: DW_TAG_member, name: "list_lock", scope: !4660, file: !228, line: 191, baseType: !4664, size: 32, offset: 64)
!4664 = !DIDerivedType(tag: DW_TAG_typedef, name: "spinlock_t", file: !243, line: 76, baseType: !4665)
!4665 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "spinlock", file: !243, line: 64, size: 32, elements: !4666)
!4666 = !{!4667}
!4667 = !DIDerivedType(tag: DW_TAG_member, scope: !4665, file: !243, line: 65, baseType: !4668, size: 32)
!4668 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4665, file: !243, line: 65, size: 32, elements: !4669)
!4669 = !{!4670}
!4670 = !DIDerivedType(tag: DW_TAG_member, name: "rlock", scope: !4668, file: !243, line: 66, baseType: !4671, size: 32)
!4671 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "raw_spinlock", file: !243, line: 20, size: 32, elements: !4672)
!4672 = !{!4673}
!4673 = !DIDerivedType(tag: DW_TAG_member, name: "raw_lock", scope: !4671, file: !243, line: 21, baseType: !4674, size: 32)
!4674 = !DIDerivedType(tag: DW_TAG_typedef, name: "arch_spinlock_t", file: !254, line: 24, baseType: !4675)
!4675 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !254, line: 11, size: 32, elements: !4676)
!4676 = !{!4677}
!4677 = !DIDerivedType(tag: DW_TAG_member, scope: !4675, file: !254, line: 12, baseType: !4678, size: 32)
!4678 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4675, file: !254, line: 12, size: 32, elements: !4679)
!4679 = !{!4680, !4681}
!4680 = !DIDerivedType(tag: DW_TAG_member, name: "slock", scope: !4678, file: !254, line: 13, baseType: !261, size: 32)
!4681 = !DIDerivedType(tag: DW_TAG_member, name: "tickets", scope: !4678, file: !254, line: 22, baseType: !4682, size: 32)
!4682 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__raw_tickets", file: !254, line: 14, size: 32, elements: !4683)
!4683 = !{!4684, !4685}
!4684 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !4682, file: !254, line: 19, baseType: !267, size: 16)
!4685 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !4682, file: !254, line: 20, baseType: !267, size: 16, offset: 16)
!4686 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !4660, file: !228, line: 192, baseType: !4652, size: 288, offset: 96)
!4687 = !DIDerivedType(tag: DW_TAG_member, name: "uevent_ops", scope: !4660, file: !228, line: 193, baseType: !4688, size: 32, offset: 384)
!4688 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4689, size: 32)
!4689 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4690)
!4690 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kset_uevent_ops", file: !228, line: 153, size: 96, elements: !4691)
!4691 = !{!4692, !4697, !4702}
!4692 = !DIDerivedType(tag: DW_TAG_member, name: "filter", scope: !4690, file: !228, line: 154, baseType: !4693, size: 32)
!4693 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4694)
!4694 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4695, size: 32)
!4695 = !DISubroutineType(types: !4696)
!4696 = !{!206, !4659, !4657}
!4697 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4690, file: !228, line: 155, baseType: !4698, size: 32, offset: 32)
!4698 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4699)
!4699 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4700, size: 32)
!4700 = !DISubroutineType(types: !4701)
!4701 = !{!231, !4659, !4657}
!4702 = !DIDerivedType(tag: DW_TAG_member, name: "uevent", scope: !4690, file: !228, line: 156, baseType: !4703, size: 32, offset: 64)
!4703 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4704)
!4704 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4705, size: 32)
!4705 = !DISubroutineType(types: !4706)
!4706 = !{!206, !4659, !4657, !4707}
!4707 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4708, size: 32)
!4708 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_uevent_env", file: !228, line: 145, size: 17568, elements: !4709)
!4709 = !{!4710, !4711, !4712, !4713, !4714}
!4710 = !DIDerivedType(tag: DW_TAG_member, name: "argv", scope: !4708, file: !228, line: 146, baseType: !295, size: 96)
!4711 = !DIDerivedType(tag: DW_TAG_member, name: "envp", scope: !4708, file: !228, line: 147, baseType: !300, size: 1024, offset: 96)
!4712 = !DIDerivedType(tag: DW_TAG_member, name: "envp_idx", scope: !4708, file: !228, line: 148, baseType: !206, size: 32, offset: 1120)
!4713 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !4708, file: !228, line: 149, baseType: !305, size: 16384, offset: 1152)
!4714 = !DIDerivedType(tag: DW_TAG_member, name: "buflen", scope: !4708, file: !228, line: 150, baseType: !206, size: 32, offset: 17536)
!4715 = !DIDerivedType(tag: DW_TAG_member, name: "ktype", scope: !4652, file: !228, line: 70, baseType: !4716, size: 32, offset: 160)
!4716 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4717, size: 32)
!4717 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_type", file: !228, line: 137, size: 160, elements: !4718)
!4718 = !{!4719, !4723, !4741, !4743, !4757}
!4719 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !4717, file: !228, line: 138, baseType: !4720, size: 32)
!4720 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4721, size: 32)
!4721 = !DISubroutineType(types: !4722)
!4722 = !{null, !4657}
!4723 = !DIDerivedType(tag: DW_TAG_member, name: "sysfs_ops", scope: !4717, file: !228, line: 139, baseType: !4724, size: 32, offset: 32)
!4724 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4725, size: 32)
!4725 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4726)
!4726 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sysfs_ops", file: !321, line: 216, size: 64, elements: !4727)
!4727 = !{!4728, !4737}
!4728 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !4726, file: !321, line: 217, baseType: !4729, size: 32)
!4729 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4730, size: 32)
!4730 = !DISubroutineType(types: !4731)
!4731 = !{!327, !4657, !4732, !296}
!4732 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4733, size: 32)
!4733 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "attribute", file: !321, line: 30, size: 64, elements: !4734)
!4734 = !{!4735, !4736}
!4735 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4733, file: !321, line: 31, baseType: !231, size: 32)
!4736 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !4733, file: !321, line: 32, baseType: !335, size: 16, offset: 32)
!4737 = !DIDerivedType(tag: DW_TAG_member, name: "store", scope: !4726, file: !321, line: 218, baseType: !4738, size: 32, offset: 32)
!4738 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4739, size: 32)
!4739 = !DISubroutineType(types: !4740)
!4740 = !{!327, !4657, !4732, !231, !340}
!4741 = !DIDerivedType(tag: DW_TAG_member, name: "default_attrs", scope: !4717, file: !228, line: 140, baseType: !4742, size: 32, offset: 64)
!4742 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4732, size: 32)
!4743 = !DIDerivedType(tag: DW_TAG_member, name: "child_ns_type", scope: !4717, file: !228, line: 141, baseType: !4744, size: 32, offset: 96)
!4744 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4745, size: 32)
!4745 = !DISubroutineType(types: !4746)
!4746 = !{!4747, !4657}
!4747 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4748, size: 32)
!4748 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4749)
!4749 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_ns_type_operations", file: !14, line: 40, size: 192, elements: !4750)
!4750 = !{!4751, !4752, !4753, !4754, !4755, !4756}
!4751 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !4749, file: !14, line: 41, baseType: !13, size: 32)
!4752 = !DIDerivedType(tag: DW_TAG_member, name: "current_may_mount", scope: !4749, file: !14, line: 42, baseType: !354, size: 32, offset: 32)
!4753 = !DIDerivedType(tag: DW_TAG_member, name: "grab_current_ns", scope: !4749, file: !14, line: 43, baseType: !360, size: 32, offset: 64)
!4754 = !DIDerivedType(tag: DW_TAG_member, name: "netlink_ns", scope: !4749, file: !14, line: 44, baseType: !365, size: 32, offset: 96)
!4755 = !DIDerivedType(tag: DW_TAG_member, name: "initial_ns", scope: !4749, file: !14, line: 45, baseType: !373, size: 32, offset: 128)
!4756 = !DIDerivedType(tag: DW_TAG_member, name: "drop_ns", scope: !4749, file: !14, line: 46, baseType: !377, size: 32, offset: 160)
!4757 = !DIDerivedType(tag: DW_TAG_member, name: "namespace", scope: !4717, file: !228, line: 142, baseType: !4758, size: 32, offset: 128)
!4758 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4759, size: 32)
!4759 = !DISubroutineType(types: !4760)
!4760 = !{!368, !4657}
!4761 = !DIDerivedType(tag: DW_TAG_member, name: "sd", scope: !4652, file: !228, line: 71, baseType: !4762, size: 32, offset: 192)
!4762 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4763, size: 32)
!4763 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_node", file: !387, line: 128, size: 704, elements: !4764)
!4764 = !{!4765, !4770, !4771, !4772, !4773, !4780, !4781, !4782, !4954, !4955, !4964, !4965, !4966}
!4765 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !4763, file: !387, line: 129, baseType: !4766, size: 32)
!4766 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_t", file: !213, line: 177, baseType: !4767)
!4767 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !213, line: 175, size: 32, elements: !4768)
!4768 = !{!4769}
!4769 = !DIDerivedType(tag: DW_TAG_member, name: "counter", scope: !4767, file: !213, line: 176, baseType: !206, size: 32)
!4770 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !4763, file: !387, line: 130, baseType: !4766, size: 32, offset: 32)
!4771 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !4763, file: !387, line: 140, baseType: !4762, size: 32, offset: 64)
!4772 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4763, file: !387, line: 141, baseType: !231, size: 32, offset: 96)
!4773 = !DIDerivedType(tag: DW_TAG_member, name: "rb", scope: !4763, file: !387, line: 143, baseType: !4774, size: 96, align: 32, offset: 128)
!4774 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rb_node", file: !399, line: 36, size: 96, align: 32, elements: !4775)
!4775 = !{!4776, !4777, !4779}
!4776 = !DIDerivedType(tag: DW_TAG_member, name: "__rb_parent_color", scope: !4774, file: !399, line: 37, baseType: !402, size: 32)
!4777 = !DIDerivedType(tag: DW_TAG_member, name: "rb_right", scope: !4774, file: !399, line: 38, baseType: !4778, size: 32, offset: 32)
!4778 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4774, size: 32)
!4779 = !DIDerivedType(tag: DW_TAG_member, name: "rb_left", scope: !4774, file: !399, line: 39, baseType: !4778, size: 32, offset: 64)
!4780 = !DIDerivedType(tag: DW_TAG_member, name: "ns", scope: !4763, file: !387, line: 145, baseType: !368, size: 32, offset: 224)
!4781 = !DIDerivedType(tag: DW_TAG_member, name: "hash", scope: !4763, file: !387, line: 146, baseType: !7, size: 32, offset: 256)
!4782 = !DIDerivedType(tag: DW_TAG_member, scope: !4763, file: !387, line: 147, baseType: !4783, size: 192, offset: 320)
!4783 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4763, file: !387, line: 147, size: 192, elements: !4784)
!4784 = !{!4785, !4872, !4876}
!4785 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !4783, file: !387, line: 148, baseType: !4786, size: 96)
!4786 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_dir", file: !387, line: 81, size: 96, elements: !4787)
!4787 = !{!4788, !4789, !4793}
!4788 = !DIDerivedType(tag: DW_TAG_member, name: "subdirs", scope: !4786, file: !387, line: 82, baseType: !402, size: 32)
!4789 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !4786, file: !387, line: 84, baseType: !4790, size: 32, offset: 32)
!4790 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rb_root", file: !399, line: 43, size: 32, elements: !4791)
!4791 = !{!4792}
!4792 = !DIDerivedType(tag: DW_TAG_member, name: "rb_node", scope: !4790, file: !399, line: 44, baseType: !4778, size: 32)
!4793 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !4786, file: !387, line: 90, baseType: !4794, size: 32, offset: 64)
!4794 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4795, size: 32)
!4795 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_root", file: !387, line: 181, size: 384, elements: !4796)
!4796 = !{!4797, !4798, !4799, !4833, !4834, !4865, !4866}
!4797 = !DIDerivedType(tag: DW_TAG_member, name: "kn", scope: !4795, file: !387, line: 183, baseType: !4762, size: 32)
!4798 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4795, file: !387, line: 184, baseType: !7, size: 32, offset: 32)
!4799 = !DIDerivedType(tag: DW_TAG_member, name: "ino_idr", scope: !4795, file: !387, line: 187, baseType: !4800, size: 96, offset: 64)
!4800 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "idr", file: !427, line: 19, size: 96, elements: !4801)
!4801 = !{!4802, !4832}
!4802 = !DIDerivedType(tag: DW_TAG_member, name: "idr_rt", scope: !4800, file: !427, line: 20, baseType: !4803, size: 64)
!4803 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "radix_tree_root", file: !431, line: 112, size: 64, elements: !4804)
!4804 = !{!4805, !4806}
!4805 = !DIDerivedType(tag: DW_TAG_member, name: "gfp_mask", scope: !4803, file: !431, line: 113, baseType: !434, size: 32)
!4806 = !DIDerivedType(tag: DW_TAG_member, name: "rnode", scope: !4803, file: !431, line: 114, baseType: !4807, size: 32, offset: 32)
!4807 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4808, size: 32)
!4808 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "radix_tree_node", file: !431, line: 93, size: 2400, elements: !4809)
!4809 = !{!4810, !4811, !4812, !4813, !4814, !4815, !4817, !4830, !4831}
!4810 = !DIDerivedType(tag: DW_TAG_member, name: "shift", scope: !4808, file: !431, line: 94, baseType: !440, size: 8)
!4811 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !4808, file: !431, line: 95, baseType: !440, size: 8, offset: 8)
!4812 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !4808, file: !431, line: 96, baseType: !440, size: 8, offset: 16)
!4813 = !DIDerivedType(tag: DW_TAG_member, name: "exceptional", scope: !4808, file: !431, line: 97, baseType: !440, size: 8, offset: 24)
!4814 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !4808, file: !431, line: 98, baseType: !4807, size: 32, offset: 32)
!4815 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !4808, file: !431, line: 99, baseType: !4816, size: 32, offset: 64)
!4816 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4803, size: 32)
!4817 = !DIDerivedType(tag: DW_TAG_member, scope: !4808, file: !431, line: 100, baseType: !4818, size: 64, offset: 96)
!4818 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4808, file: !431, line: 100, size: 64, elements: !4819)
!4819 = !{!4820, !4821}
!4820 = !DIDerivedType(tag: DW_TAG_member, name: "private_list", scope: !4818, file: !431, line: 101, baseType: !4642, size: 64)
!4821 = !DIDerivedType(tag: DW_TAG_member, name: "callback_head", scope: !4818, file: !431, line: 102, baseType: !4822, size: 64, align: 32)
!4822 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "callback_head", file: !213, line: 223, size: 64, align: 32, elements: !4823)
!4823 = !{!4824, !4826}
!4824 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !4822, file: !213, line: 224, baseType: !4825, size: 32)
!4825 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4822, size: 32)
!4826 = !DIDerivedType(tag: DW_TAG_member, name: "func", scope: !4822, file: !213, line: 225, baseType: !4827, size: 32, offset: 32)
!4827 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4828, size: 32)
!4828 = !DISubroutineType(types: !4829)
!4829 = !{null, !4825}
!4830 = !DIDerivedType(tag: DW_TAG_member, name: "slots", scope: !4808, file: !431, line: 104, baseType: !461, size: 2048, offset: 160)
!4831 = !DIDerivedType(tag: DW_TAG_member, name: "tags", scope: !4808, file: !431, line: 105, baseType: !465, size: 192, offset: 2208)
!4832 = !DIDerivedType(tag: DW_TAG_member, name: "idr_next", scope: !4800, file: !427, line: 21, baseType: !7, size: 32, offset: 64)
!4833 = !DIDerivedType(tag: DW_TAG_member, name: "next_generation", scope: !4795, file: !387, line: 188, baseType: !261, size: 32, offset: 160)
!4834 = !DIDerivedType(tag: DW_TAG_member, name: "syscall_ops", scope: !4795, file: !387, line: 189, baseType: !4835, size: 32, offset: 192)
!4835 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4836, size: 32)
!4836 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_syscall_ops", file: !387, line: 168, size: 192, elements: !4837)
!4837 = !{!4838, !4842, !4849, !4853, !4857, !4861}
!4838 = !DIDerivedType(tag: DW_TAG_member, name: "remount_fs", scope: !4836, file: !387, line: 169, baseType: !4839, size: 32)
!4839 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4840, size: 32)
!4840 = !DISubroutineType(types: !4841)
!4841 = !{!206, !4794, !478, !296}
!4842 = !DIDerivedType(tag: DW_TAG_member, name: "show_options", scope: !4836, file: !387, line: 170, baseType: !4843, size: 32, offset: 32)
!4843 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4844, size: 32)
!4844 = !DISubroutineType(types: !4845)
!4845 = !{!206, !4846, !4794}
!4846 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4847, size: 32)
!4847 = !DICompositeType(tag: DW_TAG_structure_type, name: "seq_file", file: !4848, line: 23, flags: DIFlagFwdDecl)
!4848 = !DIFile(filename: "./arch/arm/include/asm/smp.h", directory: "/home/swb/ldr-linux")
!4849 = !DIDerivedType(tag: DW_TAG_member, name: "mkdir", scope: !4836, file: !387, line: 172, baseType: !4850, size: 32, offset: 64)
!4850 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4851, size: 32)
!4851 = !DISubroutineType(types: !4852)
!4852 = !{!206, !4762, !231, !335}
!4853 = !DIDerivedType(tag: DW_TAG_member, name: "rmdir", scope: !4836, file: !387, line: 174, baseType: !4854, size: 32, offset: 96)
!4854 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4855, size: 32)
!4855 = !DISubroutineType(types: !4856)
!4856 = !{!206, !4762}
!4857 = !DIDerivedType(tag: DW_TAG_member, name: "rename", scope: !4836, file: !387, line: 175, baseType: !4858, size: 32, offset: 128)
!4858 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4859, size: 32)
!4859 = !DISubroutineType(types: !4860)
!4860 = !{!206, !4762, !4762, !231}
!4861 = !DIDerivedType(tag: DW_TAG_member, name: "show_path", scope: !4836, file: !387, line: 177, baseType: !4862, size: 32, offset: 160)
!4862 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4863, size: 32)
!4863 = !DISubroutineType(types: !4864)
!4864 = !{!206, !4846, !4762, !4794}
!4865 = !DIDerivedType(tag: DW_TAG_member, name: "supers", scope: !4795, file: !387, line: 192, baseType: !4642, size: 64, offset: 224)
!4866 = !DIDerivedType(tag: DW_TAG_member, name: "deactivate_waitq", scope: !4795, file: !387, line: 194, baseType: !4867, size: 96, offset: 288)
!4867 = !DIDerivedType(tag: DW_TAG_typedef, name: "wait_queue_head_t", file: !1295, line: 38, baseType: !4868)
!4868 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "wait_queue_head", file: !1295, line: 34, size: 96, elements: !4869)
!4869 = !{!4870, !4871}
!4870 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !4868, file: !1295, line: 35, baseType: !4664, size: 32)
!4871 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !4868, file: !1295, line: 36, baseType: !4642, size: 64, offset: 32)
!4872 = !DIDerivedType(tag: DW_TAG_member, name: "symlink", scope: !4783, file: !387, line: 149, baseType: !4873, size: 32)
!4873 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_symlink", file: !387, line: 93, size: 32, elements: !4874)
!4874 = !{!4875}
!4875 = !DIDerivedType(tag: DW_TAG_member, name: "target_kn", scope: !4873, file: !387, line: 94, baseType: !4762, size: 32)
!4876 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !4783, file: !387, line: 150, baseType: !4877, size: 192)
!4877 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_attr", file: !387, line: 97, size: 192, elements: !4878)
!4878 = !{!4879, !4951, !4952, !4953}
!4879 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !4877, file: !387, line: 98, baseType: !4880, size: 32)
!4880 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4881, size: 32)
!4881 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4882)
!4882 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_ops", file: !387, line: 217, size: 352, elements: !4883)
!4883 = !{!4884, !4917, !4921, !4925, !4929, !4933, !4937, !4941, !4942, !4943, !4944}
!4884 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !4882, file: !387, line: 222, baseType: !4885, size: 32)
!4885 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4886, size: 32)
!4886 = !DISubroutineType(types: !4887)
!4887 = !{!206, !4888}
!4888 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4889, size: 32)
!4889 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_open_file", file: !387, line: 197, size: 672, elements: !4890)
!4890 = !{!4891, !4892, !4896, !4897, !4898, !4909, !4910, !4911, !4912, !4913, !4914, !4915, !4916}
!4891 = !DIDerivedType(tag: DW_TAG_member, name: "kn", scope: !4889, file: !387, line: 199, baseType: !4762, size: 32)
!4892 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !4889, file: !387, line: 200, baseType: !4893, size: 32, offset: 32)
!4893 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4894, size: 32)
!4894 = !DICompositeType(tag: DW_TAG_structure_type, name: "file", file: !4895, line: 12, flags: DIFlagFwdDecl)
!4895 = !DIFile(filename: "./include/linux/umh.h", directory: "/home/swb/ldr-linux")
!4896 = !DIDerivedType(tag: DW_TAG_member, name: "seq_file", scope: !4889, file: !387, line: 201, baseType: !4846, size: 32, offset: 64)
!4897 = !DIDerivedType(tag: DW_TAG_member, name: "priv", scope: !4889, file: !387, line: 202, baseType: !363, size: 32, offset: 96)
!4898 = !DIDerivedType(tag: DW_TAG_member, name: "mutex", scope: !4889, file: !387, line: 205, baseType: !4899, size: 160, offset: 128)
!4899 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mutex", file: !501, line: 54, size: 160, elements: !4900)
!4900 = !{!4901, !4903, !4904, !4908}
!4901 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !4899, file: !501, line: 55, baseType: !4902, size: 32)
!4902 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_long_t", file: !505, line: 31, baseType: !4766)
!4903 = !DIDerivedType(tag: DW_TAG_member, name: "wait_lock", scope: !4899, file: !501, line: 56, baseType: !4664, size: 32, offset: 32)
!4904 = !DIDerivedType(tag: DW_TAG_member, name: "osq", scope: !4899, file: !501, line: 58, baseType: !4905, size: 32, offset: 64)
!4905 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "optimistic_spin_queue", file: !509, line: 15, size: 32, elements: !4906)
!4906 = !{!4907}
!4907 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !4905, file: !509, line: 20, baseType: !4766, size: 32)
!4908 = !DIDerivedType(tag: DW_TAG_member, name: "wait_list", scope: !4899, file: !501, line: 60, baseType: !4642, size: 64, offset: 96)
!4909 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc_mutex", scope: !4889, file: !387, line: 206, baseType: !4899, size: 160, offset: 288)
!4910 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !4889, file: !387, line: 207, baseType: !206, size: 32, offset: 448)
!4911 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !4889, file: !387, line: 208, baseType: !4642, size: 64, offset: 480)
!4912 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc_buf", scope: !4889, file: !387, line: 209, baseType: !296, size: 32, offset: 544)
!4913 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_write_len", scope: !4889, file: !387, line: 211, baseType: !340, size: 32, offset: 576)
!4914 = !DIDerivedType(tag: DW_TAG_member, name: "mmapped", scope: !4889, file: !387, line: 212, baseType: !357, size: 1, offset: 608, flags: DIFlagBitField, extraData: i64 608)
!4915 = !DIDerivedType(tag: DW_TAG_member, name: "released", scope: !4889, file: !387, line: 213, baseType: !357, size: 1, offset: 609, flags: DIFlagBitField, extraData: i64 608)
!4916 = !DIDerivedType(tag: DW_TAG_member, name: "vm_ops", scope: !4889, file: !387, line: 214, baseType: !1195, size: 32, offset: 640)
!4917 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !4882, file: !387, line: 223, baseType: !4918, size: 32, offset: 32)
!4918 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4919, size: 32)
!4919 = !DISubroutineType(types: !4920)
!4920 = !{null, !4888}
!4921 = !DIDerivedType(tag: DW_TAG_member, name: "seq_show", scope: !4882, file: !387, line: 236, baseType: !4922, size: 32, offset: 64)
!4922 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4923, size: 32)
!4923 = !DISubroutineType(types: !4924)
!4924 = !{!206, !4846, !363}
!4925 = !DIDerivedType(tag: DW_TAG_member, name: "seq_start", scope: !4882, file: !387, line: 238, baseType: !4926, size: 32, offset: 96)
!4926 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4927, size: 32)
!4927 = !DISubroutineType(types: !4928)
!4928 = !{!363, !4846, !522}
!4929 = !DIDerivedType(tag: DW_TAG_member, name: "seq_next", scope: !4882, file: !387, line: 239, baseType: !4930, size: 32, offset: 128)
!4930 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4931, size: 32)
!4931 = !DISubroutineType(types: !4932)
!4932 = !{!363, !4846, !363, !522}
!4933 = !DIDerivedType(tag: DW_TAG_member, name: "seq_stop", scope: !4882, file: !387, line: 240, baseType: !4934, size: 32, offset: 160)
!4934 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4935, size: 32)
!4935 = !DISubroutineType(types: !4936)
!4936 = !{null, !4846, !363}
!4937 = !DIDerivedType(tag: DW_TAG_member, name: "read", scope: !4882, file: !387, line: 242, baseType: !4938, size: 32, offset: 192)
!4938 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4939, size: 32)
!4939 = !DISubroutineType(types: !4940)
!4940 = !{!327, !4888, !296, !340, !493}
!4941 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_write_len", scope: !4882, file: !387, line: 252, baseType: !340, size: 32, offset: 224)
!4942 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc", scope: !4882, file: !387, line: 259, baseType: !357, size: 8, offset: 256)
!4943 = !DIDerivedType(tag: DW_TAG_member, name: "write", scope: !4882, file: !387, line: 260, baseType: !4938, size: 32, offset: 288)
!4944 = !DIDerivedType(tag: DW_TAG_member, name: "mmap", scope: !4882, file: !387, line: 263, baseType: !4945, size: 32, offset: 320)
!4945 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4946, size: 32)
!4946 = !DISubroutineType(types: !4947)
!4947 = !{!206, !4888, !4948}
!4948 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4949, size: 32)
!4949 = !DICompositeType(tag: DW_TAG_structure_type, name: "vm_area_struct", file: !4950, line: 111, flags: DIFlagFwdDecl)
!4950 = !DIFile(filename: "./arch/arm/include/asm/page.h", directory: "/home/swb/ldr-linux")
!4951 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !4877, file: !387, line: 99, baseType: !2854, size: 32, offset: 32)
!4952 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !4877, file: !387, line: 100, baseType: !493, size: 64, offset: 64)
!4953 = !DIDerivedType(tag: DW_TAG_member, name: "notify_next", scope: !4877, file: !387, line: 101, baseType: !4762, size: 32, offset: 128)
!4954 = !DIDerivedType(tag: DW_TAG_member, name: "priv", scope: !4763, file: !387, line: 153, baseType: !363, size: 32, offset: 512)
!4955 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !4763, file: !387, line: 155, baseType: !4956, size: 64, offset: 576)
!4956 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "kernfs_node_id", file: !387, line: 105, size: 64, elements: !4957)
!4957 = !{!4958, !4963}
!4958 = !DIDerivedType(tag: DW_TAG_member, scope: !4956, file: !387, line: 106, baseType: !4959, size: 64)
!4959 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !4956, file: !387, line: 106, size: 64, elements: !4960)
!4960 = !{!4961, !4962}
!4961 = !DIDerivedType(tag: DW_TAG_member, name: "ino", scope: !4959, file: !387, line: 113, baseType: !261, size: 32)
!4962 = !DIDerivedType(tag: DW_TAG_member, name: "generation", scope: !4959, file: !387, line: 114, baseType: !261, size: 32, offset: 32)
!4963 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !4956, file: !387, line: 116, baseType: !497, size: 64)
!4964 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4763, file: !387, line: 156, baseType: !268, size: 16, offset: 640)
!4965 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !4763, file: !387, line: 157, baseType: !335, size: 16, offset: 656)
!4966 = !DIDerivedType(tag: DW_TAG_member, name: "iattr", scope: !4763, file: !387, line: 158, baseType: !2871, size: 32, offset: 672)
!4967 = !DIDerivedType(tag: DW_TAG_member, name: "kref", scope: !4652, file: !228, line: 72, baseType: !4968, size: 32, offset: 224)
!4968 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kref", file: !2875, line: 21, size: 32, elements: !4969)
!4969 = !{!4970}
!4970 = !DIDerivedType(tag: DW_TAG_member, name: "refcount", scope: !4968, file: !2875, line: 22, baseType: !4971, size: 32)
!4971 = !DIDerivedType(tag: DW_TAG_typedef, name: "refcount_t", file: !1493, line: 20, baseType: !4972)
!4972 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "refcount_struct", file: !1493, line: 18, size: 32, elements: !4973)
!4973 = !{!4974}
!4974 = !DIDerivedType(tag: DW_TAG_member, name: "refs", scope: !4972, file: !1493, line: 19, baseType: !4766, size: 32)
!4975 = !DIDerivedType(tag: DW_TAG_member, name: "state_initialized", scope: !4652, file: !228, line: 76, baseType: !7, size: 1, offset: 256, flags: DIFlagBitField, extraData: i64 256)
!4976 = !DIDerivedType(tag: DW_TAG_member, name: "state_in_sysfs", scope: !4652, file: !228, line: 77, baseType: !7, size: 1, offset: 257, flags: DIFlagBitField, extraData: i64 256)
!4977 = !DIDerivedType(tag: DW_TAG_member, name: "state_add_uevent_sent", scope: !4652, file: !228, line: 78, baseType: !7, size: 1, offset: 258, flags: DIFlagBitField, extraData: i64 256)
!4978 = !DIDerivedType(tag: DW_TAG_member, name: "state_remove_uevent_sent", scope: !4652, file: !228, line: 79, baseType: !7, size: 1, offset: 259, flags: DIFlagBitField, extraData: i64 256)
!4979 = !DIDerivedType(tag: DW_TAG_member, name: "uevent_suppress", scope: !4652, file: !228, line: 80, baseType: !7, size: 1, offset: 260, flags: DIFlagBitField, extraData: i64 256)
!4980 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !4649, file: !6, line: 44, baseType: !4981, size: 32, offset: 288)
!4981 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4638, size: 32)
!4982 = !DIDerivedType(tag: DW_TAG_member, name: "drivers_dir", scope: !4649, file: !6, line: 45, baseType: !4657, size: 32, offset: 320)
!4983 = !DIDerivedType(tag: DW_TAG_member, name: "mp", scope: !4649, file: !6, line: 46, baseType: !2886, size: 32, offset: 352)
!4984 = !DIDerivedType(tag: DW_TAG_member, name: "kobj_completion", scope: !4649, file: !6, line: 47, baseType: !4985, size: 32, offset: 384)
!4985 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4986, size: 32)
!4986 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "completion", file: !1290, line: 29, size: 128, elements: !4987)
!4987 = !{!4988, !4989}
!4988 = !DIDerivedType(tag: DW_TAG_member, name: "done", scope: !4986, file: !1290, line: 30, baseType: !7, size: 32)
!4989 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !4986, file: !1290, line: 31, baseType: !4867, size: 96, offset: 32)
!4990 = !DIDerivedType(tag: DW_TAG_member, name: "modinfo_attrs", scope: !4638, file: !6, line: 339, baseType: !4991, size: 32, offset: 992)
!4991 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4992, size: 32)
!4992 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_attribute", file: !6, line: 50, size: 224, elements: !4993)
!4993 = !{!4994, !4995, !5000, !5004, !5008, !5012}
!4994 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !4992, file: !6, line: 51, baseType: !4733, size: 64)
!4995 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !4992, file: !6, line: 52, baseType: !4996, size: 32, offset: 64)
!4996 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4997, size: 32)
!4997 = !DISubroutineType(types: !4998)
!4998 = !{!327, !4991, !4999, !296}
!4999 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4649, size: 32)
!5000 = !DIDerivedType(tag: DW_TAG_member, name: "store", scope: !4992, file: !6, line: 54, baseType: !5001, size: 32, offset: 96)
!5001 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5002, size: 32)
!5002 = !DISubroutineType(types: !5003)
!5003 = !{!327, !4991, !4999, !231, !340}
!5004 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !4992, file: !6, line: 56, baseType: !5005, size: 32, offset: 128)
!5005 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5006, size: 32)
!5006 = !DISubroutineType(types: !5007)
!5007 = !{null, !4981, !231}
!5008 = !DIDerivedType(tag: DW_TAG_member, name: "test", scope: !4992, file: !6, line: 57, baseType: !5009, size: 32, offset: 160)
!5009 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5010, size: 32)
!5010 = !DISubroutineType(types: !5011)
!5011 = !{!206, !4981}
!5012 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !4992, file: !6, line: 58, baseType: !5013, size: 32, offset: 192)
!5013 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5014, size: 32)
!5014 = !DISubroutineType(types: !5015)
!5015 = !{null, !4981}
!5016 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !4638, file: !6, line: 340, baseType: !231, size: 32, offset: 1024)
!5017 = !DIDerivedType(tag: DW_TAG_member, name: "srcversion", scope: !4638, file: !6, line: 341, baseType: !231, size: 32, offset: 1056)
!5018 = !DIDerivedType(tag: DW_TAG_member, name: "holders_dir", scope: !4638, file: !6, line: 342, baseType: !4657, size: 32, offset: 1088)
!5019 = !DIDerivedType(tag: DW_TAG_member, name: "syms", scope: !4638, file: !6, line: 345, baseType: !5020, size: 32, offset: 1120)
!5020 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5021, size: 32)
!5021 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5022)
!5022 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_symbol", file: !2922, line: 27, size: 64, elements: !5023)
!5023 = !{!5024, !5025}
!5024 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !5022, file: !2922, line: 29, baseType: !402, size: 32)
!5025 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !5022, file: !2922, line: 30, baseType: !231, size: 32, offset: 32)
!5026 = !DIDerivedType(tag: DW_TAG_member, name: "crcs", scope: !4638, file: !6, line: 346, baseType: !2927, size: 32, offset: 1152)
!5027 = !DIDerivedType(tag: DW_TAG_member, name: "num_syms", scope: !4638, file: !6, line: 347, baseType: !7, size: 32, offset: 1184)
!5028 = !DIDerivedType(tag: DW_TAG_member, name: "param_lock", scope: !4638, file: !6, line: 351, baseType: !4899, size: 160, offset: 1216)
!5029 = !DIDerivedType(tag: DW_TAG_member, name: "kp", scope: !4638, file: !6, line: 353, baseType: !5030, size: 32, offset: 1376)
!5030 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5031, size: 32)
!5031 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_param", file: !2935, line: 71, size: 160, elements: !5032)
!5032 = !{!5033, !5034, !5035, !5052, !5053, !5054, !5055}
!5033 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !5031, file: !2935, line: 72, baseType: !231, size: 32)
!5034 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !5031, file: !2935, line: 73, baseType: !4981, size: 32, offset: 32)
!5035 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !5031, file: !2935, line: 74, baseType: !5036, size: 32, offset: 64)
!5036 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5037, size: 32)
!5037 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5038)
!5038 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_param_ops", file: !2935, line: 49, size: 128, elements: !5039)
!5039 = !{!5040, !5041, !5047, !5051}
!5040 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !5038, file: !2935, line: 51, baseType: !7, size: 32)
!5041 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !5038, file: !2935, line: 53, baseType: !5042, size: 32, offset: 32)
!5042 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5043, size: 32)
!5043 = !DISubroutineType(types: !5044)
!5044 = !{!206, !231, !5045}
!5045 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5046, size: 32)
!5046 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5031)
!5047 = !DIDerivedType(tag: DW_TAG_member, name: "get", scope: !5038, file: !2935, line: 55, baseType: !5048, size: 32, offset: 64)
!5048 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5049, size: 32)
!5049 = !DISubroutineType(types: !5050)
!5050 = !{!206, !296, !5045}
!5051 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !5038, file: !2935, line: 57, baseType: !377, size: 32, offset: 96)
!5052 = !DIDerivedType(tag: DW_TAG_member, name: "perm", scope: !5031, file: !2935, line: 75, baseType: !2957, size: 16, offset: 96)
!5053 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !5031, file: !2935, line: 76, baseType: !2959, size: 8, offset: 112)
!5054 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !5031, file: !2935, line: 77, baseType: !1119, size: 8, offset: 120)
!5055 = !DIDerivedType(tag: DW_TAG_member, scope: !5031, file: !2935, line: 78, baseType: !5056, size: 32, offset: 128)
!5056 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !5031, file: !2935, line: 78, size: 32, elements: !5057)
!5057 = !{!5058, !5059, !5066}
!5058 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !5056, file: !2935, line: 79, baseType: !363, size: 32)
!5059 = !DIDerivedType(tag: DW_TAG_member, name: "str", scope: !5056, file: !2935, line: 80, baseType: !5060, size: 32)
!5060 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5061, size: 32)
!5061 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5062)
!5062 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kparam_string", file: !2935, line: 88, size: 64, elements: !5063)
!5063 = !{!5064, !5065}
!5064 = !DIDerivedType(tag: DW_TAG_member, name: "maxlen", scope: !5062, file: !2935, line: 89, baseType: !7, size: 32)
!5065 = !DIDerivedType(tag: DW_TAG_member, name: "string", scope: !5062, file: !2935, line: 90, baseType: !296, size: 32, offset: 32)
!5066 = !DIDerivedType(tag: DW_TAG_member, name: "arr", scope: !5056, file: !2935, line: 81, baseType: !5067, size: 32)
!5067 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5068, size: 32)
!5068 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5069)
!5069 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kparam_array", file: !2935, line: 94, size: 160, elements: !5070)
!5070 = !{!5071, !5072, !5073, !5074, !5075}
!5071 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !5069, file: !2935, line: 96, baseType: !7, size: 32)
!5072 = !DIDerivedType(tag: DW_TAG_member, name: "elemsize", scope: !5069, file: !2935, line: 97, baseType: !7, size: 32, offset: 32)
!5073 = !DIDerivedType(tag: DW_TAG_member, name: "num", scope: !5069, file: !2935, line: 98, baseType: !2286, size: 32, offset: 64)
!5074 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !5069, file: !2935, line: 99, baseType: !5036, size: 32, offset: 96)
!5075 = !DIDerivedType(tag: DW_TAG_member, name: "elem", scope: !5069, file: !2935, line: 100, baseType: !363, size: 32, offset: 128)
!5076 = !DIDerivedType(tag: DW_TAG_member, name: "num_kp", scope: !4638, file: !6, line: 354, baseType: !7, size: 32, offset: 1408)
!5077 = !DIDerivedType(tag: DW_TAG_member, name: "num_gpl_syms", scope: !4638, file: !6, line: 357, baseType: !7, size: 32, offset: 1440)
!5078 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_syms", scope: !4638, file: !6, line: 358, baseType: !5020, size: 32, offset: 1472)
!5079 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_crcs", scope: !4638, file: !6, line: 359, baseType: !2927, size: 32, offset: 1504)
!5080 = !DIDerivedType(tag: DW_TAG_member, name: "async_probe_requested", scope: !4638, file: !6, line: 378, baseType: !357, size: 8, offset: 1536)
!5081 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_future_syms", scope: !4638, file: !6, line: 381, baseType: !5020, size: 32, offset: 1568)
!5082 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_future_crcs", scope: !4638, file: !6, line: 382, baseType: !2927, size: 32, offset: 1600)
!5083 = !DIDerivedType(tag: DW_TAG_member, name: "num_gpl_future_syms", scope: !4638, file: !6, line: 383, baseType: !7, size: 32, offset: 1632)
!5084 = !DIDerivedType(tag: DW_TAG_member, name: "num_exentries", scope: !4638, file: !6, line: 386, baseType: !7, size: 32, offset: 1664)
!5085 = !DIDerivedType(tag: DW_TAG_member, name: "extable", scope: !4638, file: !6, line: 387, baseType: !2993, size: 32, offset: 1696)
!5086 = !DIDerivedType(tag: DW_TAG_member, name: "init", scope: !4638, file: !6, line: 390, baseType: !2996, size: 32, offset: 1728)
!5087 = !DIDerivedType(tag: DW_TAG_member, name: "core_layout", scope: !4638, file: !6, line: 393, baseType: !5088, size: 384, align: 512, offset: 2048)
!5088 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_layout", file: !6, line: 289, size: 384, elements: !5089)
!5089 = !{!5090, !5091, !5092, !5093, !5094, !5095}
!5090 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !5088, file: !6, line: 291, baseType: !363, size: 32)
!5091 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !5088, file: !6, line: 293, baseType: !7, size: 32, offset: 32)
!5092 = !DIDerivedType(tag: DW_TAG_member, name: "text_size", scope: !5088, file: !6, line: 295, baseType: !7, size: 32, offset: 64)
!5093 = !DIDerivedType(tag: DW_TAG_member, name: "ro_size", scope: !5088, file: !6, line: 297, baseType: !7, size: 32, offset: 96)
!5094 = !DIDerivedType(tag: DW_TAG_member, name: "ro_after_init_size", scope: !5088, file: !6, line: 299, baseType: !7, size: 32, offset: 128)
!5095 = !DIDerivedType(tag: DW_TAG_member, name: "mtn", scope: !5088, file: !6, line: 302, baseType: !5096, size: 224, offset: 160)
!5096 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_tree_node", file: !6, line: 284, size: 224, elements: !5097)
!5097 = !{!5098, !5099}
!5098 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !5096, file: !6, line: 285, baseType: !4981, size: 32)
!5099 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !5096, file: !6, line: 286, baseType: !5100, size: 192, offset: 32)
!5100 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "latch_tree_node", file: !3013, line: 39, size: 192, elements: !5101)
!5101 = !{!5102}
!5102 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !5100, file: !3013, line: 40, baseType: !5103, size: 192)
!5103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4774, size: 192, elements: !762)
!5104 = !DIDerivedType(tag: DW_TAG_member, name: "init_layout", scope: !4638, file: !6, line: 394, baseType: !5088, size: 384, offset: 2432)
!5105 = !DIDerivedType(tag: DW_TAG_member, name: "arch", scope: !4638, file: !6, line: 397, baseType: !5106, size: 224, offset: 2816)
!5106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_arch_specific", file: !3020, line: 27, size: 224, elements: !5107)
!5107 = !{!5108}
!5108 = !DIDerivedType(tag: DW_TAG_member, name: "unwind", scope: !5106, file: !3020, line: 29, baseType: !3023, size: 224)
!5109 = !DIDerivedType(tag: DW_TAG_member, name: "taints", scope: !4638, file: !6, line: 399, baseType: !402, size: 32, offset: 3040)
!5110 = !DIDerivedType(tag: DW_TAG_member, name: "num_bugs", scope: !4638, file: !6, line: 403, baseType: !7, size: 32, offset: 3072)
!5111 = !DIDerivedType(tag: DW_TAG_member, name: "bug_list", scope: !4638, file: !6, line: 404, baseType: !4642, size: 64, offset: 3104)
!5112 = !DIDerivedType(tag: DW_TAG_member, name: "bug_table", scope: !4638, file: !6, line: 405, baseType: !5113, size: 32, offset: 3168)
!5113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5114, size: 32)
!5114 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bug_entry", file: !3034, line: 21, size: 64, elements: !5115)
!5115 = !{!5116, !5117}
!5116 = !DIDerivedType(tag: DW_TAG_member, name: "bug_addr", scope: !5114, file: !3034, line: 23, baseType: !402, size: 32)
!5117 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !5114, file: !3034, line: 35, baseType: !268, size: 16, offset: 32)
!5118 = !DIDerivedType(tag: DW_TAG_member, name: "kallsyms", scope: !4638, file: !6, line: 410, baseType: !5119, size: 32, offset: 3200)
!5119 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5120, size: 32)
!5120 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_kallsyms", file: !6, line: 313, size: 96, elements: !5121)
!5121 = !{!5122, !5133, !5134}
!5122 = !DIDerivedType(tag: DW_TAG_member, name: "symtab", scope: !5120, file: !6, line: 314, baseType: !5123, size: 32)
!5123 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5124, size: 32)
!5124 = !DIDerivedType(tag: DW_TAG_typedef, name: "Elf32_Sym", file: !3045, line: 190, baseType: !5125)
!5125 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "elf32_sym", file: !3045, line: 183, size: 128, elements: !5126)
!5126 = !{!5127, !5128, !5129, !5130, !5131, !5132}
!5127 = !DIDerivedType(tag: DW_TAG_member, name: "st_name", scope: !5125, file: !3045, line: 184, baseType: !3049, size: 32)
!5128 = !DIDerivedType(tag: DW_TAG_member, name: "st_value", scope: !5125, file: !3045, line: 185, baseType: !3051, size: 32, offset: 32)
!5129 = !DIDerivedType(tag: DW_TAG_member, name: "st_size", scope: !5125, file: !3045, line: 186, baseType: !3049, size: 32, offset: 64)
!5130 = !DIDerivedType(tag: DW_TAG_member, name: "st_info", scope: !5125, file: !3045, line: 187, baseType: !440, size: 8, offset: 96)
!5131 = !DIDerivedType(tag: DW_TAG_member, name: "st_other", scope: !5125, file: !3045, line: 188, baseType: !440, size: 8, offset: 104)
!5132 = !DIDerivedType(tag: DW_TAG_member, name: "st_shndx", scope: !5125, file: !3045, line: 189, baseType: !3056, size: 16, offset: 112)
!5133 = !DIDerivedType(tag: DW_TAG_member, name: "num_symtab", scope: !5120, file: !6, line: 315, baseType: !7, size: 32, offset: 32)
!5134 = !DIDerivedType(tag: DW_TAG_member, name: "strtab", scope: !5120, file: !6, line: 316, baseType: !296, size: 32, offset: 64)
!5135 = !DIDerivedType(tag: DW_TAG_member, name: "core_kallsyms", scope: !4638, file: !6, line: 411, baseType: !5120, size: 96, offset: 3232)
!5136 = !DIDerivedType(tag: DW_TAG_member, name: "sect_attrs", scope: !4638, file: !6, line: 414, baseType: !3061, size: 32, offset: 3328)
!5137 = !DIDerivedType(tag: DW_TAG_member, name: "notes_attrs", scope: !4638, file: !6, line: 417, baseType: !3064, size: 32, offset: 3360)
!5138 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !4638, file: !6, line: 422, baseType: !296, size: 32, offset: 3392)
!5139 = !DIDerivedType(tag: DW_TAG_member, name: "percpu", scope: !4638, file: !6, line: 426, baseType: !363, size: 32, offset: 3424)
!5140 = !DIDerivedType(tag: DW_TAG_member, name: "percpu_size", scope: !4638, file: !6, line: 427, baseType: !7, size: 32, offset: 3456)
!5141 = !DIDerivedType(tag: DW_TAG_member, name: "source_list", scope: !4638, file: !6, line: 463, baseType: !4642, size: 64, offset: 3488)
!5142 = !DIDerivedType(tag: DW_TAG_member, name: "target_list", scope: !4638, file: !6, line: 465, baseType: !4642, size: 64, offset: 3552)
!5143 = !DIDerivedType(tag: DW_TAG_member, name: "exit", scope: !4638, file: !6, line: 468, baseType: !3072, size: 32, offset: 3616)
!5144 = !DIDerivedType(tag: DW_TAG_member, name: "refcnt", scope: !4638, file: !6, line: 470, baseType: !4766, size: 32, offset: 3648)
!5145 = !{!"clang version 10.0.1 "}
!5146 = !{i32 7, !"Dwarf Version", i32 4}
!5147 = !{i32 2, !"Debug Info Version", i32 3}
!5148 = !{i32 1, !"wchar_size", i32 2}
!5149 = !{i32 1, !"min_enum_size", i32 4}
!5150 = distinct !DISubprogram(name: "isl29023_init", scope: !4480, file: !4480, line: 1059, type: !2997, scopeLine: 1060, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !818)
!5151 = !DILocation(line: 1061, column: 9, scope: !5150)
!5152 = !DILocation(line: 1061, column: 2, scope: !5150)
!5153 = !DILocation(line: 0, scope: !4533)
!5154 = !DILocation(line: 898, column: 32, scope: !4539)
!5155 = !DILocation(line: 0, scope: !4539)
!5156 = !DILocation(line: 903, column: 2, scope: !4533)
!5157 = !DILocation(line: 903, column: 6, scope: !4533)
!5158 = !DILocation(line: 904, column: 44, scope: !4533)
!5159 = !DILocation(line: 905, column: 55, scope: !4533)
!5160 = !DILocation(line: 905, column: 30, scope: !4533)
!5161 = !DILocation(line: 909, column: 8, scope: !4533)
!5162 = !DILocalVariable(name: "ptr", arg: 1, scope: !5163, file: !5164, line: 34, type: !368)
!5163 = distinct !DISubprogram(name: "IS_ERR", scope: !5164, file: !5164, line: 34, type: !5165, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5167)
!5164 = !DIFile(filename: "./include/linux/err.h", directory: "/home/swb/ldr-linux")
!5165 = !DISubroutineType(types: !5166)
!5166 = !{!357, !368}
!5167 = !{!5162}
!5168 = !DILocation(line: 0, scope: !5163, inlinedAt: !5169)
!5169 = distinct !DILocation(line: 910, column: 7, scope: !5170)
!5170 = distinct !DILexicalBlock(scope: !4533, file: !4480, line: 910, column: 6)
!5171 = !DILocation(line: 36, column: 9, scope: !5163, inlinedAt: !5169)
!5172 = !DILocation(line: 910, column: 6, scope: !4533)
!5173 = !DILocation(line: 911, column: 10, scope: !5174)
!5174 = distinct !DILexicalBlock(scope: !5170, file: !4480, line: 910, column: 20)
!5175 = !DILocation(line: 912, column: 7, scope: !5176)
!5176 = distinct !DILexicalBlock(scope: !5174, file: !4480, line: 912, column: 7)
!5177 = !DILocation(line: 912, column: 7, scope: !5174)
!5178 = !DILocation(line: 913, column: 4, scope: !5179)
!5179 = distinct !DILexicalBlock(scope: !5176, file: !4480, line: 912, column: 12)
!5180 = !DILocation(line: 914, column: 4, scope: !5179)
!5181 = !DILocalVariable(name: "np", arg: 1, scope: !5182, file: !3494, line: 1087, type: !4436)
!5182 = distinct !DISubprogram(name: "of_property_read_u32", scope: !3494, file: !3494, line: 1087, type: !5183, scopeLine: 1090, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5185)
!5183 = !DISubroutineType(types: !5184)
!5184 = !{!206, !4436, !231, !1369}
!5185 = !{!5181, !5186, !5187}
!5186 = !DILocalVariable(name: "propname", arg: 2, scope: !5182, file: !3494, line: 1088, type: !231)
!5187 = !DILocalVariable(name: "out_value", arg: 3, scope: !5182, file: !3494, line: 1089, type: !1369)
!5188 = !DILocation(line: 0, scope: !5182, inlinedAt: !5189)
!5189 = distinct !DILocation(line: 918, column: 8, scope: !4533)
!5190 = !DILocalVariable(name: "np", arg: 1, scope: !5191, file: !3494, line: 483, type: !4436)
!5191 = distinct !DISubprogram(name: "of_property_read_u32_array", scope: !3494, file: !3494, line: 483, type: !5192, scopeLine: 486, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5194)
!5192 = !DISubroutineType(types: !5193)
!5193 = !{!206, !4436, !231, !1369, !340}
!5194 = !{!5190, !5195, !5196, !5197, !5198}
!5195 = !DILocalVariable(name: "propname", arg: 2, scope: !5191, file: !3494, line: 484, type: !231)
!5196 = !DILocalVariable(name: "out_values", arg: 3, scope: !5191, file: !3494, line: 485, type: !1369)
!5197 = !DILocalVariable(name: "sz", arg: 4, scope: !5191, file: !3494, line: 485, type: !340)
!5198 = !DILocalVariable(name: "ret", scope: !5191, file: !3494, line: 487, type: !206)
!5199 = !DILocation(line: 0, scope: !5191, inlinedAt: !5200)
!5200 = distinct !DILocation(line: 1091, column: 9, scope: !5182, inlinedAt: !5189)
!5201 = !DILocation(line: 487, column: 12, scope: !5191, inlinedAt: !5200)
!5202 = !DILocation(line: 0, scope: !5203, inlinedAt: !5200)
!5203 = distinct !DILexicalBlock(scope: !5191, file: !3494, line: 489, column: 6)
!5204 = !DILocation(line: 919, column: 13, scope: !5205)
!5205 = distinct !DILexicalBlock(scope: !4533, file: !4480, line: 919, column: 6)
!5206 = !DILocation(line: 919, column: 18, scope: !5205)
!5207 = !DILocation(line: 919, column: 10, scope: !5205)
!5208 = !DILocation(line: 920, column: 8, scope: !5205)
!5209 = !DILocation(line: 920, column: 3, scope: !5205)
!5210 = !DILocalVariable(name: "np", arg: 1, scope: !5211, file: !3494, line: 1065, type: !4436)
!5211 = distinct !DISubprogram(name: "of_property_read_bool", scope: !3494, file: !3494, line: 1065, type: !5212, scopeLine: 1067, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5214)
!5212 = !DISubroutineType(types: !5213)
!5213 = !{!357, !4436, !231}
!5214 = !{!5210, !5215, !5216}
!5215 = !DILocalVariable(name: "propname", arg: 2, scope: !5211, file: !3494, line: 1066, type: !231)
!5216 = !DILocalVariable(name: "prop", scope: !5211, file: !3494, line: 1068, type: !3578)
!5217 = !DILocation(line: 0, scope: !5211, inlinedAt: !5218)
!5218 = distinct !DILocation(line: 921, column: 15, scope: !4533)
!5219 = !DILocation(line: 1068, column: 26, scope: !5211, inlinedAt: !5218)
!5220 = !DILocation(line: 1070, column: 9, scope: !5211, inlinedAt: !5218)
!5221 = !DILocalVariable(name: "adap", arg: 1, scope: !5222, file: !123, line: 740, type: !3084)
!5222 = distinct !DISubprogram(name: "i2c_check_functionality", scope: !123, file: !123, line: 740, type: !5223, scopeLine: 741, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5225)
!5223 = !DISubroutineType(types: !5224)
!5224 = !{!206, !3084, !261}
!5225 = !{!5221, !5226}
!5226 = !DILocalVariable(name: "func", arg: 2, scope: !5222, file: !123, line: 740, type: !261)
!5227 = !DILocation(line: 0, scope: !5222, inlinedAt: !5228)
!5228 = distinct !DILocation(line: 923, column: 7, scope: !5229)
!5229 = distinct !DILexicalBlock(scope: !4533, file: !4480, line: 923, column: 6)
!5230 = !DILocalVariable(name: "adap", arg: 1, scope: !5231, file: !123, line: 734, type: !3084)
!5231 = distinct !DISubprogram(name: "i2c_get_functionality", scope: !123, file: !123, line: 734, type: !3122, scopeLine: 735, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5232)
!5232 = !{!5230}
!5233 = !DILocation(line: 0, scope: !5231, inlinedAt: !5234)
!5234 = distinct !DILocation(line: 742, column: 17, scope: !5222, inlinedAt: !5228)
!5235 = !DILocation(line: 736, column: 15, scope: !5231, inlinedAt: !5234)
!5236 = !DILocation(line: 736, column: 21, scope: !5231, inlinedAt: !5234)
!5237 = !DILocation(line: 736, column: 9, scope: !5231, inlinedAt: !5234)
!5238 = !DILocation(line: 742, column: 15, scope: !5222, inlinedAt: !5228)
!5239 = !DILocation(line: 742, column: 46, scope: !5222, inlinedAt: !5228)
!5240 = !DILocation(line: 923, column: 6, scope: !4533)
!5241 = !DILocalVariable(name: "size", arg: 1, scope: !5242, file: !1829, line: 659, type: !340)
!5242 = distinct !DISubprogram(name: "kzalloc", scope: !1829, file: !1829, line: 659, type: !5243, scopeLine: 660, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5245)
!5243 = !DISubroutineType(types: !5244)
!5244 = !{!363, !340, !434}
!5245 = !{!5241, !5246}
!5246 = !DILocalVariable(name: "flags", arg: 2, scope: !5242, file: !1829, line: 659, type: !434)
!5247 = !DILocation(line: 0, scope: !5242, inlinedAt: !5248)
!5248 = distinct !DILocation(line: 926, column: 9, scope: !4533)
!5249 = !DILocalVariable(name: "size", arg: 1, scope: !5250, file: !1829, line: 476, type: !340)
!5250 = distinct !DISubprogram(name: "kmalloc", scope: !1829, file: !1829, line: 476, type: !5243, scopeLine: 477, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5251)
!5251 = !{!5249, !5252, !5253}
!5252 = !DILocalVariable(name: "flags", arg: 2, scope: !5250, file: !1829, line: 476, type: !434)
!5253 = !DILocalVariable(name: "index", scope: !5254, file: !1829, line: 483, type: !206)
!5254 = distinct !DILexicalBlock(scope: !5255, file: !1829, line: 482, column: 27)
!5255 = distinct !DILexicalBlock(scope: !5256, file: !1829, line: 482, column: 7)
!5256 = distinct !DILexicalBlock(scope: !5257, file: !1829, line: 478, column: 34)
!5257 = distinct !DILexicalBlock(scope: !5250, file: !1829, line: 478, column: 6)
!5258 = !DILocation(line: 0, scope: !5250, inlinedAt: !5259)
!5259 = distinct !DILocation(line: 661, column: 9, scope: !5242, inlinedAt: !5248)
!5260 = !DILocation(line: 0, scope: !5254, inlinedAt: !5259)
!5261 = !DILocation(line: 488, column: 34, scope: !5254, inlinedAt: !5259)
!5262 = !DILocalVariable(name: "s", arg: 1, scope: !5263, file: !1829, line: 383, type: !2020)
!5263 = distinct !DISubprogram(name: "kmem_cache_alloc_trace", scope: !1829, file: !1829, line: 383, type: !5264, scopeLine: 385, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5266)
!5264 = !DISubroutineType(types: !5265)
!5265 = !{!363, !2020, !434, !340}
!5266 = !{!5262, !5267, !5268, !5269}
!5267 = !DILocalVariable(name: "flags", arg: 2, scope: !5263, file: !1829, line: 384, type: !434)
!5268 = !DILocalVariable(name: "size", arg: 3, scope: !5263, file: !1829, line: 384, type: !340)
!5269 = !DILocalVariable(name: "ret", scope: !5263, file: !1829, line: 386, type: !363)
!5270 = !DILocation(line: 0, scope: !5263, inlinedAt: !5271)
!5271 = distinct !DILocation(line: 488, column: 11, scope: !5254, inlinedAt: !5259)
!5272 = !DILocation(line: 386, column: 14, scope: !5263, inlinedAt: !5271)
!5273 = !DILocation(line: 927, column: 7, scope: !5274)
!5274 = distinct !DILexicalBlock(scope: !4533, file: !4480, line: 927, column: 6)
!5275 = !DILocation(line: 927, column: 6, scope: !4533)
!5276 = !DILocation(line: 930, column: 8, scope: !4533)
!5277 = !DILocation(line: 930, column: 15, scope: !4533)
!5278 = !DILocation(line: 931, column: 20, scope: !4533)
!5279 = !DILocation(line: 931, column: 15, scope: !4533)
!5280 = !DILocation(line: 931, column: 8, scope: !4533)
!5281 = !DILocation(line: 931, column: 13, scope: !4533)
!5282 = !DILocation(line: 932, column: 17, scope: !4533)
!5283 = !DILocalVariable(name: "dev", arg: 1, scope: !5284, file: !66, line: 977, type: !4133)
!5284 = distinct !DISubprogram(name: "dev_name", scope: !66, file: !66, line: 977, type: !5285, scopeLine: 978, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5287)
!5285 = !DISubroutineType(types: !5286)
!5286 = !{!231, !4133}
!5287 = !{!5283}
!5288 = !DILocation(line: 0, scope: !5284, inlinedAt: !5289)
!5289 = distinct !DILocation(line: 933, column: 10, scope: !4533)
!5290 = !DILocation(line: 980, column: 11, scope: !5291, inlinedAt: !5289)
!5291 = distinct !DILexicalBlock(scope: !5284, file: !66, line: 980, column: 6)
!5292 = !DILocation(line: 980, column: 6, scope: !5291, inlinedAt: !5289)
!5293 = !DILocation(line: 980, column: 6, scope: !5284, inlinedAt: !5289)
!5294 = !DILocalVariable(name: "kobj", arg: 1, scope: !5295, file: !228, line: 89, type: !5298)
!5295 = distinct !DISubprogram(name: "kobject_name", scope: !228, file: !228, line: 89, type: !5296, scopeLine: 90, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5300)
!5296 = !DISubroutineType(types: !5297)
!5297 = !{!231, !5298}
!5298 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5299, size: 32)
!5299 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !227)
!5300 = !{!5294}
!5301 = !DILocation(line: 0, scope: !5295, inlinedAt: !5302)
!5302 = distinct !DILocation(line: 983, column: 9, scope: !5284, inlinedAt: !5289)
!5303 = !DILocation(line: 91, column: 15, scope: !5295, inlinedAt: !5302)
!5304 = !DILocation(line: 983, column: 2, scope: !5284, inlinedAt: !5289)
!5305 = !DILocation(line: 932, column: 2, scope: !4533)
!5306 = !DILocalVariable(name: "dev", arg: 1, scope: !5307, file: !123, line: 273, type: !4003)
!5307 = distinct !DISubprogram(name: "i2c_set_clientdata", scope: !123, file: !123, line: 273, type: !5308, scopeLine: 274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5310)
!5308 = !DISubroutineType(types: !5309)
!5309 = !{null, !4003, !363}
!5310 = !{!5306, !5311}
!5311 = !DILocalVariable(name: "data", arg: 2, scope: !5307, file: !123, line: 273, type: !363)
!5312 = !DILocation(line: 0, scope: !5307, inlinedAt: !5313)
!5313 = distinct !DILocation(line: 934, column: 2, scope: !4533)
!5314 = !DILocalVariable(name: "dev", arg: 1, scope: !5315, file: !66, line: 1029, type: !3153)
!5315 = distinct !DISubprogram(name: "dev_set_drvdata", scope: !66, file: !66, line: 1029, type: !5316, scopeLine: 1030, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5318)
!5316 = !DISubroutineType(types: !5317)
!5317 = !{null, !3153, !363}
!5318 = !{!5314, !5319}
!5319 = !DILocalVariable(name: "data", arg: 2, scope: !5315, file: !66, line: 1029, type: !363)
!5320 = !DILocation(line: 0, scope: !5315, inlinedAt: !5321)
!5321 = distinct !DILocation(line: 275, column: 2, scope: !5307, inlinedAt: !5313)
!5322 = !DILocation(line: 1031, column: 7, scope: !5315, inlinedAt: !5321)
!5323 = !DILocation(line: 1031, column: 19, scope: !5315, inlinedAt: !5321)
!5324 = !DILocation(line: 935, column: 2, scope: !5325)
!5325 = distinct !DILexicalBlock(scope: !4533, file: !4480, line: 935, column: 2)
!5326 = !DILocation(line: 938, column: 8, scope: !4533)
!5327 = !DILocation(line: 939, column: 6, scope: !5328)
!5328 = distinct !DILexicalBlock(scope: !4533, file: !4480, line: 939, column: 6)
!5329 = !DILocation(line: 939, column: 6, scope: !4533)
!5330 = !DILocation(line: 943, column: 40, scope: !4533)
!5331 = !DILocation(line: 943, column: 8, scope: !4533)
!5332 = !DILocation(line: 944, column: 6, scope: !5333)
!5333 = distinct !DILexicalBlock(scope: !4533, file: !4480, line: 944, column: 6)
!5334 = !DILocation(line: 944, column: 6, scope: !4533)
!5335 = !DILocation(line: 947, column: 14, scope: !4533)
!5336 = !DILocation(line: 948, column: 7, scope: !5337)
!5337 = distinct !DILexicalBlock(scope: !4533, file: !4480, line: 948, column: 6)
!5338 = !DILocation(line: 948, column: 6, scope: !4533)
!5339 = !DILocation(line: 953, column: 8, scope: !4533)
!5340 = !DILocation(line: 953, column: 14, scope: !4533)
!5341 = !DILocation(line: 954, column: 13, scope: !4533)
!5342 = !DILocation(line: 954, column: 18, scope: !4533)
!5343 = !DILocation(line: 955, column: 16, scope: !4533)
!5344 = !DILocation(line: 955, column: 24, scope: !4533)
!5345 = !DILocation(line: 956, column: 13, scope: !4533)
!5346 = !DILocation(line: 956, column: 18, scope: !4533)
!5347 = !DILocation(line: 958, column: 20, scope: !4533)
!5348 = !DILocalVariable(name: "nr", arg: 1, scope: !5349, file: !5350, line: 16, type: !206)
!5349 = distinct !DISubprogram(name: "__set_bit", scope: !5350, file: !5350, line: 16, type: !5351, scopeLine: 17, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5355)
!5350 = !DIFile(filename: "./include/asm-generic/bitops/non-atomic.h", directory: "/home/swb/ldr-linux")
!5351 = !DISubroutineType(types: !5352)
!5352 = !{null, !206, !5353}
!5353 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5354, size: 32)
!5354 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !402)
!5355 = !{!5348, !5356, !5357, !5358}
!5356 = !DILocalVariable(name: "addr", arg: 2, scope: !5349, file: !5350, line: 16, type: !5353)
!5357 = !DILocalVariable(name: "mask", scope: !5349, file: !5350, line: 18, type: !402)
!5358 = !DILocalVariable(name: "p", scope: !5349, file: !5350, line: 19, type: !3725)
!5359 = !DILocation(line: 0, scope: !5349, inlinedAt: !5360)
!5360 = distinct !DILocation(line: 958, column: 2, scope: !4533)
!5361 = !DILocation(line: 21, column: 6, scope: !5349, inlinedAt: !5360)
!5362 = !DILocation(line: 960, column: 36, scope: !4533)
!5363 = !DILocation(line: 960, column: 30, scope: !4533)
!5364 = !DILocation(line: 960, column: 29, scope: !4533)
!5365 = !DILocation(line: 959, column: 2, scope: !4533)
!5366 = !DILocation(line: 962, column: 8, scope: !4533)
!5367 = !DILocation(line: 963, column: 6, scope: !5368)
!5368 = distinct !DILexicalBlock(scope: !4533, file: !4480, line: 963, column: 6)
!5369 = !DILocation(line: 963, column: 6, scope: !4533)
!5370 = !DILocalVariable(name: "d", arg: 1, scope: !5371, file: !109, line: 270, type: !3738)
!5371 = distinct !DISubprogram(name: "irqd_get_trigger_type", scope: !109, file: !109, line: 270, type: !5372, scopeLine: 271, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5374)
!5372 = !DISubroutineType(types: !5373)
!5373 = !{!261, !3738}
!5374 = !{!5370}
!5375 = !DILocation(line: 0, scope: !5371, inlinedAt: !5376)
!5376 = distinct !DILocation(line: 966, column: 13, scope: !4533)
!5377 = !DILocation(line: 272, column: 9, scope: !5371, inlinedAt: !5376)
!5378 = !DILocation(line: 272, column: 28, scope: !5371, inlinedAt: !5376)
!5379 = !DILocation(line: 968, column: 6, scope: !4533)
!5380 = !DILocation(line: 970, column: 37, scope: !4533)
!5381 = !DILocation(line: 972, column: 18, scope: !4533)
!5382 = !DILocation(line: 972, column: 26, scope: !4533)
!5383 = !DILocation(line: 970, column: 8, scope: !4533)
!5384 = !DILocation(line: 973, column: 10, scope: !5385)
!5385 = distinct !DILexicalBlock(scope: !4533, file: !4480, line: 973, column: 6)
!5386 = !DILocation(line: 973, column: 6, scope: !4533)
!5387 = !DILocation(line: 975, column: 12, scope: !5388)
!5388 = distinct !DILexicalBlock(scope: !5385, file: !4480, line: 973, column: 15)
!5389 = !DILocation(line: 974, column: 3, scope: !5388)
!5390 = !DILocation(line: 976, column: 3, scope: !5388)
!5391 = !DILocation(line: 979, column: 20, scope: !4533)
!5392 = !DILocation(line: 979, column: 8, scope: !4533)
!5393 = !DILocation(line: 979, column: 18, scope: !4533)
!5394 = !DILocation(line: 980, column: 2, scope: !5395)
!5395 = distinct !DILexicalBlock(scope: !4533, file: !4480, line: 980, column: 2)
!5396 = !DILocalVariable(name: "list", arg: 1, scope: !5397, file: !5398, line: 26, type: !216)
!5397 = distinct !DISubprogram(name: "INIT_LIST_HEAD", scope: !5398, file: !5398, line: 26, type: !5399, scopeLine: 27, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5401)
!5398 = !DIFile(filename: "./include/linux/list.h", directory: "/home/swb/ldr-linux")
!5399 = !DISubroutineType(types: !5400)
!5400 = !{null, !216}
!5401 = !{!5396, !5402}
!5402 = !DILocalVariable(name: "__u", scope: !5403, file: !5398, line: 28, type: !5404)
!5403 = distinct !DILexicalBlock(scope: !5397, file: !5398, line: 28, column: 2)
!5404 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !5397, file: !5398, line: 28, size: 32, elements: !5405)
!5405 = !{!5406, !5407}
!5406 = !DIDerivedType(tag: DW_TAG_member, name: "__val", scope: !5404, file: !5398, line: 28, baseType: !216, size: 32)
!5407 = !DIDerivedType(tag: DW_TAG_member, name: "__c", scope: !5404, file: !5398, line: 28, baseType: !5408, size: 8)
!5408 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 8, elements: !1131)
!5409 = !DILocation(line: 0, scope: !5397, inlinedAt: !5410)
!5410 = distinct !DILocation(line: 980, column: 2, scope: !5395)
!5411 = !DILocation(line: 28, column: 2, scope: !5403, inlinedAt: !5410)
!5412 = !DILocation(line: 0, scope: !5403, inlinedAt: !5410)
!5413 = !DILocalVariable(name: "res", arg: 2, scope: !5414, file: !5415, line: 206, type: !363)
!5414 = distinct !DISubprogram(name: "__write_once_size", scope: !5415, file: !5415, line: 206, type: !5416, scopeLine: 207, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5420)
!5415 = !DIFile(filename: "./include/linux/compiler.h", directory: "/home/swb/ldr-linux")
!5416 = !DISubroutineType(types: !5417)
!5417 = !{null, !5418, !363, !206}
!5418 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5419, size: 32)
!5419 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: null)
!5420 = !{!5421, !5413, !5422}
!5421 = !DILocalVariable(name: "p", arg: 1, scope: !5414, file: !5415, line: 206, type: !5418)
!5422 = !DILocalVariable(name: "size", arg: 3, scope: !5414, file: !5415, line: 206, type: !206)
!5423 = !DILocation(line: 0, scope: !5414, inlinedAt: !5424)
!5424 = distinct !DILocation(line: 28, column: 2, scope: !5403, inlinedAt: !5410)
!5425 = !DILocation(line: 211, column: 11, scope: !5426, inlinedAt: !5424)
!5426 = distinct !DILexicalBlock(scope: !5414, file: !5415, line: 208, column: 16)
!5427 = !DILocation(line: 211, column: 31, scope: !5426, inlinedAt: !5424)
!5428 = !DILocation(line: 29, column: 8, scope: !5397, inlinedAt: !5410)
!5429 = !DILocation(line: 29, column: 13, scope: !5397, inlinedAt: !5410)
!5430 = !DILocation(line: 981, column: 22, scope: !5431)
!5431 = distinct !DILexicalBlock(scope: !4533, file: !4480, line: 981, column: 6)
!5432 = !DILocation(line: 981, column: 6, scope: !4533)
!5433 = !DILocation(line: 982, column: 3, scope: !5434)
!5434 = distinct !DILexicalBlock(scope: !5431, file: !4480, line: 981, column: 31)
!5435 = !DILocation(line: 990, column: 1, scope: !4533)
!5436 = !DILocation(line: 991, column: 19, scope: !4533)
!5437 = !DILocation(line: 991, column: 2, scope: !4533)
!5438 = !DILocation(line: 987, column: 2, scope: !4533)
!5439 = !DILocation(line: 988, column: 2, scope: !4533)
!5440 = !DILocation(line: 992, column: 1, scope: !4533)
!5441 = !DILocation(line: 993, column: 2, scope: !4533)
!5442 = !DILocation(line: 994, column: 1, scope: !4533)
!5443 = !DILocation(line: 995, column: 2, scope: !4533)
!5444 = !DILocation(line: 996, column: 2, scope: !4533)
!5445 = !DILocation(line: 997, column: 1, scope: !4533)
!5446 = distinct !DISubprogram(name: "isl29023_remove", scope: !4480, file: !4480, line: 999, type: !4024, scopeLine: 1000, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5447)
!5447 = !{!5448, !5449}
!5448 = !DILocalVariable(name: "client", arg: 1, scope: !5446, file: !4480, line: 999, type: !4003)
!5449 = !DILocalVariable(name: "data", scope: !5446, file: !4480, line: 1001, type: !4478)
!5450 = !DILocation(line: 0, scope: !5446)
!5451 = !DILocalVariable(name: "dev", arg: 1, scope: !5452, file: !123, line: 268, type: !4450)
!5452 = distinct !DISubprogram(name: "i2c_get_clientdata", scope: !123, file: !123, line: 268, type: !5453, scopeLine: 269, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5455)
!5453 = !DISubroutineType(types: !5454)
!5454 = !{!363, !4450}
!5455 = !{!5451}
!5456 = !DILocation(line: 0, scope: !5452, inlinedAt: !5457)
!5457 = distinct !DILocation(line: 1001, column: 31, scope: !5446)
!5458 = !DILocalVariable(name: "dev", arg: 1, scope: !5459, file: !66, line: 1024, type: !4133)
!5459 = distinct !DISubprogram(name: "dev_get_drvdata", scope: !66, file: !66, line: 1024, type: !5460, scopeLine: 1025, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5462)
!5460 = !DISubroutineType(types: !5461)
!5461 = !{!363, !4133}
!5462 = !{!5458}
!5463 = !DILocation(line: 0, scope: !5459, inlinedAt: !5464)
!5464 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !5457)
!5465 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !5464)
!5466 = !DILocation(line: 1003, column: 26, scope: !5446)
!5467 = !DILocation(line: 1003, column: 2, scope: !5446)
!5468 = !DILocation(line: 1004, column: 26, scope: !5446)
!5469 = !DILocation(line: 1004, column: 2, scope: !5446)
!5470 = !DILocation(line: 1005, column: 19, scope: !5446)
!5471 = !DILocation(line: 1005, column: 2, scope: !5446)
!5472 = !DILocation(line: 1006, column: 32, scope: !5446)
!5473 = !DILocation(line: 1006, column: 2, scope: !5446)
!5474 = !DILocation(line: 1007, column: 26, scope: !5446)
!5475 = !DILocation(line: 1007, column: 2, scope: !5446)
!5476 = !DILocation(line: 1008, column: 34, scope: !5446)
!5477 = !DILocation(line: 1008, column: 2, scope: !5446)
!5478 = !DILocation(line: 1009, column: 2, scope: !5446)
!5479 = !DILocation(line: 0, scope: !5452, inlinedAt: !5480)
!5480 = distinct !DILocation(line: 1010, column: 8, scope: !5446)
!5481 = !DILocation(line: 0, scope: !5459, inlinedAt: !5482)
!5482 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !5480)
!5483 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !5482)
!5484 = !DILocation(line: 1010, column: 2, scope: !5446)
!5485 = !DILocation(line: 1012, column: 2, scope: !5446)
!5486 = distinct !DISubprogram(name: "isl29023_suspend", scope: !4480, file: !4480, line: 1016, type: !3220, scopeLine: 1017, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5487)
!5487 = !{!5488, !5489, !5490, !5492, !5494}
!5488 = !DILocalVariable(name: "dev", arg: 1, scope: !5486, file: !4480, line: 1016, type: !3153)
!5489 = !DILocalVariable(name: "client", scope: !5486, file: !4480, line: 1018, type: !4003)
!5490 = !DILocalVariable(name: "__mptr", scope: !5491, file: !4480, line: 1018, type: !363)
!5491 = distinct !DILexicalBlock(scope: !5486, file: !4480, line: 1018, column: 30)
!5492 = !DILocalVariable(name: "__cond", scope: !5493, file: !4480, line: 1018, type: !357)
!5493 = distinct !DILexicalBlock(scope: !5491, file: !4480, line: 1018, column: 30)
!5494 = !DILocalVariable(name: "data", scope: !5486, file: !4480, line: 1019, type: !4478)
!5495 = !DILocation(line: 0, scope: !5486)
!5496 = !DILocation(line: 0, scope: !5491)
!5497 = !DILocation(line: 1018, column: 30, scope: !5491)
!5498 = !DILocation(line: 0, scope: !5452, inlinedAt: !5499)
!5499 = distinct !DILocation(line: 1019, column: 31, scope: !5486)
!5500 = !DILocation(line: 0, scope: !5459, inlinedAt: !5501)
!5501 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !5499)
!5502 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !5501)
!5503 = !DILocation(line: 1021, column: 30, scope: !5486)
!5504 = !DILocation(line: 1021, column: 8, scope: !5486)
!5505 = !DILocation(line: 1021, column: 28, scope: !5486)
!5506 = !DILocation(line: 1022, column: 9, scope: !5486)
!5507 = !DILocation(line: 1022, column: 2, scope: !5486)
!5508 = distinct !DISubprogram(name: "isl29023_resume", scope: !4480, file: !4480, line: 1025, type: !3220, scopeLine: 1026, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5509)
!5509 = !{!5510, !5511, !5512, !5513, !5515, !5517}
!5510 = !DILocalVariable(name: "dev", arg: 1, scope: !5508, file: !4480, line: 1025, type: !3153)
!5511 = !DILocalVariable(name: "i", scope: !5508, file: !4480, line: 1027, type: !206)
!5512 = !DILocalVariable(name: "client", scope: !5508, file: !4480, line: 1028, type: !4003)
!5513 = !DILocalVariable(name: "__mptr", scope: !5514, file: !4480, line: 1028, type: !363)
!5514 = distinct !DILexicalBlock(scope: !5508, file: !4480, line: 1028, column: 30)
!5515 = !DILocalVariable(name: "__cond", scope: !5516, file: !4480, line: 1028, type: !357)
!5516 = distinct !DILexicalBlock(scope: !5514, file: !4480, line: 1028, column: 30)
!5517 = !DILocalVariable(name: "data", scope: !5508, file: !4480, line: 1029, type: !4478)
!5518 = !DILocation(line: 0, scope: !5508)
!5519 = !DILocation(line: 0, scope: !5514)
!5520 = !DILocation(line: 1028, column: 30, scope: !5514)
!5521 = !DILocation(line: 0, scope: !5452, inlinedAt: !5522)
!5522 = distinct !DILocation(line: 1029, column: 31, scope: !5508)
!5523 = !DILocation(line: 0, scope: !5459, inlinedAt: !5524)
!5524 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !5522)
!5525 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !5524)
!5526 = !DILocation(line: 0, scope: !5527)
!5527 = distinct !DILexicalBlock(scope: !5528, file: !4480, line: 1033, column: 7)
!5528 = distinct !DILexicalBlock(scope: !5529, file: !4480, line: 1032, column: 2)
!5529 = distinct !DILexicalBlock(scope: !5508, file: !4480, line: 1032, column: 2)
!5530 = !DILocation(line: 1032, column: 2, scope: !5529)
!5531 = !DILocation(line: 1032, column: 16, scope: !5528)
!5532 = distinct !{!5532, !5530, !5533}
!5533 = !DILocation(line: 1034, column: 12, scope: !5529)
!5534 = !DILocation(line: 1033, column: 41, scope: !5527)
!5535 = !DILocation(line: 1033, column: 44, scope: !5527)
!5536 = !DILocation(line: 1033, column: 7, scope: !5527)
!5537 = !DILocation(line: 1032, column: 48, scope: !5528)
!5538 = !DILocation(line: 1033, column: 7, scope: !5528)
!5539 = !DILocation(line: 1036, column: 41, scope: !5508)
!5540 = !DILocation(line: 1036, column: 35, scope: !5508)
!5541 = !DILocation(line: 1036, column: 9, scope: !5508)
!5542 = !DILocation(line: 1036, column: 2, scope: !5508)
!5543 = !DILocation(line: 1037, column: 1, scope: !5508)
!5544 = distinct !DISubprogram(name: "isl29023_set_mode", scope: !4480, file: !4480, line: 292, type: !5545, scopeLine: 293, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5547)
!5545 = !DISubroutineType(types: !5546)
!5546 = !{!206, !4003, !206}
!5547 = !{!5548, !5549}
!5548 = !DILocalVariable(name: "client", arg: 1, scope: !5544, file: !4480, line: 292, type: !4003)
!5549 = !DILocalVariable(name: "mode", arg: 2, scope: !5544, file: !4480, line: 292, type: !206)
!5550 = !DILocation(line: 0, scope: !5544)
!5551 = !DILocation(line: 295, column: 44, scope: !5544)
!5552 = !DILocation(line: 294, column: 9, scope: !5544)
!5553 = !DILocation(line: 294, column: 2, scope: !5544)
!5554 = distinct !DISubprogram(name: "__isl29023_write_reg", scope: !4480, file: !4480, line: 89, type: !5555, scopeLine: 91, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5557)
!5555 = !DISubroutineType(types: !5556)
!5556 = !{!206, !4003, !261, !1119, !1119, !1119}
!5557 = !{!5558, !5559, !5560, !5561, !5562, !5563, !5564, !5565}
!5558 = !DILocalVariable(name: "client", arg: 1, scope: !5554, file: !4480, line: 89, type: !4003)
!5559 = !DILocalVariable(name: "reg", arg: 2, scope: !5554, file: !4480, line: 90, type: !261)
!5560 = !DILocalVariable(name: "mask", arg: 3, scope: !5554, file: !4480, line: 90, type: !1119)
!5561 = !DILocalVariable(name: "shift", arg: 4, scope: !5554, file: !4480, line: 90, type: !1119)
!5562 = !DILocalVariable(name: "val", arg: 5, scope: !5554, file: !4480, line: 90, type: !1119)
!5563 = !DILocalVariable(name: "data", scope: !5554, file: !4480, line: 92, type: !4478)
!5564 = !DILocalVariable(name: "ret", scope: !5554, file: !4480, line: 93, type: !206)
!5565 = !DILocalVariable(name: "tmp", scope: !5554, file: !4480, line: 94, type: !1119)
!5566 = !DILocation(line: 0, scope: !5554)
!5567 = !DILocation(line: 0, scope: !5452, inlinedAt: !5568)
!5568 = distinct !DILocation(line: 92, column: 31, scope: !5554)
!5569 = !DILocation(line: 0, scope: !5459, inlinedAt: !5570)
!5570 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !5568)
!5571 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !5570)
!5572 = !DILocation(line: 99, column: 20, scope: !5554)
!5573 = !DILocation(line: 99, column: 2, scope: !5554)
!5574 = !DILocation(line: 101, column: 14, scope: !5554)
!5575 = !DILocation(line: 101, column: 8, scope: !5554)
!5576 = !DILocation(line: 102, column: 9, scope: !5554)
!5577 = !DILocation(line: 102, column: 6, scope: !5554)
!5578 = !DILocation(line: 103, column: 9, scope: !5554)
!5579 = !DILocation(line: 103, column: 16, scope: !5554)
!5580 = !DILocation(line: 103, column: 13, scope: !5554)
!5581 = !DILocation(line: 103, column: 6, scope: !5554)
!5582 = !DILocation(line: 105, column: 42, scope: !5554)
!5583 = !DILocation(line: 105, column: 8, scope: !5554)
!5584 = !DILocation(line: 106, column: 7, scope: !5585)
!5585 = distinct !DILexicalBlock(scope: !5554, file: !4480, line: 106, column: 6)
!5586 = !DILocation(line: 106, column: 6, scope: !5554)
!5587 = !DILocation(line: 107, column: 24, scope: !5585)
!5588 = !DILocation(line: 107, column: 3, scope: !5585)
!5589 = !DILocation(line: 109, column: 2, scope: !5554)
!5590 = !DILocation(line: 111, column: 1, scope: !5554)
!5591 = distinct !DISubprogram(name: "isl29023_get_mode", scope: !4480, file: !4480, line: 286, type: !4024, scopeLine: 287, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5592)
!5592 = !{!5593}
!5593 = !DILocalVariable(name: "client", arg: 1, scope: !5591, file: !4480, line: 286, type: !4003)
!5594 = !DILocation(line: 0, scope: !5591)
!5595 = !DILocation(line: 288, column: 9, scope: !5591)
!5596 = !DILocation(line: 288, column: 2, scope: !5591)
!5597 = distinct !DISubprogram(name: "isl29023_set_power_state", scope: !4480, file: !4480, line: 301, type: !5545, scopeLine: 302, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5598)
!5598 = !{!5599, !5600}
!5599 = !DILocalVariable(name: "client", arg: 1, scope: !5597, file: !4480, line: 301, type: !4003)
!5600 = !DILocalVariable(name: "state", arg: 2, scope: !5597, file: !4480, line: 301, type: !206)
!5601 = !DILocation(line: 0, scope: !5597)
!5602 = !DILocation(line: 305, column: 5, scope: !5597)
!5603 = !DILocation(line: 303, column: 9, scope: !5597)
!5604 = !DILocation(line: 303, column: 2, scope: !5597)
!5605 = distinct !DISubprogram(name: "__isl29023_read_reg", scope: !4480, file: !4480, line: 82, type: !5606, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5608)
!5606 = !DISubroutineType(types: !5607)
!5607 = !{!206, !4003, !261, !1119, !1119}
!5608 = !{!5609, !5610, !5611, !5612, !5613}
!5609 = !DILocalVariable(name: "client", arg: 1, scope: !5605, file: !4480, line: 82, type: !4003)
!5610 = !DILocalVariable(name: "reg", arg: 2, scope: !5605, file: !4480, line: 83, type: !261)
!5611 = !DILocalVariable(name: "mask", arg: 3, scope: !5605, file: !4480, line: 83, type: !1119)
!5612 = !DILocalVariable(name: "shift", arg: 4, scope: !5605, file: !4480, line: 83, type: !1119)
!5613 = !DILocalVariable(name: "data", scope: !5605, file: !4480, line: 85, type: !4478)
!5614 = !DILocation(line: 0, scope: !5605)
!5615 = !DILocation(line: 0, scope: !5452, inlinedAt: !5616)
!5616 = distinct !DILocation(line: 85, column: 31, scope: !5605)
!5617 = !DILocation(line: 0, scope: !5459, inlinedAt: !5618)
!5618 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !5616)
!5619 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !5618)
!5620 = !DILocation(line: 86, column: 16, scope: !5605)
!5621 = !DILocation(line: 86, column: 10, scope: !5605)
!5622 = !DILocation(line: 86, column: 31, scope: !5605)
!5623 = !DILocation(line: 86, column: 42, scope: !5605)
!5624 = !DILocation(line: 86, column: 39, scope: !5605)
!5625 = !DILocation(line: 86, column: 2, scope: !5605)
!5626 = distinct !DISubprogram(name: "isl29023_show_int_flag", scope: !4480, file: !4480, line: 435, type: !4566, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5627)
!5627 = !{!5628, !5629, !5630, !5631, !5632, !5634}
!5628 = !DILocalVariable(name: "dev", arg: 1, scope: !5626, file: !4480, line: 435, type: !3153)
!5629 = !DILocalVariable(name: "attr", arg: 2, scope: !5626, file: !4480, line: 436, type: !4568)
!5630 = !DILocalVariable(name: "buf", arg: 3, scope: !5626, file: !4480, line: 437, type: !296)
!5631 = !DILocalVariable(name: "client", scope: !5626, file: !4480, line: 439, type: !4003)
!5632 = !DILocalVariable(name: "__mptr", scope: !5633, file: !4480, line: 439, type: !363)
!5633 = distinct !DILexicalBlock(scope: !5626, file: !4480, line: 439, column: 30)
!5634 = !DILocalVariable(name: "__cond", scope: !5635, file: !4480, line: 439, type: !357)
!5635 = distinct !DILexicalBlock(scope: !5633, file: !4480, line: 439, column: 30)
!5636 = !DILocation(line: 0, scope: !5626)
!5637 = !DILocation(line: 0, scope: !5633)
!5638 = !DILocation(line: 439, column: 30, scope: !5633)
!5639 = !DILocation(line: 440, column: 30, scope: !5626)
!5640 = !DILocation(line: 440, column: 9, scope: !5626)
!5641 = !DILocation(line: 440, column: 2, scope: !5626)
!5642 = distinct !DISubprogram(name: "isl29023_store_int_flag", scope: !4480, file: !4480, line: 443, type: !4571, scopeLine: 446, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5643)
!5643 = !{!5644, !5645, !5646, !5647, !5648, !5649, !5651, !5653, !5654}
!5644 = !DILocalVariable(name: "dev", arg: 1, scope: !5642, file: !4480, line: 443, type: !3153)
!5645 = !DILocalVariable(name: "attr", arg: 2, scope: !5642, file: !4480, line: 444, type: !4568)
!5646 = !DILocalVariable(name: "buf", arg: 3, scope: !5642, file: !4480, line: 445, type: !231)
!5647 = !DILocalVariable(name: "count", arg: 4, scope: !5642, file: !4480, line: 445, type: !340)
!5648 = !DILocalVariable(name: "client", scope: !5642, file: !4480, line: 447, type: !4003)
!5649 = !DILocalVariable(name: "__mptr", scope: !5650, file: !4480, line: 447, type: !363)
!5650 = distinct !DILexicalBlock(scope: !5642, file: !4480, line: 447, column: 30)
!5651 = !DILocalVariable(name: "__cond", scope: !5652, file: !4480, line: 447, type: !357)
!5652 = distinct !DILexicalBlock(scope: !5650, file: !4480, line: 447, column: 30)
!5653 = !DILocalVariable(name: "val", scope: !5642, file: !4480, line: 448, type: !402)
!5654 = !DILocalVariable(name: "ret", scope: !5642, file: !4480, line: 449, type: !206)
!5655 = !DILocation(line: 0, scope: !5642)
!5656 = !DILocation(line: 0, scope: !5650)
!5657 = !DILocation(line: 448, column: 2, scope: !5642)
!5658 = !DILocalVariable(name: "s", arg: 1, scope: !5659, file: !4461, line: 332, type: !231)
!5659 = distinct !DISubprogram(name: "kstrtoul", scope: !4461, file: !4461, line: 332, type: !4462, scopeLine: 333, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5660)
!5660 = !{!5658, !5661, !5662}
!5661 = !DILocalVariable(name: "base", arg: 2, scope: !5659, file: !4461, line: 332, type: !7)
!5662 = !DILocalVariable(name: "res", arg: 3, scope: !5659, file: !4461, line: 332, type: !3725)
!5663 = !DILocation(line: 0, scope: !5659, inlinedAt: !5664)
!5664 = distinct !DILocation(line: 451, column: 7, scope: !5665)
!5665 = distinct !DILexicalBlock(scope: !5642, file: !4480, line: 451, column: 6)
!5666 = !DILocation(line: 342, column: 10, scope: !5667, inlinedAt: !5664)
!5667 = distinct !DILexicalBlock(scope: !5659, file: !4461, line: 338, column: 6)
!5668 = !DILocation(line: 451, column: 31, scope: !5665)
!5669 = !DILocation(line: 451, column: 40, scope: !5665)
!5670 = !DILocation(line: 451, column: 44, scope: !5665)
!5671 = !DILocation(line: 451, column: 36, scope: !5665)
!5672 = !DILocation(line: 447, column: 30, scope: !5650)
!5673 = !DILocation(line: 454, column: 8, scope: !5642)
!5674 = !DILocation(line: 455, column: 10, scope: !5675)
!5675 = distinct !DILexicalBlock(scope: !5642, file: !4480, line: 455, column: 6)
!5676 = !DILocation(line: 459, column: 1, scope: !5642)
!5677 = distinct !DISubprogram(name: "isl29023_set_int_flag", scope: !4480, file: !4480, line: 139, type: !5545, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5678)
!5678 = !{!5679, !5680}
!5679 = !DILocalVariable(name: "client", arg: 1, scope: !5677, file: !4480, line: 139, type: !4003)
!5680 = !DILocalVariable(name: "flag", arg: 2, scope: !5677, file: !4480, line: 139, type: !206)
!5681 = !DILocation(line: 0, scope: !5677)
!5682 = !DILocation(line: 142, column: 52, scope: !5677)
!5683 = !DILocation(line: 141, column: 9, scope: !5677)
!5684 = !DILocation(line: 141, column: 2, scope: !5677)
!5685 = distinct !DISubprogram(name: "isl29023_get_int_flag", scope: !4480, file: !4480, line: 133, type: !4024, scopeLine: 134, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5686)
!5686 = !{!5687}
!5687 = !DILocalVariable(name: "client", arg: 1, scope: !5685, file: !4480, line: 133, type: !4003)
!5688 = !DILocation(line: 0, scope: !5685)
!5689 = !DILocation(line: 135, column: 9, scope: !5685)
!5690 = !DILocation(line: 135, column: 2, scope: !5685)
!5691 = distinct !DISubprogram(name: "isl29023_show_int_ht", scope: !4480, file: !4480, line: 498, type: !4566, scopeLine: 500, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5692)
!5692 = !{!5693, !5694, !5695, !5696, !5697, !5699}
!5693 = !DILocalVariable(name: "dev", arg: 1, scope: !5691, file: !4480, line: 498, type: !3153)
!5694 = !DILocalVariable(name: "attr", arg: 2, scope: !5691, file: !4480, line: 499, type: !4568)
!5695 = !DILocalVariable(name: "buf", arg: 3, scope: !5691, file: !4480, line: 499, type: !296)
!5696 = !DILocalVariable(name: "client", scope: !5691, file: !4480, line: 501, type: !4003)
!5697 = !DILocalVariable(name: "__mptr", scope: !5698, file: !4480, line: 501, type: !363)
!5698 = distinct !DILexicalBlock(scope: !5691, file: !4480, line: 501, column: 30)
!5699 = !DILocalVariable(name: "__cond", scope: !5700, file: !4480, line: 501, type: !357)
!5700 = distinct !DILexicalBlock(scope: !5698, file: !4480, line: 501, column: 30)
!5701 = !DILocation(line: 0, scope: !5691)
!5702 = !DILocation(line: 0, scope: !5698)
!5703 = !DILocation(line: 501, column: 30, scope: !5698)
!5704 = !DILocation(line: 502, column: 30, scope: !5691)
!5705 = !DILocation(line: 502, column: 9, scope: !5691)
!5706 = !DILocation(line: 502, column: 2, scope: !5691)
!5707 = distinct !DISubprogram(name: "isl29023_store_int_ht", scope: !4480, file: !4480, line: 505, type: !4571, scopeLine: 508, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5708)
!5708 = !{!5709, !5710, !5711, !5712, !5713, !5714, !5716, !5718, !5719}
!5709 = !DILocalVariable(name: "dev", arg: 1, scope: !5707, file: !4480, line: 505, type: !3153)
!5710 = !DILocalVariable(name: "attr", arg: 2, scope: !5707, file: !4480, line: 506, type: !4568)
!5711 = !DILocalVariable(name: "buf", arg: 3, scope: !5707, file: !4480, line: 507, type: !231)
!5712 = !DILocalVariable(name: "count", arg: 4, scope: !5707, file: !4480, line: 507, type: !340)
!5713 = !DILocalVariable(name: "client", scope: !5707, file: !4480, line: 509, type: !4003)
!5714 = !DILocalVariable(name: "__mptr", scope: !5715, file: !4480, line: 509, type: !363)
!5715 = distinct !DILexicalBlock(scope: !5707, file: !4480, line: 509, column: 30)
!5716 = !DILocalVariable(name: "__cond", scope: !5717, file: !4480, line: 509, type: !357)
!5717 = distinct !DILexicalBlock(scope: !5715, file: !4480, line: 509, column: 30)
!5718 = !DILocalVariable(name: "val", scope: !5707, file: !4480, line: 510, type: !402)
!5719 = !DILocalVariable(name: "ret", scope: !5707, file: !4480, line: 511, type: !206)
!5720 = !DILocation(line: 0, scope: !5707)
!5721 = !DILocation(line: 0, scope: !5715)
!5722 = !DILocation(line: 510, column: 2, scope: !5707)
!5723 = !DILocation(line: 0, scope: !5659, inlinedAt: !5724)
!5724 = distinct !DILocation(line: 513, column: 7, scope: !5725)
!5725 = distinct !DILexicalBlock(scope: !5707, file: !4480, line: 513, column: 6)
!5726 = !DILocation(line: 342, column: 10, scope: !5667, inlinedAt: !5724)
!5727 = !DILocation(line: 513, column: 31, scope: !5725)
!5728 = !DILocation(line: 513, column: 40, scope: !5725)
!5729 = !DILocation(line: 513, column: 44, scope: !5725)
!5730 = !DILocation(line: 513, column: 36, scope: !5725)
!5731 = !DILocation(line: 509, column: 30, scope: !5715)
!5732 = !DILocation(line: 516, column: 8, scope: !5707)
!5733 = !DILocation(line: 517, column: 10, scope: !5734)
!5734 = distinct !DILexicalBlock(scope: !5707, file: !4480, line: 517, column: 6)
!5735 = !DILocation(line: 521, column: 1, scope: !5707)
!5736 = distinct !DISubprogram(name: "isl29023_set_int_ht", scope: !4480, file: !4480, line: 226, type: !5545, scopeLine: 227, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5737)
!5737 = !{!5738, !5739, !5740, !5741}
!5738 = !DILocalVariable(name: "client", arg: 1, scope: !5736, file: !4480, line: 226, type: !4003)
!5739 = !DILocalVariable(name: "ht", arg: 2, scope: !5736, file: !4480, line: 226, type: !206)
!5740 = !DILocalVariable(name: "ret", scope: !5736, file: !4480, line: 228, type: !206)
!5741 = !DILocalVariable(name: "data", scope: !5736, file: !4480, line: 229, type: !4478)
!5742 = !DILocation(line: 0, scope: !5736)
!5743 = !DILocation(line: 0, scope: !5452, inlinedAt: !5744)
!5744 = distinct !DILocation(line: 229, column: 31, scope: !5736)
!5745 = !DILocation(line: 0, scope: !5459, inlinedAt: !5746)
!5746 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !5744)
!5747 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !5746)
!5748 = !DILocation(line: 231, column: 20, scope: !5736)
!5749 = !DILocation(line: 231, column: 2, scope: !5736)
!5750 = !DILocation(line: 233, column: 6, scope: !5736)
!5751 = !DILocation(line: 232, column: 8, scope: !5736)
!5752 = !DILocation(line: 234, column: 10, scope: !5753)
!5753 = distinct !DILexicalBlock(scope: !5736, file: !4480, line: 234, column: 6)
!5754 = !DILocation(line: 234, column: 6, scope: !5736)
!5755 = !DILocation(line: 240, column: 10, scope: !5736)
!5756 = !DILocation(line: 240, column: 6, scope: !5736)
!5757 = !DILocation(line: 239, column: 8, scope: !5736)
!5758 = !DILocation(line: 241, column: 10, scope: !5759)
!5759 = distinct !DILexicalBlock(scope: !5736, file: !4480, line: 241, column: 6)
!5760 = !DILocation(line: 241, column: 6, scope: !5736)
!5761 = !DILocation(line: 246, column: 2, scope: !5736)
!5762 = !DILocation(line: 246, column: 46, scope: !5736)
!5763 = !DILocation(line: 247, column: 2, scope: !5736)
!5764 = !DILocation(line: 247, column: 46, scope: !5736)
!5765 = !DILocation(line: 250, column: 2, scope: !5736)
!5766 = !DILocation(line: 251, column: 1, scope: !5736)
!5767 = distinct !DISubprogram(name: "isl29023_get_int_ht", scope: !4480, file: !4480, line: 202, type: !4024, scopeLine: 203, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5768)
!5768 = !{!5769, !5770, !5771, !5772, !5773}
!5769 = !DILocalVariable(name: "client", arg: 1, scope: !5767, file: !4480, line: 202, type: !4003)
!5770 = !DILocalVariable(name: "data", scope: !5767, file: !4480, line: 204, type: !4478)
!5771 = !DILocalVariable(name: "lsb", scope: !5767, file: !4480, line: 205, type: !206)
!5772 = !DILocalVariable(name: "msb", scope: !5767, file: !4480, line: 205, type: !206)
!5773 = !DILocalVariable(name: "ht", scope: !5767, file: !4480, line: 205, type: !206)
!5774 = !DILocation(line: 0, scope: !5767)
!5775 = !DILocation(line: 0, scope: !5452, inlinedAt: !5776)
!5776 = distinct !DILocation(line: 204, column: 31, scope: !5767)
!5777 = !DILocation(line: 0, scope: !5459, inlinedAt: !5778)
!5778 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !5776)
!5779 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !5778)
!5780 = !DILocation(line: 207, column: 20, scope: !5767)
!5781 = !DILocation(line: 207, column: 2, scope: !5767)
!5782 = !DILocation(line: 208, column: 8, scope: !5767)
!5783 = !DILocation(line: 210, column: 10, scope: !5784)
!5784 = distinct !DILexicalBlock(scope: !5767, file: !4480, line: 210, column: 6)
!5785 = !DILocation(line: 210, column: 6, scope: !5767)
!5786 = !DILocation(line: 211, column: 3, scope: !5787)
!5787 = distinct !DILexicalBlock(scope: !5784, file: !4480, line: 210, column: 15)
!5788 = !DILocation(line: 212, column: 3, scope: !5787)
!5789 = !DILocation(line: 215, column: 8, scope: !5767)
!5790 = !DILocation(line: 216, column: 2, scope: !5767)
!5791 = !DILocation(line: 218, column: 10, scope: !5792)
!5792 = distinct !DILexicalBlock(scope: !5767, file: !4480, line: 218, column: 6)
!5793 = !DILocation(line: 218, column: 6, scope: !5767)
!5794 = !DILocation(line: 221, column: 13, scope: !5767)
!5795 = !DILocation(line: 221, column: 19, scope: !5767)
!5796 = !DILocation(line: 223, column: 2, scope: !5767)
!5797 = !DILocation(line: 224, column: 1, scope: !5767)
!5798 = distinct !DISubprogram(name: "isl29023_show_int_lt", scope: !4480, file: !4480, line: 467, type: !4566, scopeLine: 469, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5799)
!5799 = !{!5800, !5801, !5802, !5803, !5804, !5806}
!5800 = !DILocalVariable(name: "dev", arg: 1, scope: !5798, file: !4480, line: 467, type: !3153)
!5801 = !DILocalVariable(name: "attr", arg: 2, scope: !5798, file: !4480, line: 468, type: !4568)
!5802 = !DILocalVariable(name: "buf", arg: 3, scope: !5798, file: !4480, line: 468, type: !296)
!5803 = !DILocalVariable(name: "client", scope: !5798, file: !4480, line: 470, type: !4003)
!5804 = !DILocalVariable(name: "__mptr", scope: !5805, file: !4480, line: 470, type: !363)
!5805 = distinct !DILexicalBlock(scope: !5798, file: !4480, line: 470, column: 30)
!5806 = !DILocalVariable(name: "__cond", scope: !5807, file: !4480, line: 470, type: !357)
!5807 = distinct !DILexicalBlock(scope: !5805, file: !4480, line: 470, column: 30)
!5808 = !DILocation(line: 0, scope: !5798)
!5809 = !DILocation(line: 0, scope: !5805)
!5810 = !DILocation(line: 470, column: 30, scope: !5805)
!5811 = !DILocation(line: 471, column: 30, scope: !5798)
!5812 = !DILocation(line: 471, column: 9, scope: !5798)
!5813 = !DILocation(line: 471, column: 2, scope: !5798)
!5814 = distinct !DISubprogram(name: "isl29023_store_int_lt", scope: !4480, file: !4480, line: 474, type: !4571, scopeLine: 477, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5815)
!5815 = !{!5816, !5817, !5818, !5819, !5820, !5821, !5823, !5825, !5826}
!5816 = !DILocalVariable(name: "dev", arg: 1, scope: !5814, file: !4480, line: 474, type: !3153)
!5817 = !DILocalVariable(name: "attr", arg: 2, scope: !5814, file: !4480, line: 475, type: !4568)
!5818 = !DILocalVariable(name: "buf", arg: 3, scope: !5814, file: !4480, line: 476, type: !231)
!5819 = !DILocalVariable(name: "count", arg: 4, scope: !5814, file: !4480, line: 476, type: !340)
!5820 = !DILocalVariable(name: "client", scope: !5814, file: !4480, line: 478, type: !4003)
!5821 = !DILocalVariable(name: "__mptr", scope: !5822, file: !4480, line: 478, type: !363)
!5822 = distinct !DILexicalBlock(scope: !5814, file: !4480, line: 478, column: 30)
!5823 = !DILocalVariable(name: "__cond", scope: !5824, file: !4480, line: 478, type: !357)
!5824 = distinct !DILexicalBlock(scope: !5822, file: !4480, line: 478, column: 30)
!5825 = !DILocalVariable(name: "val", scope: !5814, file: !4480, line: 479, type: !402)
!5826 = !DILocalVariable(name: "ret", scope: !5814, file: !4480, line: 480, type: !206)
!5827 = !DILocation(line: 0, scope: !5814)
!5828 = !DILocation(line: 0, scope: !5822)
!5829 = !DILocation(line: 479, column: 2, scope: !5814)
!5830 = !DILocation(line: 0, scope: !5659, inlinedAt: !5831)
!5831 = distinct !DILocation(line: 482, column: 7, scope: !5832)
!5832 = distinct !DILexicalBlock(scope: !5814, file: !4480, line: 482, column: 6)
!5833 = !DILocation(line: 342, column: 10, scope: !5667, inlinedAt: !5831)
!5834 = !DILocation(line: 482, column: 31, scope: !5832)
!5835 = !DILocation(line: 482, column: 40, scope: !5832)
!5836 = !DILocation(line: 482, column: 44, scope: !5832)
!5837 = !DILocation(line: 482, column: 36, scope: !5832)
!5838 = !DILocation(line: 478, column: 30, scope: !5822)
!5839 = !DILocation(line: 485, column: 8, scope: !5814)
!5840 = !DILocation(line: 486, column: 10, scope: !5841)
!5841 = distinct !DILexicalBlock(scope: !5814, file: !4480, line: 486, column: 6)
!5842 = !DILocation(line: 490, column: 1, scope: !5814)
!5843 = distinct !DISubprogram(name: "isl29023_set_int_lt", scope: !4480, file: !4480, line: 172, type: !5545, scopeLine: 173, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5844)
!5844 = !{!5845, !5846, !5847, !5848}
!5845 = !DILocalVariable(name: "client", arg: 1, scope: !5843, file: !4480, line: 172, type: !4003)
!5846 = !DILocalVariable(name: "lt", arg: 2, scope: !5843, file: !4480, line: 172, type: !206)
!5847 = !DILocalVariable(name: "ret", scope: !5843, file: !4480, line: 174, type: !206)
!5848 = !DILocalVariable(name: "data", scope: !5843, file: !4480, line: 175, type: !4478)
!5849 = !DILocation(line: 0, scope: !5843)
!5850 = !DILocation(line: 0, scope: !5452, inlinedAt: !5851)
!5851 = distinct !DILocation(line: 175, column: 31, scope: !5843)
!5852 = !DILocation(line: 0, scope: !5459, inlinedAt: !5853)
!5853 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !5851)
!5854 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !5853)
!5855 = !DILocation(line: 177, column: 20, scope: !5843)
!5856 = !DILocation(line: 177, column: 2, scope: !5843)
!5857 = !DILocation(line: 179, column: 6, scope: !5843)
!5858 = !DILocation(line: 178, column: 8, scope: !5843)
!5859 = !DILocation(line: 180, column: 10, scope: !5860)
!5860 = distinct !DILexicalBlock(scope: !5843, file: !4480, line: 180, column: 6)
!5861 = !DILocation(line: 180, column: 6, scope: !5843)
!5862 = !DILocation(line: 186, column: 10, scope: !5843)
!5863 = !DILocation(line: 186, column: 6, scope: !5843)
!5864 = !DILocation(line: 185, column: 8, scope: !5843)
!5865 = !DILocation(line: 187, column: 10, scope: !5866)
!5866 = distinct !DILexicalBlock(scope: !5843, file: !4480, line: 187, column: 6)
!5867 = !DILocation(line: 187, column: 6, scope: !5843)
!5868 = !DILocation(line: 192, column: 2, scope: !5843)
!5869 = !DILocation(line: 192, column: 46, scope: !5843)
!5870 = !DILocation(line: 193, column: 2, scope: !5843)
!5871 = !DILocation(line: 193, column: 46, scope: !5843)
!5872 = !DILocation(line: 196, column: 2, scope: !5843)
!5873 = !DILocation(line: 197, column: 1, scope: !5843)
!5874 = distinct !DISubprogram(name: "isl29023_get_int_lt", scope: !4480, file: !4480, line: 148, type: !4024, scopeLine: 149, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5875)
!5875 = !{!5876, !5877, !5878, !5879, !5880}
!5876 = !DILocalVariable(name: "client", arg: 1, scope: !5874, file: !4480, line: 148, type: !4003)
!5877 = !DILocalVariable(name: "data", scope: !5874, file: !4480, line: 150, type: !4478)
!5878 = !DILocalVariable(name: "lsb", scope: !5874, file: !4480, line: 151, type: !206)
!5879 = !DILocalVariable(name: "msb", scope: !5874, file: !4480, line: 151, type: !206)
!5880 = !DILocalVariable(name: "lt", scope: !5874, file: !4480, line: 151, type: !206)
!5881 = !DILocation(line: 0, scope: !5874)
!5882 = !DILocation(line: 0, scope: !5452, inlinedAt: !5883)
!5883 = distinct !DILocation(line: 150, column: 31, scope: !5874)
!5884 = !DILocation(line: 0, scope: !5459, inlinedAt: !5885)
!5885 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !5883)
!5886 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !5885)
!5887 = !DILocation(line: 153, column: 20, scope: !5874)
!5888 = !DILocation(line: 153, column: 2, scope: !5874)
!5889 = !DILocation(line: 154, column: 8, scope: !5874)
!5890 = !DILocation(line: 156, column: 10, scope: !5891)
!5891 = distinct !DILexicalBlock(scope: !5874, file: !4480, line: 156, column: 6)
!5892 = !DILocation(line: 156, column: 6, scope: !5874)
!5893 = !DILocation(line: 157, column: 3, scope: !5894)
!5894 = distinct !DILexicalBlock(scope: !5891, file: !4480, line: 156, column: 15)
!5895 = !DILocation(line: 158, column: 3, scope: !5894)
!5896 = !DILocation(line: 161, column: 8, scope: !5874)
!5897 = !DILocation(line: 162, column: 2, scope: !5874)
!5898 = !DILocation(line: 164, column: 10, scope: !5899)
!5899 = distinct !DILexicalBlock(scope: !5874, file: !4480, line: 164, column: 6)
!5900 = !DILocation(line: 164, column: 6, scope: !5874)
!5901 = !DILocation(line: 167, column: 13, scope: !5874)
!5902 = !DILocation(line: 167, column: 19, scope: !5874)
!5903 = !DILocation(line: 169, column: 2, scope: !5874)
!5904 = !DILocation(line: 170, column: 1, scope: !5874)
!5905 = distinct !DISubprogram(name: "isl29023_show_int_ht_lux", scope: !4480, file: !4480, line: 743, type: !4566, scopeLine: 745, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5906)
!5906 = !{!5907, !5908, !5909, !5910, !5911, !5913}
!5907 = !DILocalVariable(name: "dev", arg: 1, scope: !5905, file: !4480, line: 743, type: !3153)
!5908 = !DILocalVariable(name: "attr", arg: 2, scope: !5905, file: !4480, line: 744, type: !4568)
!5909 = !DILocalVariable(name: "buf", arg: 3, scope: !5905, file: !4480, line: 744, type: !296)
!5910 = !DILocalVariable(name: "client", scope: !5905, file: !4480, line: 746, type: !4003)
!5911 = !DILocalVariable(name: "__mptr", scope: !5912, file: !4480, line: 746, type: !363)
!5912 = distinct !DILexicalBlock(scope: !5905, file: !4480, line: 746, column: 30)
!5913 = !DILocalVariable(name: "__cond", scope: !5914, file: !4480, line: 746, type: !357)
!5914 = distinct !DILexicalBlock(scope: !5912, file: !4480, line: 746, column: 30)
!5915 = !DILocation(line: 0, scope: !5905)
!5916 = !DILocation(line: 0, scope: !5912)
!5917 = !DILocation(line: 746, column: 30, scope: !5912)
!5918 = !DILocation(line: 749, column: 6, scope: !5919)
!5919 = distinct !DILexicalBlock(scope: !5905, file: !4480, line: 749, column: 6)
!5920 = !DILocation(line: 749, column: 58, scope: !5919)
!5921 = !DILocation(line: 753, column: 30, scope: !5905)
!5922 = !DILocation(line: 753, column: 9, scope: !5905)
!5923 = !DILocation(line: 753, column: 2, scope: !5905)
!5924 = !DILocation(line: 754, column: 1, scope: !5905)
!5925 = distinct !DISubprogram(name: "isl29023_store_int_ht_lux", scope: !4480, file: !4480, line: 756, type: !4571, scopeLine: 758, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5926)
!5926 = !{!5927, !5928, !5929, !5930, !5931, !5932, !5934, !5936, !5937, !5938, !5939, !5940, !5941, !5942, !5943}
!5927 = !DILocalVariable(name: "dev", arg: 1, scope: !5925, file: !4480, line: 756, type: !3153)
!5928 = !DILocalVariable(name: "attr", arg: 2, scope: !5925, file: !4480, line: 757, type: !4568)
!5929 = !DILocalVariable(name: "buf", arg: 3, scope: !5925, file: !4480, line: 757, type: !231)
!5930 = !DILocalVariable(name: "count", arg: 4, scope: !5925, file: !4480, line: 757, type: !340)
!5931 = !DILocalVariable(name: "client", scope: !5925, file: !4480, line: 759, type: !4003)
!5932 = !DILocalVariable(name: "__mptr", scope: !5933, file: !4480, line: 759, type: !363)
!5933 = distinct !DILexicalBlock(scope: !5925, file: !4480, line: 759, column: 30)
!5934 = !DILocalVariable(name: "__cond", scope: !5935, file: !4480, line: 759, type: !357)
!5935 = distinct !DILexicalBlock(scope: !5933, file: !4480, line: 759, column: 30)
!5936 = !DILocalVariable(name: "data", scope: !5925, file: !4480, line: 760, type: !4478)
!5937 = !DILocalVariable(name: "val", scope: !5925, file: !4480, line: 761, type: !402)
!5938 = !DILocalVariable(name: "lux_data", scope: !5925, file: !4480, line: 761, type: !402)
!5939 = !DILocalVariable(name: "range", scope: !5925, file: !4480, line: 762, type: !206)
!5940 = !DILocalVariable(name: "bitdepth", scope: !5925, file: !4480, line: 762, type: !206)
!5941 = !DILocalVariable(name: "ret", scope: !5925, file: !4480, line: 762, type: !206)
!5942 = !DILocalVariable(name: "lsb", scope: !5925, file: !4480, line: 763, type: !1119)
!5943 = !DILocalVariable(name: "msb", scope: !5925, file: !4480, line: 763, type: !1119)
!5944 = !DILocation(line: 0, scope: !5925)
!5945 = !DILocation(line: 0, scope: !5933)
!5946 = !DILocation(line: 759, column: 30, scope: !5933)
!5947 = !DILocation(line: 0, scope: !5452, inlinedAt: !5948)
!5948 = distinct !DILocation(line: 760, column: 31, scope: !5925)
!5949 = !DILocation(line: 0, scope: !5459, inlinedAt: !5950)
!5950 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !5948)
!5951 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !5950)
!5952 = !DILocation(line: 761, column: 2, scope: !5925)
!5953 = !DILocation(line: 0, scope: !5659, inlinedAt: !5954)
!5954 = distinct !DILocation(line: 765, column: 7, scope: !5955)
!5955 = distinct !DILexicalBlock(scope: !5925, file: !4480, line: 765, column: 6)
!5956 = !DILocation(line: 342, column: 10, scope: !5667, inlinedAt: !5954)
!5957 = !DILocation(line: 765, column: 31, scope: !5955)
!5958 = !DILocation(line: 765, column: 6, scope: !5925)
!5959 = !DILocation(line: 769, column: 6, scope: !5960)
!5960 = distinct !DILexicalBlock(scope: !5925, file: !4480, line: 769, column: 6)
!5961 = !DILocation(line: 769, column: 58, scope: !5960)
!5962 = !DILocation(line: 773, column: 6, scope: !5963)
!5963 = distinct !DILexicalBlock(scope: !5925, file: !4480, line: 773, column: 6)
!5964 = !DILocation(line: 773, column: 24, scope: !5963)
!5965 = !DILocation(line: 773, column: 13, scope: !5963)
!5966 = !DILocation(line: 773, column: 51, scope: !5963)
!5967 = !DILocation(line: 773, column: 62, scope: !5963)
!5968 = !DILocation(line: 773, column: 56, scope: !5963)
!5969 = !DILocation(line: 773, column: 55, scope: !5963)
!5970 = !DILocation(line: 773, column: 10, scope: !5963)
!5971 = !DILocation(line: 773, column: 6, scope: !5925)
!5972 = !DILocation(line: 777, column: 18, scope: !5925)
!5973 = !DILocation(line: 777, column: 51, scope: !5925)
!5974 = !DILocation(line: 778, column: 34, scope: !5925)
!5975 = !DILocation(line: 778, column: 48, scope: !5925)
!5976 = !DILocation(line: 782, column: 17, scope: !5925)
!5977 = !DILocation(line: 782, column: 8, scope: !5925)
!5978 = !DILocation(line: 783, column: 8, scope: !5925)
!5979 = !DILocation(line: 785, column: 20, scope: !5925)
!5980 = !DILocation(line: 785, column: 2, scope: !5925)
!5981 = !DILocation(line: 786, column: 8, scope: !5925)
!5982 = !DILocation(line: 788, column: 10, scope: !5983)
!5983 = distinct !DILexicalBlock(scope: !5925, file: !4480, line: 788, column: 6)
!5984 = !DILocation(line: 788, column: 6, scope: !5925)
!5985 = !DILocation(line: 789, column: 3, scope: !5986)
!5986 = distinct !DILexicalBlock(scope: !5983, file: !4480, line: 788, column: 15)
!5987 = !DILocation(line: 790, column: 3, scope: !5986)
!5988 = !DILocation(line: 793, column: 8, scope: !5925)
!5989 = !DILocation(line: 795, column: 10, scope: !5990)
!5990 = distinct !DILexicalBlock(scope: !5925, file: !4480, line: 795, column: 6)
!5991 = !DILocation(line: 795, column: 6, scope: !5925)
!5992 = !DILocation(line: 796, column: 3, scope: !5993)
!5993 = distinct !DILexicalBlock(scope: !5990, file: !4480, line: 795, column: 15)
!5994 = !DILocation(line: 797, column: 3, scope: !5993)
!5995 = !DILocation(line: 800, column: 2, scope: !5925)
!5996 = !DILocation(line: 800, column: 46, scope: !5925)
!5997 = !DILocation(line: 801, column: 2, scope: !5925)
!5998 = !DILocation(line: 801, column: 46, scope: !5925)
!5999 = !DILocation(line: 802, column: 2, scope: !5925)
!6000 = !DILocation(line: 804, column: 2, scope: !5925)
!6001 = !DILocation(line: 805, column: 1, scope: !5925)
!6002 = distinct !DISubprogram(name: "isl29023_get_range", scope: !4480, file: !4480, line: 256, type: !4024, scopeLine: 257, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6003)
!6003 = !{!6004}
!6004 = !DILocalVariable(name: "client", arg: 1, scope: !6002, file: !4480, line: 256, type: !4003)
!6005 = !DILocation(line: 0, scope: !6002)
!6006 = !DILocation(line: 258, column: 9, scope: !6002)
!6007 = !DILocation(line: 258, column: 2, scope: !6002)
!6008 = distinct !DISubprogram(name: "isl29023_get_resolution", scope: !4480, file: !4480, line: 271, type: !4024, scopeLine: 272, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6009)
!6009 = !{!6010}
!6010 = !DILocalVariable(name: "client", arg: 1, scope: !6008, file: !4480, line: 271, type: !4003)
!6011 = !DILocation(line: 0, scope: !6008)
!6012 = !DILocation(line: 273, column: 9, scope: !6008)
!6013 = !DILocation(line: 273, column: 2, scope: !6008)
!6014 = distinct !DISubprogram(name: "isl29023_get_int_ht_value", scope: !4480, file: !4480, line: 370, type: !4024, scopeLine: 371, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6015)
!6015 = !{!6016, !6017, !6018, !6019, !6020, !6021}
!6016 = !DILocalVariable(name: "client", arg: 1, scope: !6014, file: !4480, line: 370, type: !4003)
!6017 = !DILocalVariable(name: "data", scope: !6014, file: !4480, line: 372, type: !4478)
!6018 = !DILocalVariable(name: "lsb", scope: !6014, file: !4480, line: 373, type: !206)
!6019 = !DILocalVariable(name: "msb", scope: !6014, file: !4480, line: 373, type: !206)
!6020 = !DILocalVariable(name: "range", scope: !6014, file: !4480, line: 373, type: !206)
!6021 = !DILocalVariable(name: "bitdepth", scope: !6014, file: !4480, line: 373, type: !206)
!6022 = !DILocation(line: 0, scope: !6014)
!6023 = !DILocation(line: 0, scope: !5452, inlinedAt: !6024)
!6024 = distinct !DILocation(line: 372, column: 31, scope: !6014)
!6025 = !DILocation(line: 0, scope: !5459, inlinedAt: !6026)
!6026 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !6024)
!6027 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !6026)
!6028 = !DILocation(line: 375, column: 20, scope: !6014)
!6029 = !DILocation(line: 375, column: 2, scope: !6014)
!6030 = !DILocation(line: 376, column: 8, scope: !6014)
!6031 = !DILocation(line: 378, column: 10, scope: !6032)
!6032 = distinct !DILexicalBlock(scope: !6014, file: !4480, line: 378, column: 6)
!6033 = !DILocation(line: 378, column: 6, scope: !6014)
!6034 = !DILocation(line: 379, column: 3, scope: !6035)
!6035 = distinct !DILexicalBlock(scope: !6032, file: !4480, line: 378, column: 15)
!6036 = !DILocation(line: 380, column: 3, scope: !6035)
!6037 = !DILocation(line: 383, column: 8, scope: !6014)
!6038 = !DILocation(line: 384, column: 2, scope: !6014)
!6039 = !DILocation(line: 386, column: 10, scope: !6040)
!6040 = distinct !DILexicalBlock(scope: !6014, file: !4480, line: 386, column: 6)
!6041 = !DILocation(line: 386, column: 6, scope: !6014)
!6042 = !DILocation(line: 389, column: 10, scope: !6014)
!6043 = !DILocation(line: 390, column: 18, scope: !6014)
!6044 = !DILocation(line: 390, column: 51, scope: !6014)
!6045 = !DILocation(line: 391, column: 16, scope: !6014)
!6046 = !DILocation(line: 391, column: 22, scope: !6014)
!6047 = !DILocation(line: 391, column: 33, scope: !6014)
!6048 = !DILocation(line: 391, column: 51, scope: !6014)
!6049 = !DILocation(line: 391, column: 66, scope: !6014)
!6050 = !DILocation(line: 391, column: 60, scope: !6014)
!6051 = !DILocation(line: 391, column: 58, scope: !6014)
!6052 = !DILocation(line: 391, column: 29, scope: !6014)
!6053 = !DILocation(line: 392, column: 3, scope: !6014)
!6054 = !DILocation(line: 391, column: 2, scope: !6014)
!6055 = !DILocation(line: 393, column: 1, scope: !6014)
!6056 = distinct !DISubprogram(name: "isl29023_show_int_lt_lux", scope: !4480, file: !4480, line: 673, type: !4566, scopeLine: 675, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6057)
!6057 = !{!6058, !6059, !6060, !6061, !6062, !6064}
!6058 = !DILocalVariable(name: "dev", arg: 1, scope: !6056, file: !4480, line: 673, type: !3153)
!6059 = !DILocalVariable(name: "attr", arg: 2, scope: !6056, file: !4480, line: 674, type: !4568)
!6060 = !DILocalVariable(name: "buf", arg: 3, scope: !6056, file: !4480, line: 674, type: !296)
!6061 = !DILocalVariable(name: "client", scope: !6056, file: !4480, line: 676, type: !4003)
!6062 = !DILocalVariable(name: "__mptr", scope: !6063, file: !4480, line: 676, type: !363)
!6063 = distinct !DILexicalBlock(scope: !6056, file: !4480, line: 676, column: 30)
!6064 = !DILocalVariable(name: "__cond", scope: !6065, file: !4480, line: 676, type: !357)
!6065 = distinct !DILexicalBlock(scope: !6063, file: !4480, line: 676, column: 30)
!6066 = !DILocation(line: 0, scope: !6056)
!6067 = !DILocation(line: 0, scope: !6063)
!6068 = !DILocation(line: 676, column: 30, scope: !6063)
!6069 = !DILocation(line: 679, column: 6, scope: !6070)
!6070 = distinct !DILexicalBlock(scope: !6056, file: !4480, line: 679, column: 6)
!6071 = !DILocation(line: 679, column: 58, scope: !6070)
!6072 = !DILocation(line: 683, column: 30, scope: !6056)
!6073 = !DILocation(line: 683, column: 9, scope: !6056)
!6074 = !DILocation(line: 683, column: 2, scope: !6056)
!6075 = !DILocation(line: 684, column: 1, scope: !6056)
!6076 = distinct !DISubprogram(name: "isl29023_store_int_lt_lux", scope: !4480, file: !4480, line: 686, type: !4571, scopeLine: 688, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6077)
!6077 = !{!6078, !6079, !6080, !6081, !6082, !6083, !6085, !6087, !6088, !6089, !6090, !6091, !6092, !6093, !6094}
!6078 = !DILocalVariable(name: "dev", arg: 1, scope: !6076, file: !4480, line: 686, type: !3153)
!6079 = !DILocalVariable(name: "attr", arg: 2, scope: !6076, file: !4480, line: 687, type: !4568)
!6080 = !DILocalVariable(name: "buf", arg: 3, scope: !6076, file: !4480, line: 687, type: !231)
!6081 = !DILocalVariable(name: "count", arg: 4, scope: !6076, file: !4480, line: 687, type: !340)
!6082 = !DILocalVariable(name: "client", scope: !6076, file: !4480, line: 689, type: !4003)
!6083 = !DILocalVariable(name: "__mptr", scope: !6084, file: !4480, line: 689, type: !363)
!6084 = distinct !DILexicalBlock(scope: !6076, file: !4480, line: 689, column: 30)
!6085 = !DILocalVariable(name: "__cond", scope: !6086, file: !4480, line: 689, type: !357)
!6086 = distinct !DILexicalBlock(scope: !6084, file: !4480, line: 689, column: 30)
!6087 = !DILocalVariable(name: "data", scope: !6076, file: !4480, line: 690, type: !4478)
!6088 = !DILocalVariable(name: "val", scope: !6076, file: !4480, line: 691, type: !402)
!6089 = !DILocalVariable(name: "lux_data", scope: !6076, file: !4480, line: 691, type: !402)
!6090 = !DILocalVariable(name: "range", scope: !6076, file: !4480, line: 692, type: !206)
!6091 = !DILocalVariable(name: "bitdepth", scope: !6076, file: !4480, line: 692, type: !206)
!6092 = !DILocalVariable(name: "ret", scope: !6076, file: !4480, line: 692, type: !206)
!6093 = !DILocalVariable(name: "lsb", scope: !6076, file: !4480, line: 693, type: !1119)
!6094 = !DILocalVariable(name: "msb", scope: !6076, file: !4480, line: 693, type: !1119)
!6095 = !DILocation(line: 0, scope: !6076)
!6096 = !DILocation(line: 0, scope: !6084)
!6097 = !DILocation(line: 689, column: 30, scope: !6084)
!6098 = !DILocation(line: 0, scope: !5452, inlinedAt: !6099)
!6099 = distinct !DILocation(line: 690, column: 31, scope: !6076)
!6100 = !DILocation(line: 0, scope: !5459, inlinedAt: !6101)
!6101 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !6099)
!6102 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !6101)
!6103 = !DILocation(line: 691, column: 2, scope: !6076)
!6104 = !DILocation(line: 0, scope: !5659, inlinedAt: !6105)
!6105 = distinct !DILocation(line: 695, column: 7, scope: !6106)
!6106 = distinct !DILexicalBlock(scope: !6076, file: !4480, line: 695, column: 6)
!6107 = !DILocation(line: 342, column: 10, scope: !5667, inlinedAt: !6105)
!6108 = !DILocation(line: 695, column: 31, scope: !6106)
!6109 = !DILocation(line: 695, column: 6, scope: !6076)
!6110 = !DILocation(line: 699, column: 6, scope: !6111)
!6111 = distinct !DILexicalBlock(scope: !6076, file: !4480, line: 699, column: 6)
!6112 = !DILocation(line: 699, column: 58, scope: !6111)
!6113 = !DILocation(line: 703, column: 6, scope: !6114)
!6114 = distinct !DILexicalBlock(scope: !6076, file: !4480, line: 703, column: 6)
!6115 = !DILocation(line: 703, column: 24, scope: !6114)
!6116 = !DILocation(line: 703, column: 13, scope: !6114)
!6117 = !DILocation(line: 703, column: 51, scope: !6114)
!6118 = !DILocation(line: 703, column: 62, scope: !6114)
!6119 = !DILocation(line: 703, column: 56, scope: !6114)
!6120 = !DILocation(line: 703, column: 55, scope: !6114)
!6121 = !DILocation(line: 703, column: 10, scope: !6114)
!6122 = !DILocation(line: 703, column: 6, scope: !6076)
!6123 = !DILocation(line: 707, column: 18, scope: !6076)
!6124 = !DILocation(line: 707, column: 51, scope: !6076)
!6125 = !DILocation(line: 708, column: 34, scope: !6076)
!6126 = !DILocation(line: 708, column: 48, scope: !6076)
!6127 = !DILocation(line: 712, column: 17, scope: !6076)
!6128 = !DILocation(line: 712, column: 8, scope: !6076)
!6129 = !DILocation(line: 713, column: 8, scope: !6076)
!6130 = !DILocation(line: 715, column: 20, scope: !6076)
!6131 = !DILocation(line: 715, column: 2, scope: !6076)
!6132 = !DILocation(line: 716, column: 8, scope: !6076)
!6133 = !DILocation(line: 718, column: 10, scope: !6134)
!6134 = distinct !DILexicalBlock(scope: !6076, file: !4480, line: 718, column: 6)
!6135 = !DILocation(line: 718, column: 6, scope: !6076)
!6136 = !DILocation(line: 719, column: 3, scope: !6137)
!6137 = distinct !DILexicalBlock(scope: !6134, file: !4480, line: 718, column: 15)
!6138 = !DILocation(line: 720, column: 3, scope: !6137)
!6139 = !DILocation(line: 723, column: 8, scope: !6076)
!6140 = !DILocation(line: 725, column: 10, scope: !6141)
!6141 = distinct !DILexicalBlock(scope: !6076, file: !4480, line: 725, column: 6)
!6142 = !DILocation(line: 725, column: 6, scope: !6076)
!6143 = !DILocation(line: 726, column: 3, scope: !6144)
!6144 = distinct !DILexicalBlock(scope: !6141, file: !4480, line: 725, column: 15)
!6145 = !DILocation(line: 727, column: 3, scope: !6144)
!6146 = !DILocation(line: 730, column: 2, scope: !6076)
!6147 = !DILocation(line: 730, column: 46, scope: !6076)
!6148 = !DILocation(line: 731, column: 2, scope: !6076)
!6149 = !DILocation(line: 731, column: 46, scope: !6076)
!6150 = !DILocation(line: 732, column: 2, scope: !6076)
!6151 = !DILocation(line: 734, column: 2, scope: !6076)
!6152 = !DILocation(line: 735, column: 1, scope: !6076)
!6153 = distinct !DISubprogram(name: "isl29023_get_int_lt_value", scope: !4480, file: !4480, line: 345, type: !4024, scopeLine: 346, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6154)
!6154 = !{!6155, !6156, !6157, !6158, !6159, !6160}
!6155 = !DILocalVariable(name: "client", arg: 1, scope: !6153, file: !4480, line: 345, type: !4003)
!6156 = !DILocalVariable(name: "data", scope: !6153, file: !4480, line: 347, type: !4478)
!6157 = !DILocalVariable(name: "lsb", scope: !6153, file: !4480, line: 348, type: !206)
!6158 = !DILocalVariable(name: "msb", scope: !6153, file: !4480, line: 348, type: !206)
!6159 = !DILocalVariable(name: "range", scope: !6153, file: !4480, line: 348, type: !206)
!6160 = !DILocalVariable(name: "bitdepth", scope: !6153, file: !4480, line: 348, type: !206)
!6161 = !DILocation(line: 0, scope: !6153)
!6162 = !DILocation(line: 0, scope: !5452, inlinedAt: !6163)
!6163 = distinct !DILocation(line: 347, column: 31, scope: !6153)
!6164 = !DILocation(line: 0, scope: !5459, inlinedAt: !6165)
!6165 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !6163)
!6166 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !6165)
!6167 = !DILocation(line: 350, column: 20, scope: !6153)
!6168 = !DILocation(line: 350, column: 2, scope: !6153)
!6169 = !DILocation(line: 351, column: 8, scope: !6153)
!6170 = !DILocation(line: 353, column: 10, scope: !6171)
!6171 = distinct !DILexicalBlock(scope: !6153, file: !4480, line: 353, column: 6)
!6172 = !DILocation(line: 353, column: 6, scope: !6153)
!6173 = !DILocation(line: 354, column: 3, scope: !6174)
!6174 = distinct !DILexicalBlock(scope: !6171, file: !4480, line: 353, column: 15)
!6175 = !DILocation(line: 355, column: 3, scope: !6174)
!6176 = !DILocation(line: 358, column: 8, scope: !6153)
!6177 = !DILocation(line: 359, column: 2, scope: !6153)
!6178 = !DILocation(line: 361, column: 10, scope: !6179)
!6179 = distinct !DILexicalBlock(scope: !6153, file: !4480, line: 361, column: 6)
!6180 = !DILocation(line: 361, column: 6, scope: !6153)
!6181 = !DILocation(line: 364, column: 10, scope: !6153)
!6182 = !DILocation(line: 365, column: 18, scope: !6153)
!6183 = !DILocation(line: 365, column: 51, scope: !6153)
!6184 = !DILocation(line: 366, column: 16, scope: !6153)
!6185 = !DILocation(line: 366, column: 22, scope: !6153)
!6186 = !DILocation(line: 366, column: 33, scope: !6153)
!6187 = !DILocation(line: 366, column: 51, scope: !6153)
!6188 = !DILocation(line: 366, column: 66, scope: !6153)
!6189 = !DILocation(line: 366, column: 60, scope: !6153)
!6190 = !DILocation(line: 366, column: 58, scope: !6153)
!6191 = !DILocation(line: 366, column: 29, scope: !6153)
!6192 = !DILocation(line: 367, column: 3, scope: !6153)
!6193 = !DILocation(line: 366, column: 2, scope: !6153)
!6194 = !DILocation(line: 368, column: 1, scope: !6153)
!6195 = distinct !DISubprogram(name: "isl29023_show_lux", scope: !4480, file: !4480, line: 656, type: !4566, scopeLine: 658, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6196)
!6196 = !{!6197, !6198, !6199, !6200, !6201, !6203}
!6197 = !DILocalVariable(name: "dev", arg: 1, scope: !6195, file: !4480, line: 656, type: !3153)
!6198 = !DILocalVariable(name: "attr", arg: 2, scope: !6195, file: !4480, line: 657, type: !4568)
!6199 = !DILocalVariable(name: "buf", arg: 3, scope: !6195, file: !4480, line: 657, type: !296)
!6200 = !DILocalVariable(name: "client", scope: !6195, file: !4480, line: 659, type: !4003)
!6201 = !DILocalVariable(name: "__mptr", scope: !6202, file: !4480, line: 659, type: !363)
!6202 = distinct !DILexicalBlock(scope: !6195, file: !4480, line: 659, column: 30)
!6203 = !DILocalVariable(name: "__cond", scope: !6204, file: !4480, line: 659, type: !357)
!6204 = distinct !DILexicalBlock(scope: !6202, file: !4480, line: 659, column: 30)
!6205 = !DILocation(line: 0, scope: !6195)
!6206 = !DILocation(line: 0, scope: !6202)
!6207 = !DILocation(line: 659, column: 30, scope: !6202)
!6208 = !DILocation(line: 662, column: 7, scope: !6209)
!6209 = distinct !DILexicalBlock(scope: !6195, file: !4480, line: 662, column: 6)
!6210 = !DILocation(line: 662, column: 6, scope: !6195)
!6211 = !DILocation(line: 665, column: 30, scope: !6195)
!6212 = !DILocation(line: 665, column: 9, scope: !6195)
!6213 = !DILocation(line: 665, column: 2, scope: !6195)
!6214 = !DILocation(line: 666, column: 1, scope: !6195)
!6215 = distinct !DISubprogram(name: "isl29023_get_power_state", scope: !4480, file: !4480, line: 309, type: !4024, scopeLine: 310, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6216)
!6216 = !{!6217, !6218, !6219}
!6217 = !DILocalVariable(name: "client", arg: 1, scope: !6215, file: !4480, line: 309, type: !4003)
!6218 = !DILocalVariable(name: "data", scope: !6215, file: !4480, line: 311, type: !4478)
!6219 = !DILocalVariable(name: "cmdreg", scope: !6215, file: !4480, line: 312, type: !1119)
!6220 = !DILocation(line: 0, scope: !6215)
!6221 = !DILocation(line: 0, scope: !5452, inlinedAt: !6222)
!6222 = distinct !DILocation(line: 311, column: 31, scope: !6215)
!6223 = !DILocation(line: 0, scope: !5459, inlinedAt: !6224)
!6224 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !6222)
!6225 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !6224)
!6226 = !DILocation(line: 312, column: 20, scope: !6215)
!6227 = !DILocation(line: 312, column: 14, scope: !6215)
!6228 = !DILocation(line: 314, column: 13, scope: !6229)
!6229 = distinct !DILexicalBlock(scope: !6215, file: !4480, line: 314, column: 6)
!6230 = !DILocation(line: 0, scope: !6229)
!6231 = !DILocation(line: 318, column: 1, scope: !6215)
!6232 = distinct !DISubprogram(name: "isl29023_get_adc_value", scope: !4480, file: !4480, line: 320, type: !4024, scopeLine: 321, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6233)
!6233 = !{!6234, !6235, !6236, !6237, !6238, !6239}
!6234 = !DILocalVariable(name: "client", arg: 1, scope: !6232, file: !4480, line: 320, type: !4003)
!6235 = !DILocalVariable(name: "data", scope: !6232, file: !4480, line: 322, type: !4478)
!6236 = !DILocalVariable(name: "lsb", scope: !6232, file: !4480, line: 323, type: !206)
!6237 = !DILocalVariable(name: "msb", scope: !6232, file: !4480, line: 323, type: !206)
!6238 = !DILocalVariable(name: "range", scope: !6232, file: !4480, line: 323, type: !206)
!6239 = !DILocalVariable(name: "bitdepth", scope: !6232, file: !4480, line: 323, type: !206)
!6240 = !DILocation(line: 0, scope: !6232)
!6241 = !DILocation(line: 0, scope: !5452, inlinedAt: !6242)
!6242 = distinct !DILocation(line: 322, column: 31, scope: !6232)
!6243 = !DILocation(line: 0, scope: !5459, inlinedAt: !6244)
!6244 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !6242)
!6245 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !6244)
!6246 = !DILocation(line: 325, column: 20, scope: !6232)
!6247 = !DILocation(line: 325, column: 2, scope: !6232)
!6248 = !DILocation(line: 326, column: 8, scope: !6232)
!6249 = !DILocation(line: 328, column: 10, scope: !6250)
!6250 = distinct !DILexicalBlock(scope: !6232, file: !4480, line: 328, column: 6)
!6251 = !DILocation(line: 328, column: 6, scope: !6232)
!6252 = !DILocation(line: 329, column: 3, scope: !6253)
!6253 = distinct !DILexicalBlock(scope: !6250, file: !4480, line: 328, column: 15)
!6254 = !DILocation(line: 330, column: 3, scope: !6253)
!6255 = !DILocation(line: 333, column: 8, scope: !6232)
!6256 = !DILocation(line: 334, column: 2, scope: !6232)
!6257 = !DILocation(line: 336, column: 10, scope: !6258)
!6258 = distinct !DILexicalBlock(scope: !6232, file: !4480, line: 336, column: 6)
!6259 = !DILocation(line: 336, column: 6, scope: !6232)
!6260 = !DILocation(line: 339, column: 10, scope: !6232)
!6261 = !DILocation(line: 340, column: 18, scope: !6232)
!6262 = !DILocation(line: 340, column: 51, scope: !6232)
!6263 = !DILocation(line: 341, column: 16, scope: !6232)
!6264 = !DILocation(line: 341, column: 22, scope: !6232)
!6265 = !DILocation(line: 341, column: 33, scope: !6232)
!6266 = !DILocation(line: 341, column: 51, scope: !6232)
!6267 = !DILocation(line: 341, column: 66, scope: !6232)
!6268 = !DILocation(line: 341, column: 60, scope: !6232)
!6269 = !DILocation(line: 341, column: 58, scope: !6232)
!6270 = !DILocation(line: 341, column: 29, scope: !6232)
!6271 = !DILocation(line: 342, column: 3, scope: !6232)
!6272 = !DILocation(line: 341, column: 2, scope: !6232)
!6273 = !DILocation(line: 343, column: 1, scope: !6232)
!6274 = distinct !DISubprogram(name: "isl29023_show_power_state", scope: !4480, file: !4480, line: 627, type: !4566, scopeLine: 630, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6275)
!6275 = !{!6276, !6277, !6278, !6279, !6280, !6282}
!6276 = !DILocalVariable(name: "dev", arg: 1, scope: !6274, file: !4480, line: 627, type: !3153)
!6277 = !DILocalVariable(name: "attr", arg: 2, scope: !6274, file: !4480, line: 628, type: !4568)
!6278 = !DILocalVariable(name: "buf", arg: 3, scope: !6274, file: !4480, line: 629, type: !296)
!6279 = !DILocalVariable(name: "client", scope: !6274, file: !4480, line: 631, type: !4003)
!6280 = !DILocalVariable(name: "__mptr", scope: !6281, file: !4480, line: 631, type: !363)
!6281 = distinct !DILexicalBlock(scope: !6274, file: !4480, line: 631, column: 30)
!6282 = !DILocalVariable(name: "__cond", scope: !6283, file: !4480, line: 631, type: !357)
!6283 = distinct !DILexicalBlock(scope: !6281, file: !4480, line: 631, column: 30)
!6284 = !DILocation(line: 0, scope: !6274)
!6285 = !DILocation(line: 0, scope: !6281)
!6286 = !DILocation(line: 631, column: 30, scope: !6281)
!6287 = !DILocation(line: 632, column: 30, scope: !6274)
!6288 = !DILocation(line: 632, column: 9, scope: !6274)
!6289 = !DILocation(line: 632, column: 2, scope: !6274)
!6290 = distinct !DISubprogram(name: "isl29023_store_power_state", scope: !4480, file: !4480, line: 635, type: !4571, scopeLine: 638, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6291)
!6291 = !{!6292, !6293, !6294, !6295, !6296, !6297, !6299, !6301, !6302}
!6292 = !DILocalVariable(name: "dev", arg: 1, scope: !6290, file: !4480, line: 635, type: !3153)
!6293 = !DILocalVariable(name: "attr", arg: 2, scope: !6290, file: !4480, line: 636, type: !4568)
!6294 = !DILocalVariable(name: "buf", arg: 3, scope: !6290, file: !4480, line: 637, type: !231)
!6295 = !DILocalVariable(name: "count", arg: 4, scope: !6290, file: !4480, line: 637, type: !340)
!6296 = !DILocalVariable(name: "client", scope: !6290, file: !4480, line: 639, type: !4003)
!6297 = !DILocalVariable(name: "__mptr", scope: !6298, file: !4480, line: 639, type: !363)
!6298 = distinct !DILexicalBlock(scope: !6290, file: !4480, line: 639, column: 30)
!6299 = !DILocalVariable(name: "__cond", scope: !6300, file: !4480, line: 639, type: !357)
!6300 = distinct !DILexicalBlock(scope: !6298, file: !4480, line: 639, column: 30)
!6301 = !DILocalVariable(name: "val", scope: !6290, file: !4480, line: 640, type: !402)
!6302 = !DILocalVariable(name: "ret", scope: !6290, file: !4480, line: 641, type: !206)
!6303 = !DILocation(line: 0, scope: !6290)
!6304 = !DILocation(line: 0, scope: !6298)
!6305 = !DILocation(line: 640, column: 2, scope: !6290)
!6306 = !DILocation(line: 0, scope: !5659, inlinedAt: !6307)
!6307 = distinct !DILocation(line: 643, column: 7, scope: !6308)
!6308 = distinct !DILexicalBlock(scope: !6290, file: !4480, line: 643, column: 6)
!6309 = !DILocation(line: 342, column: 10, scope: !5667, inlinedAt: !6307)
!6310 = !DILocation(line: 643, column: 31, scope: !6308)
!6311 = !DILocation(line: 643, column: 40, scope: !6308)
!6312 = !DILocation(line: 643, column: 44, scope: !6308)
!6313 = !DILocation(line: 643, column: 36, scope: !6308)
!6314 = !DILocation(line: 639, column: 30, scope: !6298)
!6315 = !DILocation(line: 646, column: 8, scope: !6290)
!6316 = !DILocation(line: 647, column: 9, scope: !6290)
!6317 = !DILocation(line: 647, column: 2, scope: !6290)
!6318 = !DILocation(line: 648, column: 1, scope: !6290)
!6319 = distinct !DISubprogram(name: "isl29023_show_mode", scope: !4480, file: !4480, line: 593, type: !4566, scopeLine: 595, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6320)
!6320 = !{!6321, !6322, !6323, !6324, !6325, !6327}
!6321 = !DILocalVariable(name: "dev", arg: 1, scope: !6319, file: !4480, line: 593, type: !3153)
!6322 = !DILocalVariable(name: "attr", arg: 2, scope: !6319, file: !4480, line: 594, type: !4568)
!6323 = !DILocalVariable(name: "buf", arg: 3, scope: !6319, file: !4480, line: 594, type: !296)
!6324 = !DILocalVariable(name: "client", scope: !6319, file: !4480, line: 596, type: !4003)
!6325 = !DILocalVariable(name: "__mptr", scope: !6326, file: !4480, line: 596, type: !363)
!6326 = distinct !DILexicalBlock(scope: !6319, file: !4480, line: 596, column: 30)
!6327 = !DILocalVariable(name: "__cond", scope: !6328, file: !4480, line: 596, type: !357)
!6328 = distinct !DILexicalBlock(scope: !6326, file: !4480, line: 596, column: 30)
!6329 = !DILocation(line: 0, scope: !6319)
!6330 = !DILocation(line: 0, scope: !6326)
!6331 = !DILocation(line: 596, column: 30, scope: !6326)
!6332 = !DILocation(line: 597, column: 30, scope: !6319)
!6333 = !DILocation(line: 597, column: 9, scope: !6319)
!6334 = !DILocation(line: 597, column: 2, scope: !6319)
!6335 = distinct !DISubprogram(name: "isl29023_store_mode", scope: !4480, file: !4480, line: 600, type: !4571, scopeLine: 602, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6336)
!6336 = !{!6337, !6338, !6339, !6340, !6341, !6342, !6344, !6346, !6347}
!6337 = !DILocalVariable(name: "dev", arg: 1, scope: !6335, file: !4480, line: 600, type: !3153)
!6338 = !DILocalVariable(name: "attr", arg: 2, scope: !6335, file: !4480, line: 601, type: !4568)
!6339 = !DILocalVariable(name: "buf", arg: 3, scope: !6335, file: !4480, line: 601, type: !231)
!6340 = !DILocalVariable(name: "count", arg: 4, scope: !6335, file: !4480, line: 601, type: !340)
!6341 = !DILocalVariable(name: "client", scope: !6335, file: !4480, line: 603, type: !4003)
!6342 = !DILocalVariable(name: "__mptr", scope: !6343, file: !4480, line: 603, type: !363)
!6343 = distinct !DILexicalBlock(scope: !6335, file: !4480, line: 603, column: 30)
!6344 = !DILocalVariable(name: "__cond", scope: !6345, file: !4480, line: 603, type: !357)
!6345 = distinct !DILexicalBlock(scope: !6343, file: !4480, line: 603, column: 30)
!6346 = !DILocalVariable(name: "val", scope: !6335, file: !4480, line: 604, type: !402)
!6347 = !DILocalVariable(name: "ret", scope: !6335, file: !4480, line: 605, type: !206)
!6348 = !DILocation(line: 0, scope: !6335)
!6349 = !DILocation(line: 0, scope: !6343)
!6350 = !DILocation(line: 603, column: 30, scope: !6343)
!6351 = !DILocation(line: 604, column: 2, scope: !6335)
!6352 = !DILocation(line: 0, scope: !5659, inlinedAt: !6353)
!6353 = distinct !DILocation(line: 607, column: 7, scope: !6354)
!6354 = distinct !DILexicalBlock(scope: !6335, file: !4480, line: 607, column: 6)
!6355 = !DILocation(line: 342, column: 10, scope: !5667, inlinedAt: !6353)
!6356 = !DILocation(line: 607, column: 31, scope: !6354)
!6357 = !DILocation(line: 608, column: 7, scope: !6354)
!6358 = !DILocation(line: 608, column: 11, scope: !6354)
!6359 = !DILocation(line: 607, column: 36, scope: !6354)
!6360 = !DILocation(line: 612, column: 2, scope: !6335)
!6361 = !DILocation(line: 613, column: 34, scope: !6335)
!6362 = !DILocation(line: 613, column: 8, scope: !6335)
!6363 = !DILocation(line: 614, column: 10, scope: !6364)
!6364 = distinct !DILexicalBlock(scope: !6335, file: !4480, line: 614, column: 6)
!6365 = !DILocation(line: 618, column: 1, scope: !6335)
!6366 = distinct !DISubprogram(name: "isl29023_show_resolution", scope: !4480, file: !4480, line: 561, type: !4566, scopeLine: 564, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6367)
!6367 = !{!6368, !6369, !6370, !6371, !6372, !6374}
!6368 = !DILocalVariable(name: "dev", arg: 1, scope: !6366, file: !4480, line: 561, type: !3153)
!6369 = !DILocalVariable(name: "attr", arg: 2, scope: !6366, file: !4480, line: 562, type: !4568)
!6370 = !DILocalVariable(name: "buf", arg: 3, scope: !6366, file: !4480, line: 563, type: !296)
!6371 = !DILocalVariable(name: "client", scope: !6366, file: !4480, line: 565, type: !4003)
!6372 = !DILocalVariable(name: "__mptr", scope: !6373, file: !4480, line: 565, type: !363)
!6373 = distinct !DILexicalBlock(scope: !6366, file: !4480, line: 565, column: 30)
!6374 = !DILocalVariable(name: "__cond", scope: !6375, file: !4480, line: 565, type: !357)
!6375 = distinct !DILexicalBlock(scope: !6373, file: !4480, line: 565, column: 30)
!6376 = !DILocation(line: 0, scope: !6366)
!6377 = !DILocation(line: 0, scope: !6373)
!6378 = !DILocation(line: 565, column: 30, scope: !6373)
!6379 = !DILocation(line: 566, column: 30, scope: !6366)
!6380 = !DILocation(line: 566, column: 9, scope: !6366)
!6381 = !DILocation(line: 566, column: 2, scope: !6366)
!6382 = distinct !DISubprogram(name: "isl29023_store_resolution", scope: !4480, file: !4480, line: 569, type: !4571, scopeLine: 572, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6383)
!6383 = !{!6384, !6385, !6386, !6387, !6388, !6389, !6391, !6393, !6394}
!6384 = !DILocalVariable(name: "dev", arg: 1, scope: !6382, file: !4480, line: 569, type: !3153)
!6385 = !DILocalVariable(name: "attr", arg: 2, scope: !6382, file: !4480, line: 570, type: !4568)
!6386 = !DILocalVariable(name: "buf", arg: 3, scope: !6382, file: !4480, line: 571, type: !231)
!6387 = !DILocalVariable(name: "count", arg: 4, scope: !6382, file: !4480, line: 571, type: !340)
!6388 = !DILocalVariable(name: "client", scope: !6382, file: !4480, line: 573, type: !4003)
!6389 = !DILocalVariable(name: "__mptr", scope: !6390, file: !4480, line: 573, type: !363)
!6390 = distinct !DILexicalBlock(scope: !6382, file: !4480, line: 573, column: 30)
!6391 = !DILocalVariable(name: "__cond", scope: !6392, file: !4480, line: 573, type: !357)
!6392 = distinct !DILexicalBlock(scope: !6390, file: !4480, line: 573, column: 30)
!6393 = !DILocalVariable(name: "val", scope: !6382, file: !4480, line: 574, type: !402)
!6394 = !DILocalVariable(name: "ret", scope: !6382, file: !4480, line: 575, type: !206)
!6395 = !DILocation(line: 0, scope: !6382)
!6396 = !DILocation(line: 0, scope: !6390)
!6397 = !DILocation(line: 574, column: 2, scope: !6382)
!6398 = !DILocation(line: 0, scope: !5659, inlinedAt: !6399)
!6399 = distinct !DILocation(line: 577, column: 7, scope: !6400)
!6400 = distinct !DILexicalBlock(scope: !6382, file: !4480, line: 577, column: 6)
!6401 = !DILocation(line: 342, column: 10, scope: !5667, inlinedAt: !6399)
!6402 = !DILocation(line: 577, column: 31, scope: !6400)
!6403 = !DILocation(line: 577, column: 40, scope: !6400)
!6404 = !DILocation(line: 577, column: 44, scope: !6400)
!6405 = !DILocation(line: 577, column: 36, scope: !6400)
!6406 = !DILocation(line: 573, column: 30, scope: !6390)
!6407 = !DILocation(line: 580, column: 8, scope: !6382)
!6408 = !DILocation(line: 581, column: 10, scope: !6409)
!6409 = distinct !DILexicalBlock(scope: !6382, file: !4480, line: 581, column: 6)
!6410 = !DILocation(line: 585, column: 1, scope: !6382)
!6411 = distinct !DISubprogram(name: "isl29023_set_resolution", scope: !4480, file: !4480, line: 277, type: !5545, scopeLine: 278, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6412)
!6412 = !{!6413, !6414}
!6413 = !DILocalVariable(name: "client", arg: 1, scope: !6411, file: !4480, line: 277, type: !4003)
!6414 = !DILocalVariable(name: "res", arg: 2, scope: !6411, file: !4480, line: 277, type: !206)
!6415 = !DILocation(line: 0, scope: !6411)
!6416 = !DILocation(line: 280, column: 42, scope: !6411)
!6417 = !DILocation(line: 279, column: 9, scope: !6411)
!6418 = !DILocation(line: 279, column: 2, scope: !6411)
!6419 = distinct !DISubprogram(name: "isl29023_show_range", scope: !4480, file: !4480, line: 529, type: !4566, scopeLine: 531, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6420)
!6420 = !{!6421, !6422, !6423, !6424, !6425, !6427}
!6421 = !DILocalVariable(name: "dev", arg: 1, scope: !6419, file: !4480, line: 529, type: !3153)
!6422 = !DILocalVariable(name: "attr", arg: 2, scope: !6419, file: !4480, line: 530, type: !4568)
!6423 = !DILocalVariable(name: "buf", arg: 3, scope: !6419, file: !4480, line: 530, type: !296)
!6424 = !DILocalVariable(name: "client", scope: !6419, file: !4480, line: 532, type: !4003)
!6425 = !DILocalVariable(name: "__mptr", scope: !6426, file: !4480, line: 532, type: !363)
!6426 = distinct !DILexicalBlock(scope: !6419, file: !4480, line: 532, column: 30)
!6427 = !DILocalVariable(name: "__cond", scope: !6428, file: !4480, line: 532, type: !357)
!6428 = distinct !DILexicalBlock(scope: !6426, file: !4480, line: 532, column: 30)
!6429 = !DILocation(line: 0, scope: !6419)
!6430 = !DILocation(line: 0, scope: !6426)
!6431 = !DILocation(line: 532, column: 30, scope: !6426)
!6432 = !DILocation(line: 533, column: 30, scope: !6419)
!6433 = !DILocation(line: 533, column: 9, scope: !6419)
!6434 = !DILocation(line: 533, column: 2, scope: !6419)
!6435 = distinct !DISubprogram(name: "isl29023_store_range", scope: !4480, file: !4480, line: 536, type: !4571, scopeLine: 539, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6436)
!6436 = !{!6437, !6438, !6439, !6440, !6441, !6442, !6444, !6446, !6447}
!6437 = !DILocalVariable(name: "dev", arg: 1, scope: !6435, file: !4480, line: 536, type: !3153)
!6438 = !DILocalVariable(name: "attr", arg: 2, scope: !6435, file: !4480, line: 537, type: !4568)
!6439 = !DILocalVariable(name: "buf", arg: 3, scope: !6435, file: !4480, line: 538, type: !231)
!6440 = !DILocalVariable(name: "count", arg: 4, scope: !6435, file: !4480, line: 538, type: !340)
!6441 = !DILocalVariable(name: "client", scope: !6435, file: !4480, line: 540, type: !4003)
!6442 = !DILocalVariable(name: "__mptr", scope: !6443, file: !4480, line: 540, type: !363)
!6443 = distinct !DILexicalBlock(scope: !6435, file: !4480, line: 540, column: 30)
!6444 = !DILocalVariable(name: "__cond", scope: !6445, file: !4480, line: 540, type: !357)
!6445 = distinct !DILexicalBlock(scope: !6443, file: !4480, line: 540, column: 30)
!6446 = !DILocalVariable(name: "val", scope: !6435, file: !4480, line: 541, type: !402)
!6447 = !DILocalVariable(name: "ret", scope: !6435, file: !4480, line: 542, type: !206)
!6448 = !DILocation(line: 0, scope: !6435)
!6449 = !DILocation(line: 0, scope: !6443)
!6450 = !DILocation(line: 541, column: 2, scope: !6435)
!6451 = !DILocation(line: 0, scope: !5659, inlinedAt: !6452)
!6452 = distinct !DILocation(line: 544, column: 7, scope: !6453)
!6453 = distinct !DILexicalBlock(scope: !6435, file: !4480, line: 544, column: 6)
!6454 = !DILocation(line: 342, column: 10, scope: !5667, inlinedAt: !6452)
!6455 = !DILocation(line: 544, column: 31, scope: !6453)
!6456 = !DILocation(line: 544, column: 40, scope: !6453)
!6457 = !DILocation(line: 544, column: 44, scope: !6453)
!6458 = !DILocation(line: 544, column: 36, scope: !6453)
!6459 = !DILocation(line: 540, column: 30, scope: !6443)
!6460 = !DILocation(line: 547, column: 8, scope: !6435)
!6461 = !DILocation(line: 548, column: 10, scope: !6462)
!6462 = distinct !DILexicalBlock(scope: !6435, file: !4480, line: 548, column: 6)
!6463 = !DILocation(line: 552, column: 1, scope: !6435)
!6464 = distinct !DISubprogram(name: "isl29023_set_range", scope: !4480, file: !4480, line: 262, type: !5545, scopeLine: 263, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6465)
!6465 = !{!6466, !6467}
!6466 = !DILocalVariable(name: "client", arg: 1, scope: !6464, file: !4480, line: 262, type: !4003)
!6467 = !DILocalVariable(name: "range", arg: 2, scope: !6464, file: !4480, line: 262, type: !206)
!6468 = !DILocation(line: 0, scope: !6464)
!6469 = !DILocation(line: 265, column: 46, scope: !6464)
!6470 = !DILocation(line: 264, column: 9, scope: !6464)
!6471 = !DILocation(line: 264, column: 2, scope: !6464)
!6472 = distinct !DISubprogram(name: "isl29023_show_int_persists", scope: !4480, file: !4480, line: 402, type: !4566, scopeLine: 405, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6473)
!6473 = !{!6474, !6475, !6476, !6477, !6478, !6480}
!6474 = !DILocalVariable(name: "dev", arg: 1, scope: !6472, file: !4480, line: 402, type: !3153)
!6475 = !DILocalVariable(name: "attr", arg: 2, scope: !6472, file: !4480, line: 403, type: !4568)
!6476 = !DILocalVariable(name: "buf", arg: 3, scope: !6472, file: !4480, line: 404, type: !296)
!6477 = !DILocalVariable(name: "client", scope: !6472, file: !4480, line: 406, type: !4003)
!6478 = !DILocalVariable(name: "__mptr", scope: !6479, file: !4480, line: 406, type: !363)
!6479 = distinct !DILexicalBlock(scope: !6472, file: !4480, line: 406, column: 30)
!6480 = !DILocalVariable(name: "__cond", scope: !6481, file: !4480, line: 406, type: !357)
!6481 = distinct !DILexicalBlock(scope: !6479, file: !4480, line: 406, column: 30)
!6482 = !DILocation(line: 0, scope: !6472)
!6483 = !DILocation(line: 0, scope: !6479)
!6484 = !DILocation(line: 406, column: 30, scope: !6479)
!6485 = !DILocation(line: 407, column: 30, scope: !6472)
!6486 = !DILocation(line: 407, column: 9, scope: !6472)
!6487 = !DILocation(line: 407, column: 2, scope: !6472)
!6488 = distinct !DISubprogram(name: "isl29023_store_int_persists", scope: !4480, file: !4480, line: 410, type: !4571, scopeLine: 413, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6489)
!6489 = !{!6490, !6491, !6492, !6493, !6494, !6495, !6497, !6499, !6500}
!6490 = !DILocalVariable(name: "dev", arg: 1, scope: !6488, file: !4480, line: 410, type: !3153)
!6491 = !DILocalVariable(name: "attr", arg: 2, scope: !6488, file: !4480, line: 411, type: !4568)
!6492 = !DILocalVariable(name: "buf", arg: 3, scope: !6488, file: !4480, line: 412, type: !231)
!6493 = !DILocalVariable(name: "count", arg: 4, scope: !6488, file: !4480, line: 412, type: !340)
!6494 = !DILocalVariable(name: "client", scope: !6488, file: !4480, line: 414, type: !4003)
!6495 = !DILocalVariable(name: "__mptr", scope: !6496, file: !4480, line: 414, type: !363)
!6496 = distinct !DILexicalBlock(scope: !6488, file: !4480, line: 414, column: 30)
!6497 = !DILocalVariable(name: "__cond", scope: !6498, file: !4480, line: 414, type: !357)
!6498 = distinct !DILexicalBlock(scope: !6496, file: !4480, line: 414, column: 30)
!6499 = !DILocalVariable(name: "val", scope: !6488, file: !4480, line: 415, type: !402)
!6500 = !DILocalVariable(name: "ret", scope: !6488, file: !4480, line: 416, type: !206)
!6501 = !DILocation(line: 0, scope: !6488)
!6502 = !DILocation(line: 0, scope: !6496)
!6503 = !DILocation(line: 415, column: 2, scope: !6488)
!6504 = !DILocation(line: 0, scope: !5659, inlinedAt: !6505)
!6505 = distinct !DILocation(line: 418, column: 7, scope: !6506)
!6506 = distinct !DILexicalBlock(scope: !6488, file: !4480, line: 418, column: 6)
!6507 = !DILocation(line: 342, column: 10, scope: !5667, inlinedAt: !6505)
!6508 = !DILocation(line: 418, column: 31, scope: !6506)
!6509 = !DILocation(line: 419, column: 7, scope: !6506)
!6510 = !DILocation(line: 419, column: 11, scope: !6506)
!6511 = !DILocation(line: 418, column: 36, scope: !6506)
!6512 = !DILocation(line: 414, column: 30, scope: !6496)
!6513 = !DILocation(line: 422, column: 8, scope: !6488)
!6514 = !DILocation(line: 423, column: 10, scope: !6515)
!6515 = distinct !DILexicalBlock(scope: !6488, file: !4480, line: 423, column: 6)
!6516 = !DILocation(line: 427, column: 1, scope: !6488)
!6517 = distinct !DISubprogram(name: "isl29023_set_int_persists", scope: !4480, file: !4480, line: 122, type: !5545, scopeLine: 124, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6518)
!6518 = !{!6519, !6520}
!6519 = !DILocalVariable(name: "client", arg: 1, scope: !6517, file: !4480, line: 122, type: !4003)
!6520 = !DILocalVariable(name: "int_persists", arg: 2, scope: !6517, file: !4480, line: 123, type: !206)
!6521 = !DILocation(line: 0, scope: !6517)
!6522 = !DILocation(line: 127, column: 3, scope: !6517)
!6523 = !DILocation(line: 125, column: 9, scope: !6517)
!6524 = !DILocation(line: 125, column: 2, scope: !6517)
!6525 = distinct !DISubprogram(name: "isl29023_get_int_persists", scope: !4480, file: !4480, line: 116, type: !4024, scopeLine: 117, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6526)
!6526 = !{!6527}
!6527 = !DILocalVariable(name: "client", arg: 1, scope: !6525, file: !4480, line: 116, type: !4003)
!6528 = !DILocation(line: 0, scope: !6525)
!6529 = !DILocation(line: 118, column: 9, scope: !6525)
!6530 = !DILocation(line: 118, column: 2, scope: !6525)
!6531 = distinct !DISubprogram(name: "isl29023_init_client", scope: !4480, file: !4480, line: 829, type: !4024, scopeLine: 830, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6532)
!6532 = !{!6533, !6534, !6535, !6536}
!6533 = !DILocalVariable(name: "client", arg: 1, scope: !6531, file: !4480, line: 829, type: !4003)
!6534 = !DILocalVariable(name: "data", scope: !6531, file: !4480, line: 831, type: !4478)
!6535 = !DILocalVariable(name: "i", scope: !6531, file: !4480, line: 832, type: !206)
!6536 = !DILocalVariable(name: "v", scope: !6537, file: !4480, line: 837, type: !206)
!6537 = distinct !DILexicalBlock(scope: !6538, file: !4480, line: 836, column: 52)
!6538 = distinct !DILexicalBlock(scope: !6539, file: !4480, line: 836, column: 2)
!6539 = distinct !DILexicalBlock(scope: !6531, file: !4480, line: 836, column: 2)
!6540 = !DILocation(line: 0, scope: !6531)
!6541 = !DILocation(line: 0, scope: !5452, inlinedAt: !6542)
!6542 = distinct !DILocation(line: 831, column: 31, scope: !6531)
!6543 = !DILocation(line: 0, scope: !5459, inlinedAt: !6544)
!6544 = distinct !DILocation(line: 270, column: 9, scope: !5452, inlinedAt: !6542)
!6545 = !DILocation(line: 1026, column: 14, scope: !5459, inlinedAt: !6544)
!6546 = !DILocation(line: 0, scope: !6537)
!6547 = !DILocation(line: 836, column: 2, scope: !6539)
!6548 = !DILocation(line: 837, column: 44, scope: !6537)
!6549 = !DILocation(line: 837, column: 11, scope: !6537)
!6550 = !DILocation(line: 838, column: 9, scope: !6551)
!6551 = distinct !DILexicalBlock(scope: !6537, file: !4480, line: 838, column: 7)
!6552 = !DILocation(line: 838, column: 7, scope: !6537)
!6553 = !DILocation(line: 841, column: 24, scope: !6537)
!6554 = !DILocation(line: 841, column: 3, scope: !6537)
!6555 = !DILocation(line: 841, column: 22, scope: !6537)
!6556 = !DILocation(line: 836, column: 48, scope: !6538)
!6557 = !DILocation(line: 836, column: 16, scope: !6538)
!6558 = distinct !{!6558, !6547, !6559}
!6559 = !DILocation(line: 842, column: 2, scope: !6539)
!6560 = !DILocation(line: 845, column: 2, scope: !6531)
!6561 = !DILocation(line: 846, column: 2, scope: !6531)
!6562 = !DILocation(line: 847, column: 2, scope: !6531)
!6563 = !DILocation(line: 848, column: 2, scope: !6531)
!6564 = !DILocation(line: 849, column: 2, scope: !6531)
!6565 = !DILocation(line: 850, column: 2, scope: !6531)
!6566 = !DILocation(line: 851, column: 2, scope: !6531)
!6567 = !DILocation(line: 852, column: 2, scope: !6531)
!6568 = !DILocation(line: 854, column: 2, scope: !6531)
!6569 = !DILocation(line: 855, column: 1, scope: !6531)
!6570 = distinct !DISubprogram(name: "isl29023_irq_handler", scope: !4480, file: !4480, line: 880, type: !3924, scopeLine: 881, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6571)
!6571 = !{!6572, !6573, !6574, !6575}
!6572 = !DILocalVariable(name: "irq", arg: 1, scope: !6570, file: !4480, line: 880, type: !206)
!6573 = !DILocalVariable(name: "handle", arg: 2, scope: !6570, file: !4480, line: 880, type: !363)
!6574 = !DILocalVariable(name: "data", scope: !6570, file: !4480, line: 882, type: !4478)
!6575 = !DILocalVariable(name: "cmd_1", scope: !6570, file: !4480, line: 883, type: !206)
!6576 = !DILocation(line: 0, scope: !6570)
!6577 = !DILocation(line: 884, column: 41, scope: !6570)
!6578 = !DILocation(line: 884, column: 10, scope: !6570)
!6579 = !DILocation(line: 885, column: 14, scope: !6580)
!6580 = distinct !DILexicalBlock(scope: !6570, file: !4480, line: 885, column: 6)
!6581 = !DILocation(line: 885, column: 6, scope: !6570)
!6582 = !DILocation(line: 888, column: 19, scope: !6570)
!6583 = !DILocation(line: 888, column: 37, scope: !6570)
!6584 = !DILocalVariable(name: "wq", arg: 1, scope: !6585, file: !128, line: 488, type: !2389)
!6585 = distinct !DISubprogram(name: "queue_work", scope: !128, file: !128, line: 488, type: !6586, scopeLine: 490, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6588)
!6586 = !DISubroutineType(types: !6587)
!6587 = !{!357, !2389, !1324}
!6588 = !{!6584, !6589}
!6589 = !DILocalVariable(name: "work", arg: 2, scope: !6585, file: !128, line: 489, type: !1324)
!6590 = !DILocation(line: 0, scope: !6585, inlinedAt: !6591)
!6591 = distinct !DILocation(line: 888, column: 2, scope: !6570)
!6592 = !DILocation(line: 491, column: 9, scope: !6585, inlinedAt: !6591)
!6593 = !DILocation(line: 889, column: 2, scope: !6570)
!6594 = !DILocation(line: 890, column: 1, scope: !6570)
!6595 = distinct !DISubprogram(name: "isl29023_work", scope: !4480, file: !4480, line: 857, type: !1322, scopeLine: 858, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6596)
!6596 = !{!6597, !6598, !6599, !6601, !6603, !6604}
!6597 = !DILocalVariable(name: "work", arg: 1, scope: !6595, file: !4480, line: 857, type: !1324)
!6598 = !DILocalVariable(name: "data", scope: !6595, file: !4480, line: 859, type: !4478)
!6599 = !DILocalVariable(name: "__mptr", scope: !6600, file: !4480, line: 860, type: !363)
!6600 = distinct !DILexicalBlock(scope: !6595, file: !4480, line: 860, column: 4)
!6601 = !DILocalVariable(name: "__cond", scope: !6602, file: !4480, line: 860, type: !357)
!6602 = distinct !DILexicalBlock(scope: !6600, file: !4480, line: 860, column: 4)
!6603 = !DILocalVariable(name: "client", scope: !6595, file: !4480, line: 861, type: !4003)
!6604 = !DILocalVariable(name: "lux", scope: !6595, file: !4480, line: 862, type: !206)
!6605 = !DILocation(line: 0, scope: !6595)
!6606 = !DILocation(line: 0, scope: !6600)
!6607 = !DILocation(line: 860, column: 4, scope: !6600)
!6608 = !DILocation(line: 861, column: 36, scope: !6595)
!6609 = !DILocation(line: 865, column: 2, scope: !6595)
!6610 = !DILocation(line: 867, column: 32, scope: !6595)
!6611 = !DILocation(line: 867, column: 8, scope: !6595)
!6612 = !DILocation(line: 867, column: 30, scope: !6595)
!6613 = !DILocation(line: 868, column: 8, scope: !6595)
!6614 = !DILocation(line: 871, column: 2, scope: !6595)
!6615 = !DILocation(line: 872, column: 34, scope: !6595)
!6616 = !DILocation(line: 872, column: 28, scope: !6595)
!6617 = !DILocation(line: 872, column: 2, scope: !6595)
!6618 = !DILocation(line: 874, column: 2, scope: !6595)
!6619 = !DILocation(line: 876, column: 25, scope: !6595)
!6620 = !DILocalVariable(name: "dev", arg: 1, scope: !6621, file: !4139, line: 401, type: !4142)
!6621 = distinct !DISubprogram(name: "input_report_abs", scope: !4139, file: !4139, line: 401, type: !6622, scopeLine: 402, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6624)
!6622 = !DISubroutineType(types: !6623)
!6623 = !{null, !4142, !7, !206}
!6624 = !{!6620, !6625, !6626}
!6625 = !DILocalVariable(name: "code", arg: 2, scope: !6621, file: !4139, line: 401, type: !7)
!6626 = !DILocalVariable(name: "value", arg: 3, scope: !6621, file: !4139, line: 401, type: !206)
!6627 = !DILocation(line: 0, scope: !6621, inlinedAt: !6628)
!6628 = distinct !DILocation(line: 876, column: 2, scope: !6595)
!6629 = !DILocation(line: 403, column: 2, scope: !6621, inlinedAt: !6628)
!6630 = !DILocation(line: 877, column: 19, scope: !6595)
!6631 = !DILocalVariable(name: "dev", arg: 1, scope: !6632, file: !4139, line: 416, type: !4142)
!6632 = distinct !DISubprogram(name: "input_sync", scope: !4139, file: !4139, line: 416, type: !4316, scopeLine: 417, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6633)
!6633 = !{!6631}
!6634 = !DILocation(line: 0, scope: !6632, inlinedAt: !6635)
!6635 = distinct !DILocation(line: 877, column: 2, scope: !6595)
!6636 = !DILocation(line: 418, column: 2, scope: !6632, inlinedAt: !6635)
!6637 = !DILocation(line: 878, column: 1, scope: !6595)
!6638 = distinct !DISubprogram(name: "isl29023_exit", scope: !4480, file: !4480, line: 1064, type: !3073, scopeLine: 1065, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !818)
!6639 = !DILocation(line: 1066, column: 2, scope: !6638)
!6640 = !DILocation(line: 1067, column: 1, scope: !6638)
