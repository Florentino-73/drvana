; ModuleID = 'mag3110_drv.ko.bc'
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
%struct.mag3110_data = type { %struct.i2c_client*, %struct.input_polled_dev*, %struct.device*, %struct.wait_queue_head, i8, i8, i32, i32, i32 }
%struct.input_polled_dev = type { i8*, void (%struct.input_polled_dev*)*, void (%struct.input_polled_dev*)*, void (%struct.input_polled_dev*)*, i32, i32, i32, %struct.input_dev*, %struct.delayed_work, i8 }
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
%struct.delayed_work = type { %struct.work_struct, %struct.timer_list, %struct.workqueue_struct*, i32 }
%struct.device_attribute = type { %struct.attribute, i32 (%struct.device*, %struct.device_attribute*, i8*)*, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* }
%struct.kmem_cache = type opaque
%struct.modversion_info = type { i32, [60 x i8] }
%struct.regulator = type opaque
%struct.wait_queue_entry = type { i32, i8*, i32 (%struct.wait_queue_entry*, i32, i32, i8*)*, %struct.list_head }

@llvm.used = appending global [9 x i8*] [i8* getelementptr inbounds ([37 x i8], [37 x i8]* @__UNIQUE_ID_author8, i32 0, i32 0), i8* getelementptr inbounds ([57 x i8], [57 x i8]* @__UNIQUE_ID_description9, i32 0, i32 0), i8* getelementptr inbounds ([12 x i8], [12 x i8]* @__UNIQUE_ID_license10, i32 0, i32 0), i8* getelementptr inbounds ([18 x i8], [18 x i8]* @__UNIQUE_ID_alias10, i32 0, i32 0), i8* getelementptr inbounds ([17 x i8], [17 x i8]* @__UNIQUE_ID_name9, i32 0, i32 0), i8* getelementptr inbounds ([35 x i8], [35 x i8]* @__UNIQUE_ID_srcversion11, i32 0, i32 0), i8* getelementptr inbounds ([64 x i8], [64 x i8]* @__UNIQUE_ID_vermagic8, i32 0, i32 0), i8* bitcast ([41 x %struct.modversion_info]* @____versions to i8*), i8* getelementptr inbounds ([9 x i8], [9 x i8]* @__module_depends, i32 0, i32 0)], section "llvm.metadata"
@__UNIQUE_ID_author8 = internal constant [37 x i8] c"author=Freescale Semiconductor, Inc.\00", section ".modinfo", align 1, !dbg !0
@__UNIQUE_ID_description9 = internal constant [57 x i8] c"description=Freescale mag3110 3-axis magnetometer driver\00", section ".modinfo", align 1, !dbg !4522
@__UNIQUE_ID_license10 = internal constant [12 x i8] c"license=GPL\00", section ".modinfo", align 1, !dbg !4527
@mag3110_driver = internal global %struct.i2c_driver { i32 0, i32 (%struct.i2c_adapter*)* null, i32 (%struct.i2c_client*, %struct.i2c_device_id*)* @mag3110_probe, i32 (%struct.i2c_client*)* @mag3110_remove, i32 (%struct.i2c_client*)* null, void (%struct.i2c_client*)* null, void (%struct.i2c_client*, i32, i32)* null, i32 (%struct.i2c_client*, i32, i8*)* null, %struct.device_driver { i8* getelementptr inbounds ([8 x i8], [8 x i8]* @.str, i32 0, i32 0), %struct.bus_type* null, %struct.module* @__this_module, i8* null, i8 0, i32 0, %struct.of_device_id* null, %struct.acpi_device_id* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, void (%struct.device*)* null, i32 (%struct.device*, [1 x i32])* null, i32 (%struct.device*)* null, %struct.attribute_group** null, %struct.dev_pm_ops* @mag3110_dev_pm_ops, %struct.driver_private* null }, %struct.i2c_device_id* getelementptr inbounds ([2 x %struct.i2c_device_id], [2 x %struct.i2c_device_id]* @mag3110_id, i32 0, i32 0), i32 (%struct.i2c_client*, %struct.i2c_board_info*)* null, i16* null, %struct.list_head zeroinitializer, i8 0 }, align 4, !dbg !4535
@.str = private unnamed_addr constant [8 x i8] c"mag3110\00", align 1
@mag3110_dev_pm_ops = internal constant %struct.dev_pm_ops { i32 (%struct.device*)* null, void (%struct.device*)* null, i32 (%struct.device*)* @mag3110_suspend, i32 (%struct.device*)* @mag3110_resume, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null }, align 4, !dbg !4605
@mag3110_id = internal constant [2 x %struct.i2c_device_id] [%struct.i2c_device_id { [20 x i8] c"mag3110\00\00\00\00\00\00\00\00\00\00\00\00\00", i32 0 }, %struct.i2c_device_id zeroinitializer], align 4, !dbg !4532
@.str.16 = private unnamed_addr constant [23 x i8] c"i2c block read failed\0A\00", align 1
@.str.22 = private unnamed_addr constant [18 x i8] c"i2c write failed\0A\00", align 1
@mag3110_attr_group = internal constant %struct.attribute_group { i8* null, i16 (%struct.kobject*, %struct.attribute*, i32)* null, i16 (%struct.kobject*, %struct.bin_attribute*, i32)* null, %struct.attribute** getelementptr inbounds ([4 x %struct.attribute*], [4 x %struct.attribute*]* @mag3110_attributes, i32 0, i32 0), %struct.bin_attribute** null }, align 4, !dbg !4580
@mag3110_pdata = internal unnamed_addr global %struct.mag3110_data* null, align 4, !dbg !4603
@mag3110_attributes = internal global [4 x %struct.attribute*] [%struct.attribute* getelementptr inbounds (%struct.device_attribute, %struct.device_attribute* @dev_attr_enable, i32 0, i32 0), %struct.attribute* getelementptr inbounds (%struct.device_attribute, %struct.device_attribute* @dev_attr_dr_mode, i32 0, i32 0), %struct.attribute* getelementptr inbounds (%struct.device_attribute, %struct.device_attribute* @dev_attr_position, i32 0, i32 0), %struct.attribute* null], align 4, !dbg !4582
@dev_attr_enable = internal global %struct.device_attribute { %struct.attribute { i8* getelementptr inbounds ([7 x i8], [7 x i8]* @.str.19, i32 0, i32 0), i16 420 }, i32 (%struct.device*, %struct.device_attribute*, i8*)* @mag3110_enable_show, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* @mag3110_enable_store }, align 4, !dbg !4585
@dev_attr_dr_mode = internal global %struct.device_attribute { %struct.attribute { i8* getelementptr inbounds ([8 x i8], [8 x i8]* @.str.23, i32 0, i32 0), i16 420 }, i32 (%struct.device*, %struct.device_attribute*, i8*)* @mag3110_dr_mode_show, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* @mag3110_dr_mode_store }, align 4, !dbg !4599
@dev_attr_position = internal global %struct.device_attribute { %struct.attribute { i8* getelementptr inbounds ([9 x i8], [9 x i8]* @.str.14, i32 0, i32 0), i16 420 }, i32 (%struct.device*, %struct.device_attribute*, i8*)* @mag3110_position_show, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* @mag3110_position_store }, align 4, !dbg !4601
@.str.14 = private unnamed_addr constant [9 x i8] c"position\00", align 1
@.str.21 = private unnamed_addr constant [22 x i8] c"string to long error\0A\00", align 1
@mag3110_lock = internal global %struct.mutex { %union.anon.2 zeroinitializer, %struct.spinlock zeroinitializer, %struct.arch_spinlock_t zeroinitializer, %struct.list_head { %struct.list_head* bitcast (i8* getelementptr (i8, i8* bitcast (%struct.mutex* @mag3110_lock to i8*), i64 12) to %struct.list_head*), %struct.list_head* bitcast (i8* getelementptr (i8, i8* bitcast (%struct.mutex* @mag3110_lock to i8*), i64 12) to %struct.list_head*) } }, align 4, !dbg !4574
@.str.20 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1
@.str.23 = private unnamed_addr constant [8 x i8] c"dr_mode\00", align 1
@.str.19 = private unnamed_addr constant [7 x i8] c"enable\00", align 1
@.str.1 = private unnamed_addr constant [17 x i8] c"shared-interrupt\00", align 1
@.str.2 = private unnamed_addr constant [4 x i8] c"vdd\00", align 1
@.str.3 = private unnamed_addr constant [23 x i8] c"vdd set voltage error\0A\00", align 1
@.str.4 = private unnamed_addr constant [6 x i8] c"vddio\00", align 1
@.str.5 = private unnamed_addr constant [25 x i8] c"vddio set voltage error\0A\00", align 1
@.str.6 = private unnamed_addr constant [23 x i8] c"check mag3110 chip ID\0A\00", align 1
@.str.7 = private unnamed_addr constant [41 x i8] c"read chip ID 0x%x is not equal to 0x%x!\0A\00", align 1
@kmalloc_caches = external dso_local local_unnamed_addr global [14 x %struct.kmem_cache*], align 4
@.str.8 = private unnamed_addr constant [13 x i8] c"&data->waitq\00", align 1
@mag3110_probe.__key = internal global %struct.lock_class_key zeroinitializer, align 1, !dbg !4537
@.str.9 = private unnamed_addr constant [24 x i8] c"hwmon register failed!\0A\00", align 1
@.str.10 = private unnamed_addr constant [27 x i8] c"alloc poll device failed!\0A\00", align 1
@.str.11 = private unnamed_addr constant [30 x i8] c"register poll device failed!\0A\00", align 1
@.str.12 = private unnamed_addr constant [28 x i8] c"create device file failed!\0A\00", align 1
@.str.13 = private unnamed_addr constant [28 x i8] c"failed to register irq %d!\0A\00", align 1
@.str.15 = private unnamed_addr constant [19 x i8] c"mag3110 is probed\0A\00", align 1
@MAGHAL = internal unnamed_addr constant [8 x [3 x [3 x i16]]] [[3 x [3 x i16]] [[3 x i16] [i16 0, i16 1, i16 0], [3 x i16] [i16 -1, i16 0, i16 0], [3 x i16] [i16 0, i16 0, i16 1]], [3 x [3 x i16]] [[3 x i16] [i16 1, i16 0, i16 0], [3 x i16] [i16 0, i16 1, i16 0], [3 x i16] [i16 0, i16 0, i16 1]], [3 x [3 x i16]] [[3 x i16] [i16 0, i16 -1, i16 0], [3 x i16] [i16 1, i16 0, i16 0], [3 x i16] [i16 0, i16 0, i16 1]], [3 x [3 x i16]] [[3 x i16] [i16 -1, i16 0, i16 0], [3 x i16] [i16 0, i16 -1, i16 0], [3 x i16] [i16 0, i16 0, i16 1]], [3 x [3 x i16]] [[3 x i16] [i16 0, i16 1, i16 0], [3 x i16] [i16 1, i16 0, i16 0], [3 x i16] [i16 0, i16 0, i16 -1]], [3 x [3 x i16]] [[3 x i16] [i16 1, i16 0, i16 0], [3 x i16] [i16 0, i16 -1, i16 0], [3 x i16] [i16 0, i16 0, i16 -1]], [3 x [3 x i16]] [[3 x i16] [i16 0, i16 -1, i16 0], [3 x i16] [i16 -1, i16 0, i16 0], [3 x i16] [i16 0, i16 0, i16 -1]], [3 x [3 x i16]] [[3 x i16] [i16 -1, i16 0, i16 0], [3 x i16] [i16 0, i16 1, i16 0], [3 x i16] [i16 0, i16 0, i16 -1]]], align 2, !dbg !4576
@.str.17 = private unnamed_addr constant [6 x i8] c"%02x \00", align 1
@.str.18 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@__this_module = dso_local global %struct.module { i32 0, %struct.list_head zeroinitializer, [60 x i8] c"mag3110_drv\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", %struct.module_kobject zeroinitializer, %struct.module_attribute* null, i8* null, i8* null, %struct.kobject* null, %struct.kernel_symbol* null, i32* null, i32 0, %struct.mutex zeroinitializer, %struct.kernel_param* null, i32 0, i32 0, %struct.kernel_symbol* null, i32* null, i8 0, %struct.kernel_symbol* null, i32* null, i32 0, i32 0, %struct.exception_table_entry* null, i32 ()* @init_module, [36 x i8] undef, %struct.module_layout zeroinitializer, %struct.module_layout zeroinitializer, %struct.mod_arch_specific zeroinitializer, i32 0, i32 0, %struct.list_head zeroinitializer, %struct.bug_entry* null, %struct.mod_kallsyms* null, %struct.mod_kallsyms zeroinitializer, %struct.module_sect_attrs* null, %struct.module_notes_attrs* null, i8* null, i8* null, i32 0, %struct.list_head zeroinitializer, %struct.list_head zeroinitializer, void ()* @cleanup_module, %union.anon.2 zeroinitializer, [52 x i8] undef }, section ".gnu.linkonce.this_module", align 64, !dbg !4610
@__UNIQUE_ID_alias10 = internal constant [18 x i8] c"alias=i2c:mag3110\00", section ".modinfo", align 1, !dbg !4638
@__UNIQUE_ID_name9 = internal constant [17 x i8] c"name=mag3110_drv\00", section ".modinfo", align 1, !dbg !4620
@__UNIQUE_ID_srcversion11 = internal constant [35 x i8] c"srcversion=62AE44B6A8497186FD2896F\00", section ".modinfo", align 1, !dbg !4643
@__UNIQUE_ID_vermagic8 = internal constant [64 x i8] c"vermagic=4.14.98 SMP preempt mod_unload modversions ARMv7 p2v8 \00", section ".modinfo", align 1, !dbg !4616
@____versions = internal constant [41 x %struct.modversion_info] [%struct.modversion_info { i32 0, [60 x i8] c"kmalloc_caches\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"msleep\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"i2c_smbus_read_byte_data\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"input_unregister_polled_device\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"i2c_del_driver\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"i2c_smbus_read_i2c_block_data\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"i2c_smbus_write_byte_data\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"hwmon_device_unregister\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"input_register_polled_device\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"mutex_unlock\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"sprintf\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"sysfs_remove_group\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"input_set_abs_params\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"input_event\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"__init_waitqueue_head\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"dev_err\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"printk\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"sysfs_create_group\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"_kstrtol\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"of_find_property\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"mutex_lock\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"irq_get_irq_data\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"request_threaded_irq\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"init_wait_entry\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"i2c_register_driver\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"_dev_info\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"kmem_cache_alloc\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"devm_regulator_get\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"input_free_polled_device\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"schedule_timeout\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"_kstrtoul\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"input_allocate_polled_device\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"__wake_up\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"prepare_to_wait_event\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"kfree\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"finish_wait\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"__aeabi_unwind_cpp_pr0\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"of_property_read_variable_u32_array\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"hwmon_device_register\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"free_irq\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"regulator_enable\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }], section "__versions", align 4, !dbg !4625
@__module_depends = internal constant [9 x i8] c"depends=\00", section ".modinfo", align 1, !dbg !4635

@__mod_i2c__mag3110_id_device_table = dso_local alias [2 x %struct.i2c_device_id], [2 x %struct.i2c_device_id]* @mag3110_id

; Function Attrs: nounwind uwtable
define dso_local arm_aapcscc i32 @init_module() #0 section ".init.text" !dbg !5160 {
  %1 = call arm_aapcscc i32 @i2c_register_driver(%struct.module* nonnull @__this_module, %struct.i2c_driver* nonnull @mag3110_driver) #5, !dbg !5161
  ret i32 %1, !dbg !5162
}

declare !dbg !178 dso_local arm_aapcscc i32 @i2c_register_driver(%struct.module*, %struct.i2c_driver*) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @mag3110_probe(%struct.i2c_client* %0, %struct.i2c_device_id* nocapture readnone %1) #0 !dbg !4539 {
  %3 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !4541, metadata !DIExpression()), !dbg !5163
  call void @llvm.dbg.value(metadata %struct.i2c_device_id* %1, metadata !4542, metadata !DIExpression()), !dbg !5163
  call void @llvm.dbg.value(metadata %struct.input_dev* null, metadata !4544, metadata !DIExpression()), !dbg !5163
  call void @llvm.dbg.value(metadata i32 0, metadata !4558, metadata !DIExpression()), !dbg !5163
  %4 = bitcast i32* %3 to i8*, !dbg !5164
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %4) #6, !dbg !5164
  call void @llvm.dbg.value(metadata i32 0, metadata !4561, metadata !DIExpression()), !dbg !5163
  store i32 0, i32* %3, align 4, !dbg !5165
  %5 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, !dbg !5166
  %6 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 23, !dbg !5167
  %7 = load %struct.device_node*, %struct.device_node** %6, align 4, !dbg !5167
  call void @llvm.dbg.value(metadata %struct.device_node* %7, metadata !4562, metadata !DIExpression()), !dbg !5163
  call void @llvm.dbg.value(metadata %struct.irq_data* null, metadata !4564, metadata !DIExpression()), !dbg !5163
  call void @llvm.dbg.value(metadata %struct.device_node* %7, metadata !5168, metadata !DIExpression()) #6, !dbg !5175
  call void @llvm.dbg.value(metadata i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str.1, i32 0, i32 0), metadata !5173, metadata !DIExpression()) #6, !dbg !5175
  %8 = call arm_aapcscc %struct.property* @of_find_property(%struct.device_node* %7, i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str.1, i32 0, i32 0), i32* null) #5, !dbg !5177
  call void @llvm.dbg.value(metadata %struct.property* %8, metadata !5174, metadata !DIExpression()) #6, !dbg !5175
  %9 = icmp eq %struct.property* %8, null, !dbg !5178
  call void @llvm.dbg.value(metadata i1 %9, metadata !4565, metadata !DIExpression()), !dbg !5163
  call void @llvm.dbg.value(metadata %struct.regulator* null, metadata !4559, metadata !DIExpression()), !dbg !5163
  call void @llvm.dbg.value(metadata %struct.regulator* null, metadata !4560, metadata !DIExpression()), !dbg !5163
  %10 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 5, !dbg !5179
  store i32 0, i32* %10, align 8, !dbg !5180
  %11 = call arm_aapcscc %struct.regulator* @devm_regulator_get(%struct.device* %5, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.2, i32 0, i32 0)) #5, !dbg !5181
  call void @llvm.dbg.value(metadata %struct.regulator* %11, metadata !4559, metadata !DIExpression()), !dbg !5163
  call void @llvm.dbg.value(metadata %struct.regulator* %11, metadata !5182, metadata !DIExpression()), !dbg !5188
  %12 = icmp ugt %struct.regulator* %11, inttoptr (i32 -4096 to %struct.regulator*), !dbg !5191
  br i1 %12, label %17, label %13, !dbg !5192

13:                                               ; preds = %2
  %14 = call arm_aapcscc i32 @regulator_enable(%struct.regulator* %11) #5, !dbg !5193
  call void @llvm.dbg.value(metadata i32 %14, metadata !4558, metadata !DIExpression()), !dbg !5163
  %15 = icmp eq i32 %14, 0, !dbg !5195
  br i1 %15, label %17, label %16, !dbg !5197

16:                                               ; preds = %13
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %5, i8* getelementptr inbounds ([23 x i8], [23 x i8]* @.str.3, i32 0, i32 0)) #5, !dbg !5198
  br label %141, !dbg !5200

17:                                               ; preds = %13, %2
  %18 = call arm_aapcscc %struct.regulator* @devm_regulator_get(%struct.device* %5, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str.4, i32 0, i32 0)) #5, !dbg !5201
  call void @llvm.dbg.value(metadata %struct.regulator* %18, metadata !4560, metadata !DIExpression()), !dbg !5163
  call void @llvm.dbg.value(metadata %struct.regulator* %18, metadata !5182, metadata !DIExpression()), !dbg !5202
  %19 = icmp ugt %struct.regulator* %18, inttoptr (i32 -4096 to %struct.regulator*), !dbg !5205
  br i1 %19, label %24, label %20, !dbg !5206

20:                                               ; preds = %17
  %21 = call arm_aapcscc i32 @regulator_enable(%struct.regulator* %18) #5, !dbg !5207
  call void @llvm.dbg.value(metadata i32 %21, metadata !4558, metadata !DIExpression()), !dbg !5163
  %22 = icmp eq i32 %21, 0, !dbg !5209
  br i1 %22, label %24, label %23, !dbg !5211

23:                                               ; preds = %20
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %5, i8* getelementptr inbounds ([25 x i8], [25 x i8]* @.str.5, i32 0, i32 0)) #5, !dbg !5212
  br label %141, !dbg !5214

24:                                               ; preds = %17, %20
  call void @llvm.dbg.value(metadata i8* undef, metadata !4566, metadata !DIExpression()), !dbg !5215
  %25 = bitcast %struct.device* %5 to i8**, !dbg !5216
  %26 = load i8*, i8** %25, align 8, !dbg !5216
  call void @llvm.dbg.value(metadata i8* %26, metadata !4566, metadata !DIExpression()), !dbg !5215
  %27 = getelementptr i8, i8* %26, i32 -64, !dbg !5216
  %28 = bitcast i8* %27 to %struct.i2c_adapter*, !dbg !5216
  call void @llvm.dbg.value(metadata %struct.i2c_adapter* %28, metadata !4543, metadata !DIExpression()), !dbg !5163
  call void @llvm.dbg.value(metadata %struct.i2c_adapter* %28, metadata !5217, metadata !DIExpression()) #6, !dbg !5223
  call void @llvm.dbg.value(metadata i32 203292672, metadata !5222, metadata !DIExpression()) #6, !dbg !5223
  call void @llvm.dbg.value(metadata %struct.i2c_adapter* %28, metadata !5226, metadata !DIExpression()) #6, !dbg !5229
  %29 = getelementptr i8, i8* %26, i32 -56, !dbg !5231
  %30 = bitcast i8* %29 to %struct.i2c_algorithm**, !dbg !5231
  %31 = load %struct.i2c_algorithm*, %struct.i2c_algorithm** %30, align 8, !dbg !5231
  %32 = getelementptr inbounds %struct.i2c_algorithm, %struct.i2c_algorithm* %31, i32 0, i32 2, !dbg !5232
  %33 = load i32 (%struct.i2c_adapter*)*, i32 (%struct.i2c_adapter*)** %32, align 4, !dbg !5232
  %34 = call arm_aapcscc i32 %33(%struct.i2c_adapter* %28) #6, !dbg !5233
  %35 = and i32 %34, 203292672, !dbg !5234
  %36 = icmp eq i32 %35, 203292672, !dbg !5235
  br i1 %36, label %37, label %141, !dbg !5236

37:                                               ; preds = %24
  call arm_aapcscc void (%struct.device*, i8*, ...) @_dev_info(%struct.device* %5, i8* getelementptr inbounds ([23 x i8], [23 x i8]* @.str.6, i32 0, i32 0)) #5, !dbg !5237
  %38 = call arm_aapcscc i32 @mag3110_read_reg(%struct.i2c_client* %0, i8 zeroext 7) #7, !dbg !5238
  call void @llvm.dbg.value(metadata i32 %38, metadata !4558, metadata !DIExpression()), !dbg !5163
  %39 = icmp eq i32 %38, 196, !dbg !5239
  br i1 %39, label %41, label %40, !dbg !5241

40:                                               ; preds = %37
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %5, i8* getelementptr inbounds ([41 x i8], [41 x i8]* @.str.7, i32 0, i32 0), i32 %38, i32 196) #5, !dbg !5242
  br label %141, !dbg !5244

41:                                               ; preds = %37
  call void @llvm.dbg.value(metadata i32 40, metadata !5245, metadata !DIExpression()) #6, !dbg !5251
  call void @llvm.dbg.value(metadata i32 20971712, metadata !5250, metadata !DIExpression()) #6, !dbg !5251
  call void @llvm.dbg.value(metadata i32 40, metadata !5253, metadata !DIExpression()) #6, !dbg !5262
  call void @llvm.dbg.value(metadata i32 21004480, metadata !5256, metadata !DIExpression()) #6, !dbg !5262
  call void @llvm.dbg.value(metadata i32 6, metadata !5257, metadata !DIExpression()) #6, !dbg !5264
  %42 = load %struct.kmem_cache*, %struct.kmem_cache** getelementptr inbounds ([14 x %struct.kmem_cache*], [14 x %struct.kmem_cache*]* @kmalloc_caches, i32 0, i32 6), align 4, !dbg !5265
  call void @llvm.dbg.value(metadata %struct.kmem_cache* %42, metadata !5266, metadata !DIExpression()) #6, !dbg !5274
  call void @llvm.dbg.value(metadata i32 21004480, metadata !5271, metadata !DIExpression()) #6, !dbg !5274
  call void @llvm.dbg.value(metadata i32 40, metadata !5272, metadata !DIExpression()) #6, !dbg !5274
  %43 = call arm_aapcscc noalias i8* @kmem_cache_alloc(%struct.kmem_cache* %42, i32 21004480) #5, !dbg !5276
  call void @llvm.dbg.value(metadata i8* %43, metadata !5273, metadata !DIExpression()) #6, !dbg !5274
  call void @llvm.dbg.value(metadata i8* %43, metadata !4545, metadata !DIExpression()), !dbg !5163
  %44 = icmp eq i8* %43, null, !dbg !5277
  br i1 %44, label %141, label %45, !dbg !5279

45:                                               ; preds = %41
  %46 = bitcast i8* %43 to %struct.i2c_client**, !dbg !5280
  store %struct.i2c_client* %0, %struct.i2c_client** %46, align 4, !dbg !5281
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5282, metadata !DIExpression()), !dbg !5288
  call void @llvm.dbg.value(metadata i8* %43, metadata !5287, metadata !DIExpression()), !dbg !5288
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5290, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5296
  call void @llvm.dbg.value(metadata i8* %43, metadata !5295, metadata !DIExpression()), !dbg !5296
  %47 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 9, !dbg !5298
  store i8* %43, i8** %47, align 4, !dbg !5299
  %48 = getelementptr inbounds i8, i8* %43, i32 12, !dbg !5300
  %49 = bitcast i8* %48 to %struct.wait_queue_head*, !dbg !5300
  call arm_aapcscc void @__init_waitqueue_head(%struct.wait_queue_head* %49, i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.8, i32 0, i32 0), %struct.lock_class_key* nonnull @mag3110_probe.__key) #5, !dbg !5300
  %50 = call arm_aapcscc %struct.device* @hwmon_device_register(%struct.device* %5) #5, !dbg !5302
  %51 = getelementptr inbounds i8, i8* %43, i32 8, !dbg !5303
  %52 = bitcast i8* %51 to %struct.device**, !dbg !5303
  store %struct.device* %50, %struct.device** %52, align 4, !dbg !5304
  call void @llvm.dbg.value(metadata %struct.device* %50, metadata !5182, metadata !DIExpression()), !dbg !5305
  %53 = icmp ugt %struct.device* %50, inttoptr (i32 -4096 to %struct.device*), !dbg !5308
  br i1 %53, label %54, label %57, !dbg !5309

54:                                               ; preds = %45
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %5, i8* getelementptr inbounds ([24 x i8], [24 x i8]* @.str.9, i32 0, i32 0)) #5, !dbg !5310
  %55 = bitcast i8* %51 to i32*, !dbg !5312
  %56 = load i32, i32* %55, align 4, !dbg !5312
  call void @llvm.dbg.value(metadata i32 %56, metadata !4558, metadata !DIExpression()), !dbg !5163
  br label %125, !dbg !5313

57:                                               ; preds = %45
  %58 = load i32, i32* %10, align 8, !dbg !5314
  %59 = icmp sgt i32 %58, 0, !dbg !5316
  br i1 %59, label %60, label %64, !dbg !5317

60:                                               ; preds = %57
  %61 = getelementptr inbounds i8, i8* %43, i32 36, !dbg !5318
  %62 = bitcast i8* %61 to i32*, !dbg !5318
  store i32 1, i32* %62, align 4, !dbg !5320
  %63 = call arm_aapcscc %struct.irq_data* @irq_get_irq_data(i32 %58) #5, !dbg !5321
  call void @llvm.dbg.value(metadata %struct.irq_data* %63, metadata !4564, metadata !DIExpression()), !dbg !5163
  br label %64, !dbg !5322

64:                                               ; preds = %60, %57
  %65 = phi %struct.irq_data* [ %63, %60 ], [ null, %57 ], !dbg !5163
  call void @llvm.dbg.value(metadata %struct.irq_data* %65, metadata !4564, metadata !DIExpression()), !dbg !5163
  %66 = call arm_aapcscc %struct.input_polled_dev* @input_allocate_polled_device() #5, !dbg !5323
  %67 = getelementptr inbounds i8, i8* %43, i32 4, !dbg !5324
  %68 = bitcast i8* %67 to %struct.input_polled_dev**, !dbg !5324
  store %struct.input_polled_dev* %66, %struct.input_polled_dev** %68, align 4, !dbg !5325
  %69 = icmp eq %struct.input_polled_dev* %66, null, !dbg !5326
  br i1 %69, label %70, label %71, !dbg !5328

70:                                               ; preds = %64
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %5, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @.str.10, i32 0, i32 0)) #5, !dbg !5329
  call void @llvm.dbg.value(metadata i32 -12, metadata !4558, metadata !DIExpression()), !dbg !5163
  br label %138, !dbg !5331

71:                                               ; preds = %64
  %72 = getelementptr inbounds %struct.input_polled_dev, %struct.input_polled_dev* %66, i32 0, i32 3, !dbg !5332
  store void (%struct.input_polled_dev*)* @mag3110_dev_poll, void (%struct.input_polled_dev*)** %72, align 4, !dbg !5333
  %73 = load %struct.input_polled_dev*, %struct.input_polled_dev** %68, align 4, !dbg !5334
  %74 = getelementptr inbounds %struct.input_polled_dev, %struct.input_polled_dev* %73, i32 0, i32 4, !dbg !5335
  store i32 100, i32* %74, align 4, !dbg !5336
  %75 = load %struct.input_polled_dev*, %struct.input_polled_dev** %68, align 4, !dbg !5337
  %76 = getelementptr inbounds %struct.input_polled_dev, %struct.input_polled_dev* %75, i32 0, i32 5, !dbg !5338
  store i32 500, i32* %76, align 4, !dbg !5339
  %77 = load %struct.input_polled_dev*, %struct.input_polled_dev** %68, align 4, !dbg !5340
  %78 = getelementptr inbounds %struct.input_polled_dev, %struct.input_polled_dev* %77, i32 0, i32 7, !dbg !5341
  %79 = load %struct.input_dev*, %struct.input_dev** %78, align 4, !dbg !5341
  call void @llvm.dbg.value(metadata %struct.input_dev* %79, metadata !4544, metadata !DIExpression()), !dbg !5163
  %80 = getelementptr inbounds %struct.input_dev, %struct.input_dev* %79, i32 0, i32 0, !dbg !5342
  store i8* getelementptr inbounds ([8 x i8], [8 x i8]* @.str, i32 0, i32 0), i8** %80, align 8, !dbg !5343
  %81 = getelementptr inbounds %struct.input_dev, %struct.input_dev* %79, i32 0, i32 3, i32 0, !dbg !5344
  store i16 24, i16* %81, align 4, !dbg !5345
  %82 = getelementptr inbounds %struct.input_dev, %struct.input_dev* %79, i32 0, i32 5, i32 0, !dbg !5346
  store i32 8, i32* %82, align 8, !dbg !5347
  call arm_aapcscc void @input_set_abs_params(%struct.input_dev* %79, i32 0, i32 -15000, i32 15000, i32 0, i32 0) #5, !dbg !5348
  call arm_aapcscc void @input_set_abs_params(%struct.input_dev* %79, i32 1, i32 -15000, i32 15000, i32 0, i32 0) #5, !dbg !5349
  call arm_aapcscc void @input_set_abs_params(%struct.input_dev* %79, i32 2, i32 -15000, i32 15000, i32 0, i32 0) #5, !dbg !5350
  %83 = load %struct.input_polled_dev*, %struct.input_polled_dev** %68, align 4, !dbg !5351
  %84 = call arm_aapcscc i32 @input_register_polled_device(%struct.input_polled_dev* %83) #5, !dbg !5352
  call void @llvm.dbg.value(metadata i32 %84, metadata !4558, metadata !DIExpression()), !dbg !5163
  %85 = icmp eq i32 %84, 0, !dbg !5353
  br i1 %85, label %87, label %86, !dbg !5355

86:                                               ; preds = %71
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %5, i8* getelementptr inbounds ([30 x i8], [30 x i8]* @.str.11, i32 0, i32 0)) #5, !dbg !5356
  br label %133, !dbg !5358

87:                                               ; preds = %71
  %88 = getelementptr inbounds %struct.input_dev, %struct.input_dev* %79, i32 0, i32 39, i32 2, !dbg !5359
  %89 = call arm_aapcscc i32 @sysfs_create_group(%struct.kobject* %88, %struct.attribute_group* nonnull @mag3110_attr_group) #5, !dbg !5360
  call void @llvm.dbg.value(metadata i32 %89, metadata !4558, metadata !DIExpression()), !dbg !5163
  %90 = icmp eq i32 %89, 0, !dbg !5361
  br i1 %90, label %92, label %91, !dbg !5363

91:                                               ; preds = %87
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %5, i8* getelementptr inbounds ([28 x i8], [28 x i8]* @.str.12, i32 0, i32 0)) #5, !dbg !5364
  call void @llvm.dbg.value(metadata i32 -22, metadata !4558, metadata !DIExpression()), !dbg !5163
  br label %128, !dbg !5366

92:                                               ; preds = %87
  %93 = getelementptr inbounds i8, i8* %43, i32 36, !dbg !5367
  %94 = bitcast i8* %93 to i32*, !dbg !5367
  %95 = load i32, i32* %94, align 4, !dbg !5367
  %96 = icmp eq i32 %95, 0, !dbg !5369
  br i1 %96, label %115, label %97, !dbg !5370

97:                                               ; preds = %92
  call void @llvm.dbg.value(metadata %struct.irq_data* %65, metadata !5371, metadata !DIExpression()), !dbg !5376
  %98 = getelementptr inbounds %struct.irq_data, %struct.irq_data* %65, i32 0, i32 3, !dbg !5379
  %99 = load %struct.irq_common_data*, %struct.irq_common_data** %98, align 4, !dbg !5379
  %100 = getelementptr inbounds %struct.irq_common_data, %struct.irq_common_data* %99, i32 0, i32 0, !dbg !5379
  %101 = load i32, i32* %100, align 4, !dbg !5379
  %102 = and i32 %101, 15, !dbg !5380
  call void @llvm.dbg.value(metadata i32 %102, metadata !4563, metadata !DIExpression()), !dbg !5163
  call void @llvm.dbg.value(metadata i32 %102, metadata !4563, metadata !DIExpression(DW_OP_constu, 8192, DW_OP_or, DW_OP_stack_value)), !dbg !5163
  %103 = select i1 %9, i32 8192, i32 8320, !dbg !5381
  %104 = or i32 %102, %103, !dbg !5381
  call void @llvm.dbg.value(metadata i32 %104, metadata !4563, metadata !DIExpression()), !dbg !5163
  %105 = load i32, i32* %10, align 8, !dbg !5382
  %106 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 7, !dbg !5383
  %107 = load %struct.device_driver*, %struct.device_driver** %106, align 4, !dbg !5383
  %108 = getelementptr inbounds %struct.device_driver, %struct.device_driver* %107, i32 0, i32 0, !dbg !5384
  %109 = load i8*, i8** %108, align 4, !dbg !5384
  %110 = bitcast %struct.input_dev* %79 to i8*, !dbg !5385
  %111 = call arm_aapcscc i32 @request_threaded_irq(i32 %105, i32 (i32, i8*)* null, i32 (i32, i8*)* nonnull @mag3110_irq_handler, i32 %104, i8* %109, i8* %110) #5, !dbg !5386
  call void @llvm.dbg.value(metadata i32 %111, metadata !4558, metadata !DIExpression()), !dbg !5163
  %112 = icmp slt i32 %111, 0, !dbg !5387
  br i1 %112, label %113, label %115, !dbg !5389

113:                                              ; preds = %97
  %114 = load i32, i32* %10, align 8, !dbg !5390
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %5, i8* getelementptr inbounds ([28 x i8], [28 x i8]* @.str.13, i32 0, i32 0), i32 %114) #5, !dbg !5392
  br label %125, !dbg !5393

115:                                              ; preds = %92, %97
  call arm_aapcscc void @mag3110_init_client(%struct.i2c_client* %0) #7, !dbg !5394
  store i8* %43, i8** bitcast (%struct.mag3110_data** @mag3110_pdata to i8**), align 4, !dbg !5395
  %116 = getelementptr inbounds i8, i8* %43, i32 28, !dbg !5396
  %117 = bitcast i8* %116 to i32*, !dbg !5396
  store i32 0, i32* %117, align 4, !dbg !5397
  call void @llvm.dbg.value(metadata i32* %3, metadata !4561, metadata !DIExpression(DW_OP_deref)), !dbg !5163
  call void @llvm.dbg.value(metadata %struct.device_node* %7, metadata !5398, metadata !DIExpression()) #6, !dbg !5405
  call void @llvm.dbg.value(metadata i8* getelementptr inbounds ([9 x i8], [9 x i8]* @.str.14, i32 0, i32 0), metadata !5403, metadata !DIExpression()) #6, !dbg !5405
  call void @llvm.dbg.value(metadata i32* %3, metadata !5404, metadata !DIExpression()) #6, !dbg !5405
  call void @llvm.dbg.value(metadata %struct.device_node* %7, metadata !5407, metadata !DIExpression()) #6, !dbg !5416
  call void @llvm.dbg.value(metadata i8* getelementptr inbounds ([9 x i8], [9 x i8]* @.str.14, i32 0, i32 0), metadata !5412, metadata !DIExpression()) #6, !dbg !5416
  call void @llvm.dbg.value(metadata i32* %3, metadata !5413, metadata !DIExpression()) #6, !dbg !5416
  call void @llvm.dbg.value(metadata i32 1, metadata !5414, metadata !DIExpression()) #6, !dbg !5416
  %118 = call arm_aapcscc i32 @of_property_read_variable_u32_array(%struct.device_node* %7, i8* getelementptr inbounds ([9 x i8], [9 x i8]* @.str.14, i32 0, i32 0), i32* nonnull %3, i32 1, i32 0) #5, !dbg !5418
  call void @llvm.dbg.value(metadata i32 %118, metadata !5415, metadata !DIExpression()) #6, !dbg !5416
  %119 = icmp sgt i32 %118, -1, !dbg !5419
  call void @llvm.dbg.value(metadata i32 undef, metadata !4558, metadata !DIExpression()), !dbg !5163
  br i1 %119, label %121, label %120, !dbg !5421

120:                                              ; preds = %115
  call void @llvm.dbg.value(metadata i32 2, metadata !4561, metadata !DIExpression()), !dbg !5163
  store i32 2, i32* %3, align 4, !dbg !5422
  br label %121, !dbg !5424

121:                                              ; preds = %115, %120
  %122 = load i32, i32* %3, align 4, !dbg !5425
  call void @llvm.dbg.value(metadata i32 %122, metadata !4561, metadata !DIExpression()), !dbg !5163
  %123 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5426
  %124 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %123, i32 0, i32 7, !dbg !5427
  store i32 %122, i32* %124, align 4, !dbg !5428
  call arm_aapcscc void (%struct.device*, i8*, ...) @_dev_info(%struct.device* %5, i8* getelementptr inbounds ([19 x i8], [19 x i8]* @.str.15, i32 0, i32 0)) #5, !dbg !5429
  br label %141, !dbg !5430

125:                                              ; preds = %113, %54
  %126 = phi i32 [ %56, %54 ], [ %111, %113 ], !dbg !5163
  call void @llvm.dbg.value(metadata i32 %126, metadata !4558, metadata !DIExpression()), !dbg !5163
  call void @llvm.dbg.label(metadata !4570), !dbg !5431
  %127 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 2, !dbg !5432
  call arm_aapcscc void @sysfs_remove_group(%struct.kobject* %127, %struct.attribute_group* nonnull @mag3110_attr_group) #5, !dbg !5433
  br label %128, !dbg !5433

128:                                              ; preds = %125, %91
  %129 = phi i32 [ %126, %125 ], [ -22, %91 ], !dbg !5163
  call void @llvm.dbg.value(metadata i32 %129, metadata !4558, metadata !DIExpression()), !dbg !5163
  call void @llvm.dbg.label(metadata !4571), !dbg !5434
  %130 = getelementptr inbounds i8, i8* %43, i32 4, !dbg !5435
  %131 = bitcast i8* %130 to %struct.input_polled_dev**, !dbg !5435
  %132 = load %struct.input_polled_dev*, %struct.input_polled_dev** %131, align 4, !dbg !5435
  call arm_aapcscc void @input_unregister_polled_device(%struct.input_polled_dev* %132) #5, !dbg !5436
  br label %133, !dbg !5436

133:                                              ; preds = %128, %86
  %134 = phi i32 [ %129, %128 ], [ %84, %86 ], !dbg !5163
  call void @llvm.dbg.value(metadata i32 %134, metadata !4558, metadata !DIExpression()), !dbg !5163
  call void @llvm.dbg.label(metadata !4572), !dbg !5437
  %135 = getelementptr inbounds i8, i8* %43, i32 4, !dbg !5438
  %136 = bitcast i8* %135 to %struct.input_polled_dev**, !dbg !5438
  %137 = load %struct.input_polled_dev*, %struct.input_polled_dev** %136, align 4, !dbg !5438
  call arm_aapcscc void @input_free_polled_device(%struct.input_polled_dev* %137) #5, !dbg !5439
  br label %138, !dbg !5439

138:                                              ; preds = %133, %70
  %139 = phi i32 [ %134, %133 ], [ -12, %70 ], !dbg !5163
  call void @llvm.dbg.value(metadata i32 %139, metadata !4558, metadata !DIExpression()), !dbg !5163
  call void @llvm.dbg.label(metadata !4573), !dbg !5440
  %140 = load %struct.device*, %struct.device** %52, align 4, !dbg !5441
  call arm_aapcscc void @hwmon_device_unregister(%struct.device* %140) #5, !dbg !5442
  call arm_aapcscc void @kfree(i8* nonnull %43) #5, !dbg !5443
  store %struct.mag3110_data* null, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5444
  br label %141, !dbg !5445

141:                                              ; preds = %24, %41, %138, %121, %40, %23, %16
  %142 = phi i32 [ -22, %40 ], [ %139, %138 ], [ 0, %121 ], [ %21, %23 ], [ %14, %16 ], [ -5, %24 ], [ -12, %41 ], !dbg !5163
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %4) #6, !dbg !5446
  ret i32 %142, !dbg !5446
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @mag3110_remove(%struct.i2c_client* %0) #0 !dbg !5447 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5449, metadata !DIExpression()), !dbg !5452
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5453, metadata !DIExpression()), !dbg !5458
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5460, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5465
  %2 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 9, !dbg !5467
  %3 = load i8*, i8** %2, align 4, !dbg !5467
  call void @llvm.dbg.value(metadata i8* %3, metadata !5450, metadata !DIExpression()), !dbg !5452
  %4 = call arm_aapcscc i32 @mag3110_read_reg(%struct.i2c_client* %0, i8 zeroext 16) #7, !dbg !5468
  %5 = trunc i32 %4 to i8, !dbg !5468
  %6 = getelementptr inbounds i8, i8* %3, i32 25, !dbg !5469
  store i8 %5, i8* %6, align 1, !dbg !5470
  %7 = and i8 %5, -2, !dbg !5471
  %8 = call arm_aapcscc i32 @mag3110_write_reg(%struct.i2c_client* %0, i8 zeroext 16, i8 zeroext %7) #7, !dbg !5472
  call void @llvm.dbg.value(metadata i32 %8, metadata !5451, metadata !DIExpression()), !dbg !5452
  %9 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 5, !dbg !5473
  %10 = load i32, i32* %9, align 8, !dbg !5473
  %11 = call arm_aapcscc i8* @free_irq(i32 %10, i8* %3) #5, !dbg !5474
  %12 = getelementptr inbounds i8, i8* %3, i32 4, !dbg !5475
  %13 = bitcast i8* %12 to %struct.input_polled_dev**, !dbg !5475
  %14 = load %struct.input_polled_dev*, %struct.input_polled_dev** %13, align 4, !dbg !5475
  call arm_aapcscc void @input_unregister_polled_device(%struct.input_polled_dev* %14) #5, !dbg !5476
  %15 = load %struct.input_polled_dev*, %struct.input_polled_dev** %13, align 4, !dbg !5477
  call arm_aapcscc void @input_free_polled_device(%struct.input_polled_dev* %15) #5, !dbg !5478
  %16 = getelementptr inbounds i8, i8* %3, i32 8, !dbg !5479
  %17 = bitcast i8* %16 to %struct.device**, !dbg !5479
  %18 = load %struct.device*, %struct.device** %17, align 4, !dbg !5479
  call arm_aapcscc void @hwmon_device_unregister(%struct.device* %18) #5, !dbg !5480
  %19 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, i32 2, !dbg !5481
  call arm_aapcscc void @sysfs_remove_group(%struct.kobject* %19, %struct.attribute_group* nonnull @mag3110_attr_group) #5, !dbg !5482
  call arm_aapcscc void @kfree(i8* %3) #5, !dbg !5483
  store %struct.mag3110_data* null, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5484
  ret i32 %8, !dbg !5485
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @mag3110_suspend(%struct.device* %0) #0 !dbg !5486 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5488, metadata !DIExpression()), !dbg !5496
  call void @llvm.dbg.value(metadata i32 0, metadata !5489, metadata !DIExpression()), !dbg !5496
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5491, metadata !DIExpression()), !dbg !5497
  %2 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !5498
  %3 = bitcast %struct.list_head** %2 to %struct.i2c_client*, !dbg !5498
  call void @llvm.dbg.value(metadata %struct.i2c_client* %3, metadata !5490, metadata !DIExpression()), !dbg !5496
  call void @llvm.dbg.value(metadata %struct.i2c_client* %3, metadata !5453, metadata !DIExpression()), !dbg !5499
  call void @llvm.dbg.value(metadata %struct.i2c_client* %3, metadata !5460, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5501
  %4 = getelementptr inbounds %struct.list_head*, %struct.list_head** %2, i32 29, !dbg !5503
  %5 = bitcast %struct.list_head** %4 to i8**, !dbg !5503
  %6 = load i8*, i8** %5, align 4, !dbg !5503
  call void @llvm.dbg.value(metadata i8* %6, metadata !5495, metadata !DIExpression()), !dbg !5496
  %7 = getelementptr inbounds i8, i8* %6, i32 28, !dbg !5504
  %8 = bitcast i8* %7 to i32*, !dbg !5504
  %9 = load i32, i32* %8, align 4, !dbg !5504
  %10 = icmp eq i32 %9, 1, !dbg !5506
  br i1 %10, label %11, label %17, !dbg !5507

11:                                               ; preds = %1
  call void @llvm.dbg.value(metadata i8* %6, metadata !5495, metadata !DIExpression()), !dbg !5496
  %12 = call arm_aapcscc i32 @mag3110_read_reg(%struct.i2c_client* %3, i8 zeroext 16) #7, !dbg !5508
  %13 = trunc i32 %12 to i8, !dbg !5508
  %14 = getelementptr inbounds i8, i8* %6, i32 25, !dbg !5510
  store i8 %13, i8* %14, align 1, !dbg !5511
  %15 = and i8 %13, -2, !dbg !5512
  %16 = call arm_aapcscc i32 @mag3110_write_reg(%struct.i2c_client* %3, i8 zeroext 16, i8 zeroext %15) #7, !dbg !5513
  call void @llvm.dbg.value(metadata i32 %16, metadata !5489, metadata !DIExpression()), !dbg !5496
  br label %17, !dbg !5514

17:                                               ; preds = %11, %1
  %18 = phi i32 [ %16, %11 ], [ 0, %1 ], !dbg !5496
  call void @llvm.dbg.value(metadata i32 %18, metadata !5489, metadata !DIExpression()), !dbg !5496
  ret i32 %18, !dbg !5515
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @mag3110_resume(%struct.device* %0) #0 !dbg !5516 {
  %2 = alloca [6 x i8], align 1
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5518, metadata !DIExpression()), !dbg !5530
  call void @llvm.dbg.value(metadata i32 0, metadata !5519, metadata !DIExpression()), !dbg !5530
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5521, metadata !DIExpression()), !dbg !5531
  %3 = getelementptr %struct.device, %struct.device* %0, i32 -1, i32 29, i32 1, i32 1, !dbg !5532
  %4 = bitcast %struct.list_head** %3 to %struct.i2c_client*, !dbg !5532
  call void @llvm.dbg.value(metadata %struct.i2c_client* %4, metadata !5520, metadata !DIExpression()), !dbg !5530
  call void @llvm.dbg.value(metadata %struct.i2c_client* %4, metadata !5453, metadata !DIExpression()), !dbg !5533
  call void @llvm.dbg.value(metadata %struct.i2c_client* %4, metadata !5460, metadata !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value)), !dbg !5535
  %5 = getelementptr inbounds %struct.list_head*, %struct.list_head** %3, i32 29, !dbg !5537
  %6 = bitcast %struct.list_head** %5 to i8**, !dbg !5537
  %7 = load i8*, i8** %6, align 4, !dbg !5537
  call void @llvm.dbg.value(metadata i8* %7, metadata !5525, metadata !DIExpression()), !dbg !5530
  %8 = getelementptr inbounds [6 x i8], [6 x i8]* %2, i32 0, i32 0, !dbg !5538
  call void @llvm.lifetime.start.p0i8(i64 6, i8* %8) #6, !dbg !5538
  call void @llvm.dbg.declare(metadata [6 x i8]* %2, metadata !5526, metadata !DIExpression()), !dbg !5539
  %9 = getelementptr inbounds i8, i8* %7, i32 28, !dbg !5540
  %10 = bitcast i8* %9 to i32*, !dbg !5540
  %11 = load i32, i32* %10, align 4, !dbg !5540
  %12 = icmp eq i32 %11, 1, !dbg !5542
  br i1 %12, label %13, label %22, !dbg !5543

13:                                               ; preds = %1
  call void @llvm.dbg.value(metadata i8* %7, metadata !5525, metadata !DIExpression()), !dbg !5530
  %14 = getelementptr inbounds i8, i8* %7, i32 25, !dbg !5544
  %15 = load i8, i8* %14, align 1, !dbg !5544
  %16 = call arm_aapcscc i32 @mag3110_write_reg(%struct.i2c_client* %4, i8 zeroext 16, i8 zeroext %15) #7, !dbg !5546
  call void @llvm.dbg.value(metadata i32 %16, metadata !5519, metadata !DIExpression()), !dbg !5530
  %17 = load i8, i8* %14, align 1, !dbg !5547
  %18 = and i8 %17, 1, !dbg !5549
  %19 = icmp eq i8 %18, 0, !dbg !5549
  br i1 %19, label %22, label %20, !dbg !5550

20:                                               ; preds = %13
  %21 = call arm_aapcscc i32 @mag3110_read_block_data(%struct.i2c_client* %4, i8* %8) #7, !dbg !5551
  br label %22, !dbg !5553

22:                                               ; preds = %13, %20, %1
  %23 = phi i32 [ %16, %20 ], [ %16, %13 ], [ 0, %1 ], !dbg !5530
  call void @llvm.dbg.value(metadata i32 %23, metadata !5519, metadata !DIExpression()), !dbg !5530
  call void @llvm.lifetime.end.p0i8(i64 6, i8* %8) #6, !dbg !5554
  ret i32 %23, !dbg !5555
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #2

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #3

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #2

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @mag3110_write_reg(%struct.i2c_client* %0, i8 zeroext %1, i8 zeroext %2) unnamed_addr #0 !dbg !5556 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5560, metadata !DIExpression()), !dbg !5564
  call void @llvm.dbg.value(metadata i8 %1, metadata !5561, metadata !DIExpression()), !dbg !5564
  call void @llvm.dbg.value(metadata i8 %2, metadata !5562, metadata !DIExpression()), !dbg !5564
  %4 = call arm_aapcscc i32 @i2c_smbus_write_byte_data(%struct.i2c_client* %0, i8 zeroext %1, i8 zeroext %2) #5, !dbg !5565
  call void @llvm.dbg.value(metadata i32 %4, metadata !5563, metadata !DIExpression()), !dbg !5564
  %5 = icmp slt i32 %4, 0, !dbg !5566
  br i1 %5, label %6, label %8, !dbg !5568

6:                                                ; preds = %3
  %7 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, !dbg !5569
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %7, i8* getelementptr inbounds ([18 x i8], [18 x i8]* @.str.22, i32 0, i32 0)) #5, !dbg !5570
  br label %8, !dbg !5570

8:                                                ; preds = %6, %3
  ret i32 %4, !dbg !5571
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @mag3110_read_block_data(%struct.i2c_client* %0, i8* %1) unnamed_addr #0 !dbg !5572 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5577, metadata !DIExpression()), !dbg !5581
  call void @llvm.dbg.value(metadata i8 1, metadata !5578, metadata !DIExpression()), !dbg !5581
  call void @llvm.dbg.value(metadata i32 6, metadata !5579, metadata !DIExpression()), !dbg !5581
  call void @llvm.dbg.value(metadata i8* %1, metadata !5580, metadata !DIExpression()), !dbg !5581
  %3 = call arm_aapcscc i32 @i2c_smbus_read_i2c_block_data(%struct.i2c_client* %0, i8 zeroext 1, i8 zeroext 6, i8* %1) #5, !dbg !5582
  %4 = icmp slt i32 %3, 6, !dbg !5584
  br i1 %4, label %5, label %7, !dbg !5585

5:                                                ; preds = %2
  %6 = getelementptr inbounds %struct.i2c_client, %struct.i2c_client* %0, i32 0, i32 4, !dbg !5586
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %6, i8* getelementptr inbounds ([23 x i8], [23 x i8]* @.str.16, i32 0, i32 0)) #5, !dbg !5588
  br label %7, !dbg !5589

7:                                                ; preds = %2, %5
  %8 = phi i32 [ -1, %5 ], [ 6, %2 ], !dbg !5581
  ret i32 %8, !dbg !5590
}

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #3

declare !dbg !4490 dso_local arm_aapcscc i32 @i2c_smbus_read_i2c_block_data(%struct.i2c_client*, i8 zeroext, i8 zeroext, i8*) local_unnamed_addr #1

declare !dbg !4104 dso_local arm_aapcscc void @dev_err(%struct.device*, i8*, ...) local_unnamed_addr #1

declare !dbg !4506 dso_local arm_aapcscc i32 @i2c_smbus_write_byte_data(%struct.i2c_client*, i8 zeroext, i8 zeroext) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @mag3110_read_reg(%struct.i2c_client* %0, i8 zeroext %1) unnamed_addr #0 !dbg !5591 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5595, metadata !DIExpression()), !dbg !5597
  call void @llvm.dbg.value(metadata i8 %1, metadata !5596, metadata !DIExpression()), !dbg !5597
  %3 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %0, i8 zeroext %1) #5, !dbg !5598
  ret i32 %3, !dbg !5599
}

declare !dbg !4446 dso_local arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client*, i8 zeroext) local_unnamed_addr #1

declare !dbg !4515 dso_local arm_aapcscc i8* @free_irq(i32, i8*) local_unnamed_addr #1

declare !dbg !4435 dso_local arm_aapcscc void @input_unregister_polled_device(%struct.input_polled_dev*) local_unnamed_addr #1

declare !dbg !4436 dso_local arm_aapcscc void @input_free_polled_device(%struct.input_polled_dev*) local_unnamed_addr #1

declare !dbg !4437 dso_local arm_aapcscc void @hwmon_device_unregister(%struct.device*) local_unnamed_addr #1

declare !dbg !4432 dso_local arm_aapcscc void @sysfs_remove_group(%struct.kobject*, %struct.attribute_group*) local_unnamed_addr #1

declare !dbg !4438 dso_local arm_aapcscc void @kfree(i8*) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @mag3110_position_show(%struct.device* nocapture readnone %0, %struct.device_attribute* nocapture readnone %1, i8* nocapture %2) #0 !dbg !5600 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5602, metadata !DIExpression()), !dbg !5606
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !5603, metadata !DIExpression()), !dbg !5606
  call void @llvm.dbg.value(metadata i8* %2, metadata !5604, metadata !DIExpression()), !dbg !5606
  call arm_aapcscc void @mutex_lock(%struct.mutex* nonnull @mag3110_lock) #5, !dbg !5607
  %4 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5608
  %5 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %4, i32 0, i32 7, !dbg !5609
  %6 = load i32, i32* %5, align 4, !dbg !5609
  call void @llvm.dbg.value(metadata i32 %6, metadata !5605, metadata !DIExpression()), !dbg !5606
  call arm_aapcscc void @mutex_unlock(%struct.mutex* nonnull @mag3110_lock) #5, !dbg !5610
  %7 = call arm_aapcscc i32 (i8*, i8*, ...) @sprintf(i8* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.20, i32 0, i32 0), i32 %6) #7, !dbg !5611
  ret i32 %7, !dbg !5612
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @mag3110_position_store(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* %2, i32 %3) #0 !dbg !5613 {
  %5 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5615, metadata !DIExpression()), !dbg !5621
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !5616, metadata !DIExpression()), !dbg !5621
  call void @llvm.dbg.value(metadata i8* %2, metadata !5617, metadata !DIExpression()), !dbg !5621
  call void @llvm.dbg.value(metadata i32 %3, metadata !5618, metadata !DIExpression()), !dbg !5621
  %6 = bitcast i32* %5 to i8*, !dbg !5622
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %6) #6, !dbg !5622
  call void @llvm.dbg.value(metadata i32* %5, metadata !5619, metadata !DIExpression(DW_OP_deref)), !dbg !5621
  call void @llvm.dbg.value(metadata i8* %2, metadata !5623, metadata !DIExpression()) #6, !dbg !5628
  call void @llvm.dbg.value(metadata i32 10, metadata !5626, metadata !DIExpression()) #6, !dbg !5628
  call void @llvm.dbg.value(metadata i32* %5, metadata !5627, metadata !DIExpression()) #6, !dbg !5628
  %7 = call arm_aapcscc i32 @_kstrtol(i8* %2, i32 10, i32* nonnull %5) #5, !dbg !5630
  call void @llvm.dbg.value(metadata i32 %7, metadata !5620, metadata !DIExpression()), !dbg !5621
  %8 = icmp eq i32 %7, 0, !dbg !5632
  br i1 %8, label %10, label %9, !dbg !5634

9:                                                ; preds = %4
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %0, i8* getelementptr inbounds ([22 x i8], [22 x i8]* @.str.21, i32 0, i32 0)) #5, !dbg !5635
  br label %14, !dbg !5637

10:                                               ; preds = %4
  call arm_aapcscc void @mutex_lock(%struct.mutex* nonnull @mag3110_lock) #5, !dbg !5638
  %11 = load i32, i32* %5, align 4, !dbg !5639
  call void @llvm.dbg.value(metadata i32 %11, metadata !5619, metadata !DIExpression()), !dbg !5621
  %12 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5640
  %13 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %12, i32 0, i32 7, !dbg !5641
  store i32 %11, i32* %13, align 4, !dbg !5642
  call arm_aapcscc void @mutex_unlock(%struct.mutex* nonnull @mag3110_lock) #5, !dbg !5643
  br label %14, !dbg !5644

14:                                               ; preds = %10, %9
  %15 = phi i32 [ %7, %9 ], [ %3, %10 ], !dbg !5621
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %6) #6, !dbg !5645
  ret i32 %15, !dbg !5645
}

declare !dbg !4501 dso_local arm_aapcscc i32 @_kstrtol(i8*, i32, i32*) local_unnamed_addr #1

declare !dbg !4457 dso_local arm_aapcscc void @mutex_lock(%struct.mutex*) local_unnamed_addr #1

declare !dbg !4461 dso_local arm_aapcscc void @mutex_unlock(%struct.mutex*) local_unnamed_addr #1

; Function Attrs: nofree nounwind
declare dso_local arm_aapcscc i32 @sprintf(i8* noalias nocapture, i8* nocapture readonly, ...) local_unnamed_addr #4

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @mag3110_dr_mode_show(%struct.device* nocapture readnone %0, %struct.device_attribute* nocapture readnone %1, i8* nocapture %2) #0 !dbg !5646 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5648, metadata !DIExpression()), !dbg !5653
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !5649, metadata !DIExpression()), !dbg !5653
  call void @llvm.dbg.value(metadata i8* %2, metadata !5650, metadata !DIExpression()), !dbg !5653
  %4 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5654
  %5 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %4, i32 0, i32 0, !dbg !5655
  %6 = load %struct.i2c_client*, %struct.i2c_client** %5, align 4, !dbg !5655
  call void @llvm.dbg.value(metadata %struct.i2c_client* %6, metadata !5651, metadata !DIExpression()), !dbg !5653
  %7 = call arm_aapcscc i32 @mag3110_read_reg(%struct.i2c_client* %6, i8 zeroext 16) #7, !dbg !5656
  %8 = lshr i32 %7, 5, !dbg !5657
  %9 = and i32 %8, 7, !dbg !5657
  call void @llvm.dbg.value(metadata i32 %9, metadata !5652, metadata !DIExpression()), !dbg !5653
  %10 = call arm_aapcscc i32 (i8*, i8*, ...) @sprintf(i8* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.20, i32 0, i32 0), i32 %9) #7, !dbg !5658
  ret i32 %10, !dbg !5659
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @mag3110_dr_mode_store(%struct.device* nocapture readnone %0, %struct.device_attribute* nocapture readnone %1, i8* %2, i32 %3) #0 !dbg !5660 {
  %5 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5662, metadata !DIExpression()), !dbg !5670
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !5663, metadata !DIExpression()), !dbg !5670
  call void @llvm.dbg.value(metadata i8* %2, metadata !5664, metadata !DIExpression()), !dbg !5670
  call void @llvm.dbg.value(metadata i32 %3, metadata !5665, metadata !DIExpression()), !dbg !5670
  %6 = bitcast i32* %5 to i8*, !dbg !5671
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %6) #6, !dbg !5671
  call void @llvm.dbg.value(metadata i32* %5, metadata !5669, metadata !DIExpression(DW_OP_deref)), !dbg !5670
  call void @llvm.dbg.value(metadata i8* %2, metadata !5672, metadata !DIExpression()) #6, !dbg !5677
  call void @llvm.dbg.value(metadata i32 10, metadata !5675, metadata !DIExpression()) #6, !dbg !5677
  call void @llvm.dbg.value(metadata i32* %5, metadata !5676, metadata !DIExpression()) #6, !dbg !5677
  %7 = call arm_aapcscc i32 @_kstrtoul(i8* %2, i32 10, i32* nonnull %5) #5, !dbg !5680
  %8 = icmp slt i32 %7, 0, !dbg !5682
  %9 = load i32, i32* %5, align 4, !dbg !5683
  call void @llvm.dbg.value(metadata i32 %9, metadata !5669, metadata !DIExpression()), !dbg !5670
  %10 = icmp ugt i32 %9, 7, !dbg !5684
  %11 = or i1 %8, %10, !dbg !5685
  br i1 %11, label %25, label %12, !dbg !5685

12:                                               ; preds = %4
  %13 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5686
  %14 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %13, i32 0, i32 0, !dbg !5687
  %15 = load %struct.i2c_client*, %struct.i2c_client** %14, align 4, !dbg !5687
  call void @llvm.dbg.value(metadata %struct.i2c_client* %15, metadata !5666, metadata !DIExpression()), !dbg !5670
  %16 = call arm_aapcscc i32 @mag3110_read_reg(%struct.i2c_client* %15, i8 zeroext 16) #7, !dbg !5688
  %17 = and i32 %16, 31, !dbg !5689
  call void @llvm.dbg.value(metadata i32 %17, metadata !5667, metadata !DIExpression()), !dbg !5670
  %18 = load i32, i32* %5, align 4, !dbg !5690
  call void @llvm.dbg.value(metadata i32 %18, metadata !5669, metadata !DIExpression()), !dbg !5670
  %19 = shl i32 %18, 5, !dbg !5691
  %20 = or i32 %19, %17, !dbg !5692
  call void @llvm.dbg.value(metadata i32 %20, metadata !5667, metadata !DIExpression()), !dbg !5670
  %21 = trunc i32 %20 to i8, !dbg !5693
  %22 = call arm_aapcscc i32 @mag3110_write_reg(%struct.i2c_client* %15, i8 zeroext 16, i8 zeroext %21) #7, !dbg !5694
  call void @llvm.dbg.value(metadata i32 %22, metadata !5668, metadata !DIExpression()), !dbg !5670
  %23 = icmp slt i32 %22, 0, !dbg !5695
  %24 = select i1 %23, i32 %22, i32 %3, !dbg !5670
  br label %25, !dbg !5670

25:                                               ; preds = %12, %4
  %26 = phi i32 [ -22, %4 ], [ %24, %12 ], !dbg !5670
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %6) #6, !dbg !5697
  ret i32 %26, !dbg !5697
}

declare !dbg !4509 dso_local arm_aapcscc i32 @_kstrtoul(i8*, i32, i32*) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @mag3110_enable_show(%struct.device* nocapture readnone %0, %struct.device_attribute* nocapture readnone %1, i8* nocapture %2) #0 !dbg !5698 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5700, metadata !DIExpression()), !dbg !5705
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !5701, metadata !DIExpression()), !dbg !5705
  call void @llvm.dbg.value(metadata i8* %2, metadata !5702, metadata !DIExpression()), !dbg !5705
  call arm_aapcscc void @mutex_lock(%struct.mutex* nonnull @mag3110_lock) #5, !dbg !5706
  %4 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5707
  %5 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %4, i32 0, i32 0, !dbg !5708
  %6 = load %struct.i2c_client*, %struct.i2c_client** %5, align 4, !dbg !5708
  call void @llvm.dbg.value(metadata %struct.i2c_client* %6, metadata !5703, metadata !DIExpression()), !dbg !5705
  %7 = call arm_aapcscc i32 @mag3110_read_reg(%struct.i2c_client* %6, i8 zeroext 16) #7, !dbg !5709
  %8 = and i32 %7, 1, !dbg !5710
  call void @llvm.dbg.value(metadata i32 %8, metadata !5704, metadata !DIExpression()), !dbg !5705
  call arm_aapcscc void @mutex_unlock(%struct.mutex* nonnull @mag3110_lock) #5, !dbg !5711
  %9 = call arm_aapcscc i32 (i8*, i8*, ...) @sprintf(i8* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.20, i32 0, i32 0), i32 %8) #7, !dbg !5712
  ret i32 %9, !dbg !5713
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @mag3110_enable_store(%struct.device* %0, %struct.device_attribute* nocapture readnone %1, i8* %2, i32 %3) #0 !dbg !5714 {
  %5 = alloca i32, align 4
  %6 = alloca [6 x i8], align 1
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5716, metadata !DIExpression()), !dbg !5725
  call void @llvm.dbg.value(metadata %struct.device_attribute* %1, metadata !5717, metadata !DIExpression()), !dbg !5725
  call void @llvm.dbg.value(metadata i8* %2, metadata !5718, metadata !DIExpression()), !dbg !5725
  call void @llvm.dbg.value(metadata i32 %3, metadata !5719, metadata !DIExpression()), !dbg !5725
  %7 = bitcast i32* %5 to i8*, !dbg !5726
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %7) #6, !dbg !5726
  %8 = getelementptr inbounds [6 x i8], [6 x i8]* %6, i32 0, i32 0, !dbg !5727
  call void @llvm.lifetime.start.p0i8(i64 6, i8* %8) #6, !dbg !5727
  call void @llvm.dbg.declare(metadata [6 x i8]* %6, metadata !5724, metadata !DIExpression()), !dbg !5728
  call void @llvm.dbg.value(metadata i32* %5, metadata !5723, metadata !DIExpression(DW_OP_deref)), !dbg !5725
  call void @llvm.dbg.value(metadata i8* %2, metadata !5623, metadata !DIExpression()) #6, !dbg !5729
  call void @llvm.dbg.value(metadata i32 10, metadata !5626, metadata !DIExpression()) #6, !dbg !5729
  call void @llvm.dbg.value(metadata i32* %5, metadata !5627, metadata !DIExpression()) #6, !dbg !5729
  %9 = call arm_aapcscc i32 @_kstrtol(i8* %2, i32 10, i32* nonnull %5) #5, !dbg !5731
  call void @llvm.dbg.value(metadata i32 %9, metadata !5722, metadata !DIExpression()), !dbg !5725
  %10 = icmp eq i32 %9, 0, !dbg !5732
  br i1 %10, label %12, label %11, !dbg !5734

11:                                               ; preds = %4
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %0, i8* getelementptr inbounds ([22 x i8], [22 x i8]* @.str.21, i32 0, i32 0)) #5, !dbg !5735
  br label %51, !dbg !5737

12:                                               ; preds = %4
  call arm_aapcscc void @mutex_lock(%struct.mutex* nonnull @mag3110_lock) #5, !dbg !5738
  %13 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5739
  %14 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %13, i32 0, i32 0, !dbg !5740
  %15 = load %struct.i2c_client*, %struct.i2c_client** %14, align 4, !dbg !5740
  call void @llvm.dbg.value(metadata %struct.i2c_client* %15, metadata !5720, metadata !DIExpression()), !dbg !5725
  %16 = call arm_aapcscc i32 @mag3110_read_reg(%struct.i2c_client* %15, i8 zeroext 16) #7, !dbg !5741
  call void @llvm.dbg.value(metadata i32 %16, metadata !5721, metadata !DIExpression()), !dbg !5725
  %17 = load i32, i32* %5, align 4, !dbg !5742
  call void @llvm.dbg.value(metadata i32 %17, metadata !5723, metadata !DIExpression()), !dbg !5725
  %18 = icmp eq i32 %17, 0, !dbg !5742
  br i1 %18, label %33, label %19, !dbg !5744

19:                                               ; preds = %12
  %20 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5745
  %21 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %20, i32 0, i32 6, !dbg !5746
  %22 = load i32, i32* %21, align 4, !dbg !5746
  %23 = icmp eq i32 %22, 0, !dbg !5747
  br i1 %23, label %24, label %32, !dbg !5748

24:                                               ; preds = %19
  call void @llvm.dbg.value(metadata i32 %16, metadata !5721, metadata !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value)), !dbg !5725
  %25 = trunc i32 %16 to i8, !dbg !5749
  %26 = or i8 %25, 1, !dbg !5749
  %27 = call arm_aapcscc i32 @mag3110_write_reg(%struct.i2c_client* %15, i8 zeroext 16, i8 zeroext %26) #7, !dbg !5751
  call void @llvm.dbg.value(metadata i32 %27, metadata !5722, metadata !DIExpression()), !dbg !5725
  %28 = icmp eq i32 %27, 0, !dbg !5752
  br i1 %28, label %29, label %46, !dbg !5754

29:                                               ; preds = %24
  %30 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5755
  %31 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %30, i32 0, i32 6, !dbg !5756
  store i32 1, i32* %31, align 4, !dbg !5757
  br label %46, !dbg !5755

32:                                               ; preds = %19
  call void @llvm.dbg.value(metadata i32 %17, metadata !5723, metadata !DIExpression()), !dbg !5725
  br i1 %18, label %33, label %46, !dbg !5758

33:                                               ; preds = %12, %32
  %34 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5760
  %35 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %34, i32 0, i32 6, !dbg !5761
  %36 = load i32, i32* %35, align 4, !dbg !5761
  %37 = icmp eq i32 %36, 1, !dbg !5762
  br i1 %37, label %38, label %46, !dbg !5763

38:                                               ; preds = %33
  call void @llvm.dbg.value(metadata i32 %16, metadata !5721, metadata !DIExpression(DW_OP_constu, 254, DW_OP_and, DW_OP_stack_value)), !dbg !5725
  %39 = trunc i32 %16 to i8, !dbg !5764
  %40 = and i8 %39, -2, !dbg !5764
  %41 = call arm_aapcscc i32 @mag3110_write_reg(%struct.i2c_client* %15, i8 zeroext 16, i8 zeroext %40) #7, !dbg !5766
  call void @llvm.dbg.value(metadata i32 %41, metadata !5722, metadata !DIExpression()), !dbg !5725
  %42 = icmp eq i32 %41, 0, !dbg !5767
  br i1 %42, label %43, label %46, !dbg !5769

43:                                               ; preds = %38
  %44 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5770
  %45 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %44, i32 0, i32 6, !dbg !5771
  store i32 0, i32* %45, align 4, !dbg !5772
  br label %46, !dbg !5770

46:                                               ; preds = %24, %38, %32, %33, %43, %29
  call arm_aapcscc void @msleep(i32 100) #5, !dbg !5773
  %47 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5774
  %48 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %47, i32 0, i32 0, !dbg !5775
  %49 = load %struct.i2c_client*, %struct.i2c_client** %48, align 4, !dbg !5775
  %50 = call arm_aapcscc i32 @mag3110_read_block_data(%struct.i2c_client* %49, i8* %8) #7, !dbg !5776
  call arm_aapcscc void @mutex_unlock(%struct.mutex* nonnull @mag3110_lock) #5, !dbg !5777
  br label %51, !dbg !5778

51:                                               ; preds = %46, %11
  %52 = phi i32 [ %9, %11 ], [ %3, %46 ], !dbg !5725
  call void @llvm.lifetime.end.p0i8(i64 6, i8* %8) #6, !dbg !5779
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %7) #6, !dbg !5779
  ret i32 %52, !dbg !5779
}

declare !dbg !4486 dso_local arm_aapcscc void @msleep(i32) local_unnamed_addr #1

declare !dbg !4441 dso_local arm_aapcscc %struct.property* @of_find_property(%struct.device_node*, i8*, i32*) local_unnamed_addr #1

declare !dbg !4095 dso_local arm_aapcscc %struct.regulator* @devm_regulator_get(%struct.device*, i8*) local_unnamed_addr #1

declare !dbg !4101 dso_local arm_aapcscc i32 @regulator_enable(%struct.regulator*) local_unnamed_addr #1

declare !dbg !4109 dso_local arm_aapcscc void @_dev_info(%struct.device*, i8*, ...) local_unnamed_addr #1

declare !dbg !4454 dso_local arm_aapcscc noalias i8* @kmem_cache_alloc(%struct.kmem_cache*, i32) local_unnamed_addr #1

declare dso_local arm_aapcscc void @__init_waitqueue_head(%struct.wait_queue_head*, i8*, %struct.lock_class_key*) local_unnamed_addr #1

declare !dbg !4110 dso_local arm_aapcscc %struct.device* @hwmon_device_register(%struct.device*) local_unnamed_addr #1

declare !dbg !4114 dso_local arm_aapcscc %struct.irq_data* @irq_get_irq_data(i32) local_unnamed_addr #1

declare !dbg !4117 dso_local arm_aapcscc %struct.input_polled_dev* @input_allocate_polled_device() local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc void @mag3110_dev_poll(%struct.input_polled_dev* nocapture readnone %0) #0 !dbg !5780 {
  call void @llvm.dbg.value(metadata %struct.input_polled_dev* %0, metadata !5782, metadata !DIExpression()), !dbg !5783
  call arm_aapcscc void @report_abs() #7, !dbg !5784
  ret void, !dbg !5785
}

declare !dbg !4417 dso_local arm_aapcscc void @input_set_abs_params(%struct.input_dev*, i32, i32, i32, i32, i32) local_unnamed_addr #1

declare !dbg !4420 dso_local arm_aapcscc i32 @input_register_polled_device(%struct.input_polled_dev*) local_unnamed_addr #1

declare !dbg !4423 dso_local arm_aapcscc i32 @sysfs_create_group(%struct.kobject*, %struct.attribute_group*) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @mag3110_irq_handler(i32 %0, i8* nocapture readnone %1) #0 !dbg !5786 {
  %3 = alloca [6 x i8], align 1
  call void @llvm.dbg.value(metadata i32 %0, metadata !5788, metadata !DIExpression()), !dbg !5792
  call void @llvm.dbg.value(metadata i8* %1, metadata !5789, metadata !DIExpression()), !dbg !5792
  %4 = getelementptr inbounds [6 x i8], [6 x i8]* %3, i32 0, i32 0, !dbg !5793
  call void @llvm.lifetime.start.p0i8(i64 6, i8* %4) #6, !dbg !5793
  call void @llvm.dbg.declare(metadata [6 x i8]* %3, metadata !5791, metadata !DIExpression()), !dbg !5794
  %5 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5795
  %6 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %5, i32 0, i32 0, !dbg !5796
  %7 = load %struct.i2c_client*, %struct.i2c_client** %6, align 4, !dbg !5796
  %8 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %7, i8 zeroext 0) #5, !dbg !5797
  call void @llvm.dbg.value(metadata i32 %8, metadata !5790, metadata !DIExpression()), !dbg !5792
  %9 = and i32 %8, 8, !dbg !5798
  %10 = icmp eq i32 %9, 0, !dbg !5798
  br i1 %10, label %23, label %11, !dbg !5800

11:                                               ; preds = %2
  %12 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5801
  %13 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %12, i32 0, i32 4, !dbg !5802
  store i8 1, i8* %13, align 4, !dbg !5803
  %14 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %12, i32 0, i32 6, !dbg !5804
  %15 = load i32, i32* %14, align 4, !dbg !5804
  %16 = icmp eq i32 %15, 0, !dbg !5806
  br i1 %16, label %17, label %21, !dbg !5807

17:                                               ; preds = %11
  %18 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %12, i32 0, i32 0, !dbg !5808
  %19 = load %struct.i2c_client*, %struct.i2c_client** %18, align 4, !dbg !5808
  %20 = call arm_aapcscc i32 @mag3110_read_block_data(%struct.i2c_client* %19, i8* %4) #7, !dbg !5809
  br label %23, !dbg !5809

21:                                               ; preds = %11
  %22 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %12, i32 0, i32 3, !dbg !5810
  call arm_aapcscc void @__wake_up(%struct.wait_queue_head* %22, i32 1, i32 1, i8* null) #5, !dbg !5810
  br label %23

23:                                               ; preds = %17, %21, %2
  %24 = phi i32 [ 0, %2 ], [ 1, %21 ], [ 1, %17 ], !dbg !5792
  call void @llvm.lifetime.end.p0i8(i64 6, i8* %4) #6, !dbg !5811
  ret i32 %24, !dbg !5811
}

declare !dbg !4426 dso_local arm_aapcscc i32 @request_threaded_irq(i32, i32 (i32, i8*)*, i32 (i32, i8*)*, i32, i8*, i8*) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc void @mag3110_init_client(%struct.i2c_client* %0) unnamed_addr #0 !dbg !5812 {
  call void @llvm.dbg.value(metadata %struct.i2c_client* %0, metadata !5814, metadata !DIExpression()), !dbg !5817
  call void @llvm.dbg.value(metadata i32 128, metadata !5815, metadata !DIExpression()), !dbg !5817
  %2 = call arm_aapcscc i32 @mag3110_write_reg(%struct.i2c_client* %0, i8 zeroext 17, i8 zeroext -128) #7, !dbg !5818
  call void @llvm.dbg.value(metadata i32 %2, metadata !5816, metadata !DIExpression()), !dbg !5817
  %3 = call arm_aapcscc i32 @mag3110_read_reg(%struct.i2c_client* %0, i8 zeroext 16) #7, !dbg !5819
  call void @llvm.dbg.value(metadata i32 %3, metadata !5815, metadata !DIExpression()), !dbg !5817
  call void @llvm.dbg.value(metadata i32 %3, metadata !5815, metadata !DIExpression()), !dbg !5817
  %4 = trunc i32 %3 to i8, !dbg !5820
  %5 = call arm_aapcscc i32 @mag3110_write_reg(%struct.i2c_client* %0, i8 zeroext 16, i8 zeroext %4) #7, !dbg !5821
  call void @llvm.dbg.value(metadata i32 %5, metadata !5816, metadata !DIExpression()), !dbg !5817
  ret void
}

declare !dbg !4512 dso_local arm_aapcscc i32 @of_property_read_variable_u32_array(%struct.device_node*, i8*, i32*, i32, i32) local_unnamed_addr #1

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.label(metadata) #2

declare dso_local arm_aapcscc void @__wake_up(%struct.wait_queue_head*, i32, i32, i8*) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc void @report_abs() unnamed_addr #0 !dbg !5822 {
  %1 = alloca i16, align 2
  %2 = alloca i16, align 2
  %3 = alloca i16, align 2
  %4 = bitcast i16* %1 to i8*, !dbg !5829
  call void @llvm.lifetime.start.p0i8(i64 2, i8* nonnull %4) #6, !dbg !5829
  %5 = bitcast i16* %2 to i8*, !dbg !5829
  call void @llvm.lifetime.start.p0i8(i64 2, i8* nonnull %5) #6, !dbg !5829
  %6 = bitcast i16* %3 to i8*, !dbg !5829
  call void @llvm.lifetime.start.p0i8(i64 2, i8* nonnull %6) #6, !dbg !5829
  call arm_aapcscc void @mutex_lock(%struct.mutex* nonnull @mag3110_lock) #5, !dbg !5830
  call void @llvm.dbg.value(metadata i16* %1, metadata !5825, metadata !DIExpression(DW_OP_deref)), !dbg !5831
  call void @llvm.dbg.value(metadata i16* %2, metadata !5826, metadata !DIExpression(DW_OP_deref)), !dbg !5831
  call void @llvm.dbg.value(metadata i16* %3, metadata !5827, metadata !DIExpression(DW_OP_deref)), !dbg !5831
  %7 = call arm_aapcscc i32 @mag3110_read_data(i16* nonnull %1, i16* nonnull %2, i16* nonnull %3) #7, !dbg !5832
  %8 = icmp eq i32 %7, 0, !dbg !5834
  br i1 %8, label %9, label %21, !dbg !5835

9:                                                ; preds = %0
  call void @llvm.dbg.value(metadata i16* %1, metadata !5825, metadata !DIExpression(DW_OP_deref)), !dbg !5831
  call void @llvm.dbg.value(metadata i16* %2, metadata !5826, metadata !DIExpression(DW_OP_deref)), !dbg !5831
  call void @llvm.dbg.value(metadata i16* %3, metadata !5827, metadata !DIExpression(DW_OP_deref)), !dbg !5831
  call arm_aapcscc void @mag3110_adjust_position(i16* nonnull %1, i16* nonnull %2, i16* nonnull %3) #7, !dbg !5836
  %10 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5837
  %11 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %10, i32 0, i32 1, !dbg !5838
  %12 = load %struct.input_polled_dev*, %struct.input_polled_dev** %11, align 4, !dbg !5838
  %13 = getelementptr inbounds %struct.input_polled_dev, %struct.input_polled_dev* %12, i32 0, i32 7, !dbg !5839
  %14 = load %struct.input_dev*, %struct.input_dev** %13, align 4, !dbg !5839
  call void @llvm.dbg.value(metadata %struct.input_dev* %14, metadata !5824, metadata !DIExpression()), !dbg !5831
  %15 = load i16, i16* %1, align 2, !dbg !5840
  call void @llvm.dbg.value(metadata i16 %15, metadata !5825, metadata !DIExpression()), !dbg !5831
  %16 = sext i16 %15 to i32, !dbg !5840
  call void @llvm.dbg.value(metadata %struct.input_dev* %14, metadata !5841, metadata !DIExpression()) #6, !dbg !5848
  call void @llvm.dbg.value(metadata i32 0, metadata !5846, metadata !DIExpression()) #6, !dbg !5848
  call void @llvm.dbg.value(metadata i32 %16, metadata !5847, metadata !DIExpression()) #6, !dbg !5848
  call arm_aapcscc void @input_event(%struct.input_dev* %14, i32 3, i32 0, i32 %16) #5, !dbg !5850
  %17 = load i16, i16* %2, align 2, !dbg !5851
  call void @llvm.dbg.value(metadata i16 %17, metadata !5826, metadata !DIExpression()), !dbg !5831
  %18 = sext i16 %17 to i32, !dbg !5851
  call void @llvm.dbg.value(metadata %struct.input_dev* %14, metadata !5841, metadata !DIExpression()) #6, !dbg !5852
  call void @llvm.dbg.value(metadata i32 1, metadata !5846, metadata !DIExpression()) #6, !dbg !5852
  call void @llvm.dbg.value(metadata i32 %18, metadata !5847, metadata !DIExpression()) #6, !dbg !5852
  call arm_aapcscc void @input_event(%struct.input_dev* %14, i32 3, i32 1, i32 %18) #5, !dbg !5854
  %19 = load i16, i16* %3, align 2, !dbg !5855
  call void @llvm.dbg.value(metadata i16 %19, metadata !5827, metadata !DIExpression()), !dbg !5831
  %20 = sext i16 %19 to i32, !dbg !5855
  call void @llvm.dbg.value(metadata %struct.input_dev* %14, metadata !5841, metadata !DIExpression()) #6, !dbg !5856
  call void @llvm.dbg.value(metadata i32 2, metadata !5846, metadata !DIExpression()) #6, !dbg !5856
  call void @llvm.dbg.value(metadata i32 %20, metadata !5847, metadata !DIExpression()) #6, !dbg !5856
  call arm_aapcscc void @input_event(%struct.input_dev* %14, i32 3, i32 2, i32 %20) #5, !dbg !5858
  call void @llvm.dbg.value(metadata %struct.input_dev* %14, metadata !5859, metadata !DIExpression()) #6, !dbg !5862
  call arm_aapcscc void @input_event(%struct.input_dev* %14, i32 0, i32 0, i32 0) #5, !dbg !5864
  br label %21, !dbg !5865

21:                                               ; preds = %0, %9
  call void @llvm.dbg.label(metadata !5828), !dbg !5866
  call arm_aapcscc void @mutex_unlock(%struct.mutex* nonnull @mag3110_lock) #5, !dbg !5867
  call void @llvm.lifetime.end.p0i8(i64 2, i8* nonnull %6) #6, !dbg !5868
  call void @llvm.lifetime.end.p0i8(i64 2, i8* nonnull %5) #6, !dbg !5868
  call void @llvm.lifetime.end.p0i8(i64 2, i8* nonnull %4) #6, !dbg !5868
  ret void, !dbg !5868
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @mag3110_read_data(i16* nocapture %0, i16* nocapture %1, i16* nocapture %2) unnamed_addr #0 !dbg !5869 {
  %4 = alloca [6 x i8], align 1
  %5 = alloca %struct.wait_queue_entry, align 4
  call void @llvm.dbg.value(metadata i16* %0, metadata !5874, metadata !DIExpression()), !dbg !5898
  call void @llvm.dbg.value(metadata i16* %1, metadata !5875, metadata !DIExpression()), !dbg !5898
  call void @llvm.dbg.value(metadata i16* %2, metadata !5876, metadata !DIExpression()), !dbg !5898
  %6 = getelementptr inbounds [6 x i8], [6 x i8]* %4, i32 0, i32 0, !dbg !5899
  call void @llvm.lifetime.start.p0i8(i64 6, i8* %6) #6, !dbg !5899
  call void @llvm.dbg.declare(metadata [6 x i8]* %4, metadata !5878, metadata !DIExpression()), !dbg !5900
  call void @llvm.dbg.value(metadata i32 3, metadata !5879, metadata !DIExpression()), !dbg !5898
  %7 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5901
  %8 = icmp eq %struct.mag3110_data* %7, null, !dbg !5901
  br i1 %8, label %95, label %9, !dbg !5903

9:                                                ; preds = %3
  %10 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %7, i32 0, i32 6, !dbg !5904
  %11 = load i32, i32* %10, align 4, !dbg !5904
  %12 = icmp eq i32 %11, 0, !dbg !5905
  br i1 %12, label %95, label %13, !dbg !5906

13:                                               ; preds = %9
  call void @llvm.dbg.value(metadata %struct.mag3110_data* %7, metadata !5877, metadata !DIExpression()), !dbg !5898
  %14 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %7, i32 0, i32 8, !dbg !5907
  %15 = load i32, i32* %14, align 4, !dbg !5907
  %16 = icmp eq i32 %15, 0, !dbg !5908
  br i1 %16, label %47, label %17, !dbg !5909

17:                                               ; preds = %13
  call void @llvm.dbg.value(metadata i32 100, metadata !5881, metadata !DIExpression()), !dbg !5910
  %18 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %7, i32 0, i32 4, !dbg !5911
  call void @llvm.dbg.value(metadata i8 undef, metadata !5884, metadata !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !5912
  %19 = load i8, i8* %18, align 4, !dbg !5911, !range !5913
  call void @llvm.dbg.value(metadata i8 %19, metadata !5884, metadata !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_stack_value)), !dbg !5912
  %20 = icmp eq i8 %19, 0, !dbg !5911
  call void @llvm.dbg.value(metadata i1 %20, metadata !5884, metadata !DIExpression()), !dbg !5912
  br i1 %20, label %21, label %44, !dbg !5914

21:                                               ; preds = %17
  %22 = bitcast %struct.wait_queue_entry* %5 to i8*, !dbg !5915
  call void @llvm.lifetime.start.p0i8(i64 20, i8* nonnull %22) #6, !dbg !5915
  call void @llvm.dbg.declare(metadata %struct.wait_queue_entry* %5, metadata !5887, metadata !DIExpression()), !dbg !5915
  call void @llvm.dbg.value(metadata i32 100, metadata !5889, metadata !DIExpression()), !dbg !5916
  call arm_aapcscc void @init_wait_entry(%struct.wait_queue_entry* nonnull %5, i32 0) #5, !dbg !5915
  %23 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %7, i32 0, i32 3, !dbg !5917
  br label %24, !dbg !5915

24:                                               ; preds = %39, %21
  %25 = phi i32 [ 100, %21 ], [ %40, %39 ], !dbg !5915
  call void @llvm.dbg.value(metadata i32 %25, metadata !5889, metadata !DIExpression()), !dbg !5916
  %26 = call arm_aapcscc i32 @prepare_to_wait_event(%struct.wait_queue_head* %23, %struct.wait_queue_entry* nonnull %5, i32 1) #5, !dbg !5918
  call void @llvm.dbg.value(metadata i32 %26, metadata !5890, metadata !DIExpression()), !dbg !5917
  %27 = load i8, i8* %18, align 4, !dbg !5919, !range !5913
  %28 = icmp ne i8 %27, 0, !dbg !5919
  call void @llvm.dbg.value(metadata i1 %28, metadata !5894, metadata !DIExpression()), !dbg !5920
  %29 = xor i1 %28, true, !dbg !5921
  %30 = icmp ne i32 %25, 0, !dbg !5921
  %31 = or i1 %30, %29, !dbg !5921
  %32 = select i1 %31, i32 %25, i32 1, !dbg !5921
  call void @llvm.dbg.value(metadata i32 %32, metadata !5889, metadata !DIExpression()), !dbg !5916
  %33 = icmp eq i32 %32, 0, !dbg !5919
  %34 = or i1 %28, %33, !dbg !5919
  br i1 %34, label %39, label %35, !dbg !5918

35:                                               ; preds = %24
  %36 = icmp eq i32 %26, 0, !dbg !5923
  br i1 %36, label %37, label %39, !dbg !5918

37:                                               ; preds = %35
  %38 = call arm_aapcscc i32 @schedule_timeout(i32 %32) #5, !dbg !5918
  call void @llvm.dbg.value(metadata i32 %38, metadata !5889, metadata !DIExpression()), !dbg !5916
  br label %39, !dbg !5925

39:                                               ; preds = %35, %24, %37
  %40 = phi i32 [ %38, %37 ], [ %32, %24 ], [ %26, %35 ], !dbg !5916
  %41 = phi i32 [ 0, %37 ], [ 6, %24 ], [ 8, %35 ]
  call void @llvm.dbg.value(metadata i32 %40, metadata !5889, metadata !DIExpression()), !dbg !5916
  switch i32 %41, label %97 [
    i32 0, label %24
    i32 6, label %42
    i32 8, label %43
  ], !llvm.loop !5926

42:                                               ; preds = %39
  call void @llvm.dbg.value(metadata i32 %40, metadata !5889, metadata !DIExpression()), !dbg !5916
  call void @llvm.dbg.value(metadata i32 %40, metadata !5889, metadata !DIExpression()), !dbg !5916
  call void @llvm.dbg.value(metadata i32 %40, metadata !5889, metadata !DIExpression()), !dbg !5916
  call void @llvm.dbg.value(metadata i32 %40, metadata !5889, metadata !DIExpression()), !dbg !5916
  call arm_aapcscc void @finish_wait(%struct.wait_queue_head* %23, %struct.wait_queue_entry* nonnull %5) #5, !dbg !5915
  br label %43, !dbg !5915

43:                                               ; preds = %39, %42
  call void @llvm.dbg.label(metadata !5897), !dbg !5915
  call void @llvm.lifetime.end.p0i8(i64 20, i8* nonnull %22) #6, !dbg !5928
  call void @llvm.dbg.value(metadata i32 %40, metadata !5881, metadata !DIExpression()), !dbg !5910
  br label %44, !dbg !5928

44:                                               ; preds = %17, %43
  %45 = phi i32 [ 100, %17 ], [ %40, %43 ], !dbg !5910
  call void @llvm.dbg.value(metadata i32 %45, metadata !5881, metadata !DIExpression()), !dbg !5910
  %46 = icmp eq i32 %45, 0, !dbg !5929
  br i1 %46, label %95, label %47, !dbg !5930

47:                                               ; preds = %44, %13
  %48 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %7, i32 0, i32 0, !dbg !5931
  br label %49, !dbg !5933

49:                                               ; preds = %49, %47
  %50 = phi i32 [ 3, %47 ], [ %53, %49 ], !dbg !5898
  call void @llvm.dbg.value(metadata i32 %50, metadata !5879, metadata !DIExpression()), !dbg !5898
  call arm_aapcscc void @msleep(i32 1) #5, !dbg !5934
  %51 = load %struct.i2c_client*, %struct.i2c_client** %48, align 4, !dbg !5935
  %52 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %51, i8 zeroext 0) #5, !dbg !5936
  call void @llvm.dbg.value(metadata i32 %52, metadata !5880, metadata !DIExpression()), !dbg !5898
  %53 = add nsw i32 %50, -1, !dbg !5937
  call void @llvm.dbg.value(metadata i32 %53, metadata !5879, metadata !DIExpression()), !dbg !5898
  %54 = and i32 %52, 8, !dbg !5938
  %55 = icmp eq i32 %54, 0, !dbg !5938
  %56 = icmp ne i32 %53, 0, !dbg !5939
  %57 = and i1 %56, %55, !dbg !5939
  br i1 %57, label %49, label %58, !dbg !5940, !llvm.loop !5941

58:                                               ; preds = %49
  %59 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %7, i32 0, i32 0, !dbg !5935
  %60 = icmp eq i32 %53, 0, !dbg !5943
  br i1 %60, label %95, label %61, !dbg !5945

61:                                               ; preds = %58
  %62 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %7, i32 0, i32 4, !dbg !5946
  store i8 0, i8* %62, align 4, !dbg !5947
  br label %63, !dbg !5948

63:                                               ; preds = %67, %61
  %64 = load %struct.i2c_client*, %struct.i2c_client** %59, align 4, !dbg !5949
  %65 = call arm_aapcscc i32 @i2c_smbus_read_byte_data(%struct.i2c_client* %64, i8 zeroext 0) #5, !dbg !5950
  %66 = icmp eq i32 %65, 0, !dbg !5948
  br i1 %66, label %71, label %67, !dbg !5948

67:                                               ; preds = %63
  %68 = load %struct.i2c_client*, %struct.i2c_client** %59, align 4, !dbg !5951
  %69 = call arm_aapcscc i32 @mag3110_read_block_data(%struct.i2c_client* %68, i8* %6) #7, !dbg !5954
  %70 = icmp slt i32 %69, 0, !dbg !5955
  br i1 %70, label %95, label %63, !dbg !5956, !llvm.loop !5957

71:                                               ; preds = %63
  %72 = load i8, i8* %6, align 1, !dbg !5959
  %73 = zext i8 %72 to i16, !dbg !5959
  %74 = shl nuw i16 %73, 8, !dbg !5960
  %75 = getelementptr inbounds [6 x i8], [6 x i8]* %4, i32 0, i32 1, !dbg !5961
  %76 = load i8, i8* %75, align 1, !dbg !5961
  %77 = zext i8 %76 to i16, !dbg !5961
  %78 = or i16 %74, %77, !dbg !5962
  store i16 %78, i16* %0, align 2, !dbg !5963
  %79 = getelementptr inbounds [6 x i8], [6 x i8]* %4, i32 0, i32 2, !dbg !5964
  %80 = load i8, i8* %79, align 1, !dbg !5964
  %81 = zext i8 %80 to i16, !dbg !5964
  %82 = shl nuw i16 %81, 8, !dbg !5965
  %83 = getelementptr inbounds [6 x i8], [6 x i8]* %4, i32 0, i32 3, !dbg !5966
  %84 = load i8, i8* %83, align 1, !dbg !5966
  %85 = zext i8 %84 to i16, !dbg !5966
  %86 = or i16 %82, %85, !dbg !5967
  store i16 %86, i16* %1, align 2, !dbg !5968
  %87 = getelementptr inbounds [6 x i8], [6 x i8]* %4, i32 0, i32 4, !dbg !5969
  %88 = load i8, i8* %87, align 1, !dbg !5969
  %89 = zext i8 %88 to i16, !dbg !5969
  %90 = shl nuw i16 %89, 8, !dbg !5970
  %91 = getelementptr inbounds [6 x i8], [6 x i8]* %4, i32 0, i32 5, !dbg !5971
  %92 = load i8, i8* %91, align 1, !dbg !5971
  %93 = zext i8 %92 to i16, !dbg !5971
  %94 = or i16 %90, %93, !dbg !5972
  store i16 %94, i16* %2, align 2, !dbg !5973
  call arm_aapcscc void @hex_dump(i8* %6) #7, !dbg !5974
  br label %95, !dbg !5975

95:                                               ; preds = %67, %58, %44, %9, %3, %71
  %96 = phi i32 [ 0, %71 ], [ -22, %3 ], [ -22, %9 ], [ -62, %44 ], [ -22, %58 ], [ -1, %67 ], !dbg !5898
  call void @llvm.lifetime.end.p0i8(i64 6, i8* %6) #6, !dbg !5976
  ret i32 %96, !dbg !5976

97:                                               ; preds = %39
  unreachable
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc void @mag3110_adjust_position(i16* nocapture %0, i16* nocapture %1, i16* nocapture %2) unnamed_addr #0 !dbg !5977 {
  %4 = alloca [3 x i16], align 2
  %5 = alloca [3 x i16], align 2
  %6 = bitcast [3 x i16]* %5 to i8*
  call void @llvm.dbg.value(metadata i16* %0, metadata !5979, metadata !DIExpression()), !dbg !5988
  call void @llvm.dbg.value(metadata i16* %1, metadata !5980, metadata !DIExpression()), !dbg !5988
  call void @llvm.dbg.value(metadata i16* %2, metadata !5981, metadata !DIExpression()), !dbg !5988
  %7 = bitcast [3 x i16]* %4 to i8*, !dbg !5989
  call void @llvm.lifetime.start.p0i8(i64 6, i8* nonnull %7) #6, !dbg !5989
  call void @llvm.dbg.declare(metadata [3 x i16]* %4, metadata !5982, metadata !DIExpression()), !dbg !5990
  call void @llvm.lifetime.start.p0i8(i64 6, i8* nonnull %6) #6, !dbg !5989
  call void @llvm.dbg.declare(metadata [3 x i16]* %5, metadata !5984, metadata !DIExpression()), !dbg !5991
  %8 = load %struct.mag3110_data*, %struct.mag3110_data** @mag3110_pdata, align 4, !dbg !5992
  %9 = getelementptr inbounds %struct.mag3110_data, %struct.mag3110_data* %8, i32 0, i32 7, !dbg !5993
  %10 = load i32, i32* %9, align 4, !dbg !5993
  call void @llvm.dbg.value(metadata i32 %10, metadata !5987, metadata !DIExpression()), !dbg !5988
  %11 = icmp ugt i32 %10, 7, !dbg !5994
  %12 = select i1 %11, i32 0, i32 %10, !dbg !5994
  call void @llvm.dbg.value(metadata i32 %12, metadata !5987, metadata !DIExpression()), !dbg !5988
  %13 = load i16, i16* %0, align 2, !dbg !5996
  %14 = getelementptr inbounds [3 x i16], [3 x i16]* %4, i32 0, i32 0, !dbg !5997
  store i16 %13, i16* %14, align 2, !dbg !5998
  %15 = load i16, i16* %1, align 2, !dbg !5999
  %16 = getelementptr inbounds [3 x i16], [3 x i16]* %4, i32 0, i32 1, !dbg !6000
  store i16 %15, i16* %16, align 2, !dbg !6001
  %17 = load i16, i16* %2, align 2, !dbg !6002
  %18 = getelementptr inbounds [3 x i16], [3 x i16]* %4, i32 0, i32 2, !dbg !6003
  store i16 %17, i16* %18, align 2, !dbg !6004
  call void @llvm.dbg.value(metadata i32 0, metadata !5985, metadata !DIExpression()), !dbg !5988
  br label %19, !dbg !6005

19:                                               ; preds = %33, %3
  %20 = phi i32 [ 0, %3 ], [ %34, %33 ]
  call void @llvm.dbg.value(metadata i32 %20, metadata !5985, metadata !DIExpression()), !dbg !5988
  %21 = getelementptr [3 x i16], [3 x i16]* %5, i32 0, i32 %20, !dbg !6007
  store i16 0, i16* %21, align 2, !dbg !6010
  call void @llvm.dbg.value(metadata i32 0, metadata !5986, metadata !DIExpression()), !dbg !5988
  br label %22, !dbg !6011

22:                                               ; preds = %22, %19
  %23 = phi i16 [ 0, %19 ], [ %30, %22 ], !dbg !5988
  %24 = phi i32 [ 0, %19 ], [ %31, %22 ]
  call void @llvm.dbg.value(metadata i32 %24, metadata !5986, metadata !DIExpression()), !dbg !5988
  %25 = getelementptr [3 x i16], [3 x i16]* %4, i32 0, i32 %24, !dbg !6013
  %26 = load i16, i16* %25, align 2, !dbg !6013
  %27 = getelementptr [8 x [3 x [3 x i16]]], [8 x [3 x [3 x i16]]]* @MAGHAL, i32 0, i32 %12, i32 %20, i32 %24, !dbg !6015
  %28 = load i16, i16* %27, align 2, !dbg !6015
  %29 = mul i16 %28, %26, !dbg !6016
  %30 = add i16 %29, %23, !dbg !6017
  %31 = add nuw nsw i32 %24, 1, !dbg !6018
  call void @llvm.dbg.value(metadata i32 %31, metadata !5986, metadata !DIExpression()), !dbg !5988
  %32 = icmp eq i32 %31, 3, !dbg !6019
  br i1 %32, label %33, label %22, !dbg !6011, !llvm.loop !6020

33:                                               ; preds = %22
  store i16 %30, i16* %21, align 2, !dbg !6017
  %34 = add nuw nsw i32 %20, 1, !dbg !6022
  call void @llvm.dbg.value(metadata i32 %34, metadata !5985, metadata !DIExpression()), !dbg !5988
  %35 = icmp eq i32 %34, 3, !dbg !6023
  br i1 %35, label %36, label %19, !dbg !6005, !llvm.loop !6024

36:                                               ; preds = %33
  %37 = getelementptr inbounds [3 x i16], [3 x i16]* %5, i32 0, i32 0, !dbg !6026
  %38 = load i16, i16* %37, align 2, !dbg !6026
  store i16 %38, i16* %0, align 2, !dbg !6027
  %39 = getelementptr inbounds [3 x i16], [3 x i16]* %5, i32 0, i32 1, !dbg !6028
  %40 = load i16, i16* %39, align 2, !dbg !6028
  store i16 %40, i16* %1, align 2, !dbg !6029
  %41 = getelementptr inbounds [3 x i16], [3 x i16]* %5, i32 0, i32 2, !dbg !6030
  %42 = load i16, i16* %41, align 2, !dbg !6030
  store i16 %42, i16* %2, align 2, !dbg !6031
  call void @llvm.lifetime.end.p0i8(i64 6, i8* nonnull %6) #6, !dbg !6032
  call void @llvm.lifetime.end.p0i8(i64 6, i8* nonnull %7) #6, !dbg !6032
  ret void
}

declare !dbg !4498 dso_local arm_aapcscc void @input_event(%struct.input_dev*, i32, i32, i32) local_unnamed_addr #1

declare !dbg !4462 dso_local arm_aapcscc void @init_wait_entry(%struct.wait_queue_entry*, i32) local_unnamed_addr #1

declare !dbg !4476 dso_local arm_aapcscc i32 @prepare_to_wait_event(%struct.wait_queue_head*, %struct.wait_queue_entry*, i32) local_unnamed_addr #1

declare !dbg !4480 dso_local arm_aapcscc i32 @schedule_timeout(i32) local_unnamed_addr #1

declare !dbg !4483 dso_local arm_aapcscc void @finish_wait(%struct.wait_queue_head*, %struct.wait_queue_entry*) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc void @hex_dump(i8* nocapture readonly %0) unnamed_addr #0 !dbg !6033 {
  call void @llvm.dbg.value(metadata i8* %0, metadata !6040, metadata !DIExpression()), !dbg !6043
  call void @llvm.dbg.value(metadata i32 6, metadata !6041, metadata !DIExpression()), !dbg !6043
  call void @llvm.dbg.value(metadata i32 0, metadata !6042, metadata !DIExpression()), !dbg !6043
  br label %2, !dbg !6044

2:                                                ; preds = %2, %1
  %3 = phi i32 [ 0, %1 ], [ %8, %2 ]
  call void @llvm.dbg.value(metadata i32 %3, metadata !6042, metadata !DIExpression()), !dbg !6043
  %4 = getelementptr i8, i8* %0, i32 %3, !dbg !6046
  %5 = load i8, i8* %4, align 1, !dbg !6046
  %6 = zext i8 %5 to i32, !dbg !6046
  %7 = call arm_aapcscc i32 (i8*, ...) @printk(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str.17, i32 0, i32 0), i32 %6) #5, !dbg !6049
  %8 = add nuw nsw i32 %3, 1, !dbg !6050
  call void @llvm.dbg.value(metadata i32 %8, metadata !6042, metadata !DIExpression()), !dbg !6043
  %9 = icmp eq i32 %8, 6, !dbg !6051
  br i1 %9, label %10, label %2, !dbg !6044, !llvm.loop !6052

10:                                               ; preds = %2
  %11 = call arm_aapcscc i32 (i8*, ...) @printk(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str.18, i32 0, i32 0)) #5, !dbg !6054
  ret void, !dbg !6055
}

declare !dbg !4494 dso_local arm_aapcscc i32 @printk(i8*, ...) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local arm_aapcscc void @cleanup_module() #0 section ".exit.text" !dbg !6056 {
  call arm_aapcscc void @i2c_del_driver(%struct.i2c_driver* nonnull @mag3110_driver) #5, !dbg !6057
  ret void, !dbg !6058
}

declare !dbg !4518 dso_local arm_aapcscc void @i2c_del_driver(%struct.i2c_driver*) local_unnamed_addr #1

attributes #0 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-builtin-bcmp" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "null-pointer-is-valid"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+soft-float,-crypto,-d32,-dotprod,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fp64,-fpregs,-fullfp16,-mve,-mve.fp,-neon,-thumb-mode,-vfp2,-vfp2sp,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" "unsafe-fp-math"="false" "use-soft-float"="true" }
attributes #1 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-builtin-bcmp" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "null-pointer-is-valid"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+soft-float,-crypto,-d32,-dotprod,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fp64,-fpregs,-fullfp16,-mve,-mve.fp,-neon,-thumb-mode,-vfp2,-vfp2sp,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" "unsafe-fp-math"="false" "use-soft-float"="true" }
attributes #2 = { nounwind readnone speculatable willreturn }
attributes #3 = { argmemonly nounwind willreturn }
attributes #4 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-builtin-bcmp" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "null-pointer-is-valid"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+soft-float,-crypto,-d32,-dotprod,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fp64,-fpregs,-fullfp16,-mve,-mve.fp,-neon,-thumb-mode,-vfp2,-vfp2sp,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" "unsafe-fp-math"="false" "use-soft-float"="true" }
attributes #5 = { nounwind "no-builtin-bcmp" }
attributes #6 = { nounwind }
attributes #7 = { "no-builtin-bcmp" }

!llvm.dbg.cu = !{!2, !4612}
!llvm.ident = !{!5155, !5155}
!llvm.module.flags = !{!5156, !5157, !5158, !5159}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_author8", scope: !2, file: !128, line: 666, type: !4607, isLocal: true, isDefinition: true, align: 8)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "clang version 10.0.1 ", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !177, globals: !4521, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/home/swb/pdg/arm_drivers/mxc_mag3110.c", directory: "/home/swb/ldr-linux")
!4 = !{!5, !13, !19, !25, !30, !35, !44, !51, !57, !65, !71, !77, !85, !91, !101, !108, !116, !122, !127, !147, !151, !156}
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
!127 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !128, line: 51, baseType: !7, size: 32, elements: !129)
!128 = !DIFile(filename: "pdg/arm_drivers/mxc_mag3110.c", directory: "/home/swb")
!129 = !{!130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146}
!130 = !DIEnumerator(name: "MAG3110_DR_STATUS", value: 0, isUnsigned: true)
!131 = !DIEnumerator(name: "MAG3110_OUT_X_MSB", value: 1, isUnsigned: true)
!132 = !DIEnumerator(name: "MAG3110_OUT_X_LSB", value: 2, isUnsigned: true)
!133 = !DIEnumerator(name: "MAG3110_OUT_Y_MSB", value: 3, isUnsigned: true)
!134 = !DIEnumerator(name: "MAG3110_OUT_Y_LSB", value: 4, isUnsigned: true)
!135 = !DIEnumerator(name: "MAG3110_OUT_Z_MSB", value: 5, isUnsigned: true)
!136 = !DIEnumerator(name: "MAG3110_OUT_Z_LSB", value: 6, isUnsigned: true)
!137 = !DIEnumerator(name: "MAG3110_WHO_AM_I", value: 7, isUnsigned: true)
!138 = !DIEnumerator(name: "MAG3110_OFF_X_MSB", value: 8, isUnsigned: true)
!139 = !DIEnumerator(name: "MAG3110_OFF_X_LSB", value: 9, isUnsigned: true)
!140 = !DIEnumerator(name: "MAG3110_OFF_Y_MSB", value: 10, isUnsigned: true)
!141 = !DIEnumerator(name: "MAG3110_OFF_Y_LSB", value: 11, isUnsigned: true)
!142 = !DIEnumerator(name: "MAG3110_OFF_Z_MSB", value: 12, isUnsigned: true)
!143 = !DIEnumerator(name: "MAG3110_OFF_Z_LSB", value: 13, isUnsigned: true)
!144 = !DIEnumerator(name: "MAG3110_DIE_TEMP", value: 14, isUnsigned: true)
!145 = !DIEnumerator(name: "MAG3110_CTRL_REG1", value: 16, isUnsigned: true)
!146 = !DIEnumerator(name: "MAG3110_CTRL_REG2", value: 17, isUnsigned: true)
!147 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !128, line: 74, baseType: !7, size: 32, elements: !148)
!148 = !{!149, !150}
!149 = !DIEnumerator(name: "MAG_STANDBY", value: 0, isUnsigned: true)
!150 = !DIEnumerator(name: "MAG_ACTIVED", value: 1, isUnsigned: true)
!151 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !152, line: 10, baseType: !7, size: 32, elements: !153)
!152 = !DIFile(filename: "./include/linux/stddef.h", directory: "/home/swb/ldr-linux")
!153 = !{!154, !155}
!154 = !DIEnumerator(name: "false", value: 0, isUnsigned: true)
!155 = !DIEnumerator(name: "true", value: 1, isUnsigned: true)
!156 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !109, line: 216, baseType: !7, size: 32, elements: !157)
!157 = !{!158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176}
!158 = !DIEnumerator(name: "IRQD_TRIGGER_MASK", value: 15, isUnsigned: true)
!159 = !DIEnumerator(name: "IRQD_SETAFFINITY_PENDING", value: 256, isUnsigned: true)
!160 = !DIEnumerator(name: "IRQD_ACTIVATED", value: 512, isUnsigned: true)
!161 = !DIEnumerator(name: "IRQD_NO_BALANCING", value: 1024, isUnsigned: true)
!162 = !DIEnumerator(name: "IRQD_PER_CPU", value: 2048, isUnsigned: true)
!163 = !DIEnumerator(name: "IRQD_AFFINITY_SET", value: 4096, isUnsigned: true)
!164 = !DIEnumerator(name: "IRQD_LEVEL", value: 8192, isUnsigned: true)
!165 = !DIEnumerator(name: "IRQD_WAKEUP_STATE", value: 16384, isUnsigned: true)
!166 = !DIEnumerator(name: "IRQD_MOVE_PCNTXT", value: 32768, isUnsigned: true)
!167 = !DIEnumerator(name: "IRQD_IRQ_DISABLED", value: 65536, isUnsigned: true)
!168 = !DIEnumerator(name: "IRQD_IRQ_MASKED", value: 131072, isUnsigned: true)
!169 = !DIEnumerator(name: "IRQD_IRQ_INPROGRESS", value: 262144, isUnsigned: true)
!170 = !DIEnumerator(name: "IRQD_WAKEUP_ARMED", value: 524288, isUnsigned: true)
!171 = !DIEnumerator(name: "IRQD_FORWARDED_TO_VCPU", value: 1048576, isUnsigned: true)
!172 = !DIEnumerator(name: "IRQD_AFFINITY_MANAGED", value: 2097152, isUnsigned: true)
!173 = !DIEnumerator(name: "IRQD_IRQ_STARTED", value: 4194304, isUnsigned: true)
!174 = !DIEnumerator(name: "IRQD_MANAGED_SHUTDOWN", value: 8388608, isUnsigned: true)
!175 = !DIEnumerator(name: "IRQD_SINGLE_TARGET", value: 16777216, isUnsigned: true)
!176 = !DIEnumerator(name: "IRQD_DEFAULT_TRIGGER_SET", value: 33554432, isUnsigned: true)
!177 = !{!178, !4095, !4101, !4104, !338, !3061, !4109, !409, !4110, !4114, !4117, !4417, !4420, !4423, !4426, !181, !4432, !4435, !4436, !4437, !4438, !4441, !377, !4446, !4451, !4454, !679, !4457, !4461, !4462, !4476, !4480, !4483, !4486, !4490, !4494, !4498, !4501, !4506, !4509, !4512, !4515, !3980, !4518}
!178 = !DISubprogram(name: "i2c_register_driver", scope: !123, file: !123, line: 712, type: !179, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!179 = !DISubroutineType(types: !180)
!180 = !{!181, !182, !3053}
!181 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!182 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !183, size: 32)
!183 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module", file: !6, line: 328, size: 4096, align: 512, elements: !184)
!184 = !{!185, !186, !193, !198, !2866, !2892, !2893, !2894, !2895, !2903, !2907, !2908, !2909, !2960, !2961, !2962, !2963, !2964, !2965, !2966, !2967, !2968, !2969, !2972, !2976, !2994, !2995, !3005, !3006, !3007, !3008, !3015, !3036, !3037, !3040, !3043, !3044, !3045, !3046, !3047, !3048, !3052}
!185 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !183, file: !6, line: 329, baseType: !5, size: 32)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !183, file: !6, line: 332, baseType: !187, size: 64, offset: 32)
!187 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_head", file: !188, line: 185, size: 64, elements: !189)
!188 = !DIFile(filename: "./include/linux/types.h", directory: "/home/swb/ldr-linux")
!189 = !{!190, !192}
!190 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !187, file: !188, line: 186, baseType: !191, size: 32)
!191 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 32)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !187, file: !188, line: 186, baseType: !191, size: 32, offset: 32)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !183, file: !6, line: 335, baseType: !194, size: 480, offset: 96)
!194 = !DICompositeType(tag: DW_TAG_array_type, baseType: !195, size: 480, elements: !196)
!195 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!196 = !{!197}
!197 = !DISubrange(count: 60)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "mkobj", scope: !183, file: !6, line: 338, baseType: !199, size: 416, offset: 576)
!199 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_kobject", file: !6, line: 42, size: 416, elements: !200)
!200 = !{!201, !2860, !2861, !2862, !2865}
!201 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !199, file: !6, line: 43, baseType: !202, size: 288)
!202 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobject", file: !203, line: 65, size: 288, elements: !204)
!203 = !DIFile(filename: "./include/linux/kobject.h", directory: "/home/swb/ldr-linux")
!204 = !{!205, !208, !209, !211, !284, !359, !2850, !2855, !2856, !2857, !2858, !2859}
!205 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !202, file: !203, line: 66, baseType: !206, size: 32)
!206 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !207, size: 32)
!207 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !195)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !202, file: !203, line: 67, baseType: !187, size: 64, offset: 32)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !202, file: !203, line: 68, baseType: !210, size: 32, offset: 96)
!210 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !202, size: 32)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "kset", scope: !202, file: !203, line: 69, baseType: !212, size: 32, offset: 128)
!212 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !213, size: 32)
!213 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kset", file: !203, line: 189, size: 416, elements: !214)
!214 = !{!215, !216, !245, !246}
!215 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !213, file: !203, line: 190, baseType: !187, size: 64)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "list_lock", scope: !213, file: !203, line: 191, baseType: !217, size: 32, offset: 64)
!217 = !DIDerivedType(tag: DW_TAG_typedef, name: "spinlock_t", file: !218, line: 76, baseType: !219)
!218 = !DIFile(filename: "./include/linux/spinlock_types.h", directory: "/home/swb/ldr-linux")
!219 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "spinlock", file: !218, line: 64, size: 32, elements: !220)
!220 = !{!221}
!221 = !DIDerivedType(tag: DW_TAG_member, scope: !219, file: !218, line: 65, baseType: !222, size: 32)
!222 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !219, file: !218, line: 65, size: 32, elements: !223)
!223 = !{!224}
!224 = !DIDerivedType(tag: DW_TAG_member, name: "rlock", scope: !222, file: !218, line: 66, baseType: !225, size: 32)
!225 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "raw_spinlock", file: !218, line: 20, size: 32, elements: !226)
!226 = !{!227}
!227 = !DIDerivedType(tag: DW_TAG_member, name: "raw_lock", scope: !225, file: !218, line: 21, baseType: !228, size: 32)
!228 = !DIDerivedType(tag: DW_TAG_typedef, name: "arch_spinlock_t", file: !229, line: 24, baseType: !230)
!229 = !DIFile(filename: "./arch/arm/include/asm/spinlock_types.h", directory: "/home/swb/ldr-linux")
!230 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !229, line: 11, size: 32, elements: !231)
!231 = !{!232}
!232 = !DIDerivedType(tag: DW_TAG_member, scope: !230, file: !229, line: 12, baseType: !233, size: 32)
!233 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !230, file: !229, line: 12, size: 32, elements: !234)
!234 = !{!235, !238}
!235 = !DIDerivedType(tag: DW_TAG_member, name: "slock", scope: !233, file: !229, line: 13, baseType: !236, size: 32)
!236 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !237, line: 23, baseType: !7)
!237 = !DIFile(filename: "./include/asm-generic/int-ll64.h", directory: "/home/swb/ldr-linux")
!238 = !DIDerivedType(tag: DW_TAG_member, name: "tickets", scope: !233, file: !229, line: 22, baseType: !239, size: 32)
!239 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__raw_tickets", file: !229, line: 14, size: 32, elements: !240)
!240 = !{!241, !244}
!241 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !239, file: !229, line: 19, baseType: !242, size: 16)
!242 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !237, line: 20, baseType: !243)
!243 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !239, file: !229, line: 20, baseType: !242, size: 16, offset: 16)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !213, file: !203, line: 192, baseType: !202, size: 288, offset: 96)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "uevent_ops", scope: !213, file: !203, line: 193, baseType: !247, size: 32, offset: 384)
!247 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !248, size: 32)
!248 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !249)
!249 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kset_uevent_ops", file: !203, line: 153, size: 96, elements: !250)
!250 = !{!251, !256, !261}
!251 = !DIDerivedType(tag: DW_TAG_member, name: "filter", scope: !249, file: !203, line: 154, baseType: !252, size: 32)
!252 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !253)
!253 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !254, size: 32)
!254 = !DISubroutineType(types: !255)
!255 = !{!181, !212, !210}
!256 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !249, file: !203, line: 155, baseType: !257, size: 32, offset: 32)
!257 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !258)
!258 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !259, size: 32)
!259 = !DISubroutineType(types: !260)
!260 = !{!206, !212, !210}
!261 = !DIDerivedType(tag: DW_TAG_member, name: "uevent", scope: !249, file: !203, line: 156, baseType: !262, size: 32, offset: 64)
!262 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !263)
!263 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !264, size: 32)
!264 = !DISubroutineType(types: !265)
!265 = !{!181, !212, !210, !266}
!266 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !267, size: 32)
!267 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_uevent_env", file: !203, line: 145, size: 17568, elements: !268)
!268 = !{!269, !274, !278, !279, !283}
!269 = !DIDerivedType(tag: DW_TAG_member, name: "argv", scope: !267, file: !203, line: 146, baseType: !270, size: 96)
!270 = !DICompositeType(tag: DW_TAG_array_type, baseType: !271, size: 96, elements: !272)
!271 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !195, size: 32)
!272 = !{!273}
!273 = !DISubrange(count: 3)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "envp", scope: !267, file: !203, line: 147, baseType: !275, size: 1024, offset: 96)
!275 = !DICompositeType(tag: DW_TAG_array_type, baseType: !271, size: 1024, elements: !276)
!276 = !{!277}
!277 = !DISubrange(count: 32)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "envp_idx", scope: !267, file: !203, line: 148, baseType: !181, size: 32, offset: 1120)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !267, file: !203, line: 149, baseType: !280, size: 16384, offset: 1152)
!280 = !DICompositeType(tag: DW_TAG_array_type, baseType: !195, size: 16384, elements: !281)
!281 = !{!282}
!282 = !DISubrange(count: 2048)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "buflen", scope: !267, file: !203, line: 150, baseType: !181, size: 32, offset: 17536)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "ktype", scope: !202, file: !203, line: 70, baseType: !285, size: 32, offset: 160)
!285 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !286, size: 32)
!286 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_type", file: !203, line: 137, size: 160, elements: !287)
!287 = !{!288, !292, !317, !319, !355}
!288 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !286, file: !203, line: 138, baseType: !289, size: 32)
!289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !290, size: 32)
!290 = !DISubroutineType(types: !291)
!291 = !{null, !210}
!292 = !DIDerivedType(tag: DW_TAG_member, name: "sysfs_ops", scope: !286, file: !203, line: 139, baseType: !293, size: 32, offset: 32)
!293 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !294, size: 32)
!294 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !295)
!295 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sysfs_ops", file: !296, line: 216, size: 64, elements: !297)
!296 = !DIFile(filename: "./include/linux/sysfs.h", directory: "/home/swb/ldr-linux")
!297 = !{!298, !311}
!298 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !295, file: !296, line: 217, baseType: !299, size: 32)
!299 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !300, size: 32)
!300 = !DISubroutineType(types: !301)
!301 = !{!302, !210, !305, !271}
!302 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !188, line: 60, baseType: !303)
!303 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_ssize_t", file: !304, line: 69, baseType: !181)
!304 = !DIFile(filename: "./include/uapi/asm-generic/posix_types.h", directory: "/home/swb/ldr-linux")
!305 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !306, size: 32)
!306 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "attribute", file: !296, line: 30, size: 64, elements: !307)
!307 = !{!308, !309}
!308 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !306, file: !296, line: 31, baseType: !206, size: 32)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !306, file: !296, line: 32, baseType: !310, size: 16, offset: 32)
!310 = !DIDerivedType(tag: DW_TAG_typedef, name: "umode_t", file: !188, line: 19, baseType: !243)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "store", scope: !295, file: !296, line: 218, baseType: !312, size: 32, offset: 32)
!312 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !313, size: 32)
!313 = !DISubroutineType(types: !314)
!314 = !{!302, !210, !305, !206, !315}
!315 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !188, line: 55, baseType: !316)
!316 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_size_t", file: !304, line: 68, baseType: !7)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "default_attrs", scope: !286, file: !203, line: 140, baseType: !318, size: 32, offset: 64)
!318 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !305, size: 32)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "child_ns_type", scope: !286, file: !203, line: 141, baseType: !320, size: 32, offset: 96)
!320 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !321, size: 32)
!321 = !DISubroutineType(types: !322)
!322 = !{!323, !210}
!323 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !324, size: 32)
!324 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !325)
!325 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_ns_type_operations", file: !14, line: 40, size: 192, elements: !326)
!326 = !{!327, !328, !334, !339, !347, !351}
!327 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !325, file: !14, line: 41, baseType: !13, size: 32)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "current_may_mount", scope: !325, file: !14, line: 42, baseType: !329, size: 32, offset: 32)
!329 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !330, size: 32)
!330 = !DISubroutineType(types: !331)
!331 = !{!332}
!332 = !DIDerivedType(tag: DW_TAG_typedef, name: "bool", file: !188, line: 30, baseType: !333)
!333 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "grab_current_ns", scope: !325, file: !14, line: 43, baseType: !335, size: 32, offset: 64)
!335 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !336, size: 32)
!336 = !DISubroutineType(types: !337)
!337 = !{!338}
!338 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "netlink_ns", scope: !325, file: !14, line: 44, baseType: !340, size: 32, offset: 96)
!340 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !341, size: 32)
!341 = !DISubroutineType(types: !342)
!342 = !{!343, !345}
!343 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !344, size: 32)
!344 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!345 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !346, size: 32)
!346 = !DICompositeType(tag: DW_TAG_structure_type, name: "sock", file: !14, line: 20, flags: DIFlagFwdDecl)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "initial_ns", scope: !325, file: !14, line: 45, baseType: !348, size: 32, offset: 128)
!348 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !349, size: 32)
!349 = !DISubroutineType(types: !350)
!350 = !{!343}
!351 = !DIDerivedType(tag: DW_TAG_member, name: "drop_ns", scope: !325, file: !14, line: 46, baseType: !352, size: 32, offset: 160)
!352 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !353, size: 32)
!353 = !DISubroutineType(types: !354)
!354 = !{null, !338}
!355 = !DIDerivedType(tag: DW_TAG_member, name: "namespace", scope: !286, file: !203, line: 142, baseType: !356, size: 32, offset: 128)
!356 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !357, size: 32)
!357 = !DISubroutineType(types: !358)
!358 = !{!343, !210}
!359 = !DIDerivedType(tag: DW_TAG_member, name: "sd", scope: !202, file: !203, line: 71, baseType: !360, size: 32, offset: 192)
!360 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !361, size: 32)
!361 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_node", file: !362, line: 128, size: 704, elements: !363)
!362 = !DIFile(filename: "./include/linux/kernfs.h", directory: "/home/swb/ldr-linux")
!363 = !{!364, !369, !370, !371, !372, !381, !382, !383, !2835, !2836, !2845, !2846, !2847}
!364 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !361, file: !362, line: 129, baseType: !365, size: 32)
!365 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_t", file: !188, line: 177, baseType: !366)
!366 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !188, line: 175, size: 32, elements: !367)
!367 = !{!368}
!368 = !DIDerivedType(tag: DW_TAG_member, name: "counter", scope: !366, file: !188, line: 176, baseType: !181, size: 32)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !361, file: !362, line: 130, baseType: !365, size: 32, offset: 32)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !361, file: !362, line: 140, baseType: !360, size: 32, offset: 64)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !361, file: !362, line: 141, baseType: !206, size: 32, offset: 96)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "rb", scope: !361, file: !362, line: 143, baseType: !373, size: 96, align: 32, offset: 128)
!373 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rb_node", file: !374, line: 36, size: 96, align: 32, elements: !375)
!374 = !DIFile(filename: "./include/linux/rbtree.h", directory: "/home/swb/ldr-linux")
!375 = !{!376, !378, !380}
!376 = !DIDerivedType(tag: DW_TAG_member, name: "__rb_parent_color", scope: !373, file: !374, line: 37, baseType: !377, size: 32)
!377 = !DIBasicType(name: "long unsigned int", size: 32, encoding: DW_ATE_unsigned)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "rb_right", scope: !373, file: !374, line: 38, baseType: !379, size: 32, offset: 32)
!379 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !373, size: 32)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "rb_left", scope: !373, file: !374, line: 39, baseType: !379, size: 32, offset: 64)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "ns", scope: !361, file: !362, line: 145, baseType: !343, size: 32, offset: 224)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "hash", scope: !361, file: !362, line: 146, baseType: !7, size: 32, offset: 256)
!383 = !DIDerivedType(tag: DW_TAG_member, scope: !361, file: !362, line: 147, baseType: !384, size: 192, offset: 320)
!384 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !361, file: !362, line: 147, size: 192, elements: !385)
!385 = !{!386, !2779, !2783}
!386 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !384, file: !362, line: 148, baseType: !387, size: 96)
!387 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_dir", file: !362, line: 81, size: 96, elements: !388)
!388 = !{!389, !390, !394}
!389 = !DIDerivedType(tag: DW_TAG_member, name: "subdirs", scope: !387, file: !362, line: 82, baseType: !377, size: 32)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !387, file: !362, line: 84, baseType: !391, size: 32, offset: 32)
!391 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rb_root", file: !374, line: 43, size: 32, elements: !392)
!392 = !{!393}
!393 = !DIDerivedType(tag: DW_TAG_member, name: "rb_node", scope: !391, file: !374, line: 44, baseType: !379, size: 32)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !387, file: !362, line: 90, baseType: !395, size: 32, offset: 64)
!395 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !396, size: 32)
!396 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_root", file: !362, line: 181, size: 384, elements: !397)
!397 = !{!398, !399, !400, !444, !445, !2777, !2778}
!398 = !DIDerivedType(tag: DW_TAG_member, name: "kn", scope: !396, file: !362, line: 183, baseType: !360, size: 32)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !396, file: !362, line: 184, baseType: !7, size: 32, offset: 32)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "ino_idr", scope: !396, file: !362, line: 187, baseType: !401, size: 96, offset: 64)
!401 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "idr", file: !402, line: 19, size: 96, elements: !403)
!402 = !DIFile(filename: "./include/linux/idr.h", directory: "/home/swb/ldr-linux")
!403 = !{!404, !443}
!404 = !DIDerivedType(tag: DW_TAG_member, name: "idr_rt", scope: !401, file: !402, line: 20, baseType: !405, size: 64)
!405 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "radix_tree_root", file: !406, line: 112, size: 64, elements: !407)
!406 = !DIFile(filename: "./include/linux/radix-tree.h", directory: "/home/swb/ldr-linux")
!407 = !{!408, !410}
!408 = !DIDerivedType(tag: DW_TAG_member, name: "gfp_mask", scope: !405, file: !406, line: 113, baseType: !409, size: 32)
!409 = !DIDerivedType(tag: DW_TAG_typedef, name: "gfp_t", file: !188, line: 158, baseType: !7)
!410 = !DIDerivedType(tag: DW_TAG_member, name: "rnode", scope: !405, file: !406, line: 114, baseType: !411, size: 32, offset: 32)
!411 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !412, size: 32)
!412 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "radix_tree_node", file: !406, line: 93, size: 2400, elements: !413)
!413 = !{!414, !416, !417, !418, !419, !420, !422, !435, !439}
!414 = !DIDerivedType(tag: DW_TAG_member, name: "shift", scope: !412, file: !406, line: 94, baseType: !415, size: 8)
!415 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!416 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !412, file: !406, line: 95, baseType: !415, size: 8, offset: 8)
!417 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !412, file: !406, line: 96, baseType: !415, size: 8, offset: 16)
!418 = !DIDerivedType(tag: DW_TAG_member, name: "exceptional", scope: !412, file: !406, line: 97, baseType: !415, size: 8, offset: 24)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !412, file: !406, line: 98, baseType: !411, size: 32, offset: 32)
!420 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !412, file: !406, line: 99, baseType: !421, size: 32, offset: 64)
!421 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !405, size: 32)
!422 = !DIDerivedType(tag: DW_TAG_member, scope: !412, file: !406, line: 100, baseType: !423, size: 64, offset: 96)
!423 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !412, file: !406, line: 100, size: 64, elements: !424)
!424 = !{!425, !426}
!425 = !DIDerivedType(tag: DW_TAG_member, name: "private_list", scope: !423, file: !406, line: 101, baseType: !187, size: 64)
!426 = !DIDerivedType(tag: DW_TAG_member, name: "callback_head", scope: !423, file: !406, line: 102, baseType: !427, size: 64, align: 32)
!427 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "callback_head", file: !188, line: 223, size: 64, align: 32, elements: !428)
!428 = !{!429, !431}
!429 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !427, file: !188, line: 224, baseType: !430, size: 32)
!430 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !427, size: 32)
!431 = !DIDerivedType(tag: DW_TAG_member, name: "func", scope: !427, file: !188, line: 225, baseType: !432, size: 32, offset: 32)
!432 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !433, size: 32)
!433 = !DISubroutineType(types: !434)
!434 = !{null, !430}
!435 = !DIDerivedType(tag: DW_TAG_member, name: "slots", scope: !412, file: !406, line: 104, baseType: !436, size: 2048, offset: 160)
!436 = !DICompositeType(tag: DW_TAG_array_type, baseType: !338, size: 2048, elements: !437)
!437 = !{!438}
!438 = !DISubrange(count: 64)
!439 = !DIDerivedType(tag: DW_TAG_member, name: "tags", scope: !412, file: !406, line: 105, baseType: !440, size: 192, offset: 2208)
!440 = !DICompositeType(tag: DW_TAG_array_type, baseType: !377, size: 192, elements: !441)
!441 = !{!273, !442}
!442 = !DISubrange(count: 2)
!443 = !DIDerivedType(tag: DW_TAG_member, name: "idr_next", scope: !401, file: !402, line: 21, baseType: !7, size: 32, offset: 64)
!444 = !DIDerivedType(tag: DW_TAG_member, name: "next_generation", scope: !396, file: !362, line: 188, baseType: !236, size: 32, offset: 160)
!445 = !DIDerivedType(tag: DW_TAG_member, name: "syscall_ops", scope: !396, file: !362, line: 189, baseType: !446, size: 32, offset: 192)
!446 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !447, size: 32)
!447 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_syscall_ops", file: !362, line: 168, size: 192, elements: !448)
!448 = !{!449, !454, !2761, !2765, !2769, !2773}
!449 = !DIDerivedType(tag: DW_TAG_member, name: "remount_fs", scope: !447, file: !362, line: 169, baseType: !450, size: 32)
!450 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !451, size: 32)
!451 = !DISubroutineType(types: !452)
!452 = !{!181, !395, !453, !271}
!453 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !181, size: 32)
!454 = !DIDerivedType(tag: DW_TAG_member, name: "show_options", scope: !447, file: !362, line: 170, baseType: !455, size: 32, offset: 32)
!455 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !456, size: 32)
!456 = !DISubroutineType(types: !457)
!457 = !{!181, !458, !395}
!458 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !459, size: 32)
!459 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seq_file", file: !460, line: 16, size: 704, elements: !461)
!460 = !DIFile(filename: "./include/linux/seq_file.h", directory: "/home/swb/ldr-linux")
!461 = !{!462, !463, !464, !465, !466, !467, !471, !472, !475, !489, !511, !512, !2760}
!462 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !459, file: !460, line: 17, baseType: !271, size: 32)
!463 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !459, file: !460, line: 18, baseType: !315, size: 32, offset: 32)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "from", scope: !459, file: !460, line: 19, baseType: !315, size: 32, offset: 64)
!465 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !459, file: !460, line: 20, baseType: !315, size: 32, offset: 96)
!466 = !DIDerivedType(tag: DW_TAG_member, name: "pad_until", scope: !459, file: !460, line: 21, baseType: !315, size: 32, offset: 128)
!467 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !459, file: !460, line: 22, baseType: !468, size: 64, offset: 192)
!468 = !DIDerivedType(tag: DW_TAG_typedef, name: "loff_t", file: !188, line: 46, baseType: !469)
!469 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_loff_t", file: !304, line: 88, baseType: !470)
!470 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!471 = !DIDerivedType(tag: DW_TAG_member, name: "read_pos", scope: !459, file: !460, line: 23, baseType: !468, size: 64, offset: 256)
!472 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !459, file: !460, line: 24, baseType: !473, size: 64, offset: 320)
!473 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !237, line: 26, baseType: !474)
!474 = !DIBasicType(name: "long long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!475 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !459, file: !460, line: 25, baseType: !476, size: 160, offset: 384)
!476 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mutex", file: !477, line: 54, size: 160, elements: !478)
!477 = !DIFile(filename: "./include/linux/mutex.h", directory: "/home/swb/ldr-linux")
!478 = !{!479, !482, !483, !488}
!479 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !476, file: !477, line: 55, baseType: !480, size: 32)
!480 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_long_t", file: !481, line: 31, baseType: !365)
!481 = !DIFile(filename: "./include/asm-generic/atomic-long.h", directory: "/home/swb/ldr-linux")
!482 = !DIDerivedType(tag: DW_TAG_member, name: "wait_lock", scope: !476, file: !477, line: 56, baseType: !217, size: 32, offset: 32)
!483 = !DIDerivedType(tag: DW_TAG_member, name: "osq", scope: !476, file: !477, line: 58, baseType: !484, size: 32, offset: 64)
!484 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "optimistic_spin_queue", file: !485, line: 15, size: 32, elements: !486)
!485 = !DIFile(filename: "./include/linux/osq_lock.h", directory: "/home/swb/ldr-linux")
!486 = !{!487}
!487 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !484, file: !485, line: 20, baseType: !365, size: 32)
!488 = !DIDerivedType(tag: DW_TAG_member, name: "wait_list", scope: !476, file: !477, line: 60, baseType: !187, size: 64, offset: 96)
!489 = !DIDerivedType(tag: DW_TAG_member, name: "op", scope: !459, file: !460, line: 26, baseType: !490, size: 32, offset: 544)
!490 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !491, size: 32)
!491 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !492)
!492 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seq_operations", file: !460, line: 32, size: 128, elements: !493)
!493 = !{!494, !499, !503, !507}
!494 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !492, file: !460, line: 33, baseType: !495, size: 32)
!495 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !496, size: 32)
!496 = !DISubroutineType(types: !497)
!497 = !{!338, !458, !498}
!498 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !468, size: 32)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "stop", scope: !492, file: !460, line: 34, baseType: !500, size: 32, offset: 32)
!500 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !501, size: 32)
!501 = !DISubroutineType(types: !502)
!502 = !{null, !458, !338}
!503 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !492, file: !460, line: 35, baseType: !504, size: 32, offset: 64)
!504 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !505, size: 32)
!505 = !DISubroutineType(types: !506)
!506 = !{!338, !458, !338, !498}
!507 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !492, file: !460, line: 36, baseType: !508, size: 32, offset: 96)
!508 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !509, size: 32)
!509 = !DISubroutineType(types: !510)
!510 = !{!181, !458, !338}
!511 = !DIDerivedType(tag: DW_TAG_member, name: "poll_event", scope: !459, file: !460, line: 27, baseType: !181, size: 32, offset: 576)
!512 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !459, file: !460, line: 28, baseType: !513, size: 32, offset: 608)
!513 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !514, size: 32)
!514 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !515)
!515 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file", file: !36, line: 854, size: 1408, align: 32, elements: !516)
!516 = !{!517, !527, !2717, !2718, !2719, !2720, !2721, !2722, !2723, !2724, !2725, !2726, !2744, !2745, !2754, !2755, !2756, !2757, !2758, !2759}
!517 = !DIDerivedType(tag: DW_TAG_member, name: "f_u", scope: !515, file: !36, line: 858, baseType: !518, size: 64)
!518 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !515, file: !36, line: 855, size: 64, elements: !519)
!519 = !{!520, !526}
!520 = !DIDerivedType(tag: DW_TAG_member, name: "fu_llist", scope: !518, file: !36, line: 856, baseType: !521, size: 32)
!521 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "llist_node", file: !522, line: 70, size: 32, elements: !523)
!522 = !DIFile(filename: "./include/linux/llist.h", directory: "/home/swb/ldr-linux")
!523 = !{!524}
!524 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !521, file: !522, line: 71, baseType: !525, size: 32)
!525 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !521, size: 32)
!526 = !DIDerivedType(tag: DW_TAG_member, name: "fu_rcuhead", scope: !518, file: !36, line: 857, baseType: !427, size: 64, align: 32)
!527 = !DIDerivedType(tag: DW_TAG_member, name: "f_path", scope: !515, file: !36, line: 859, baseType: !528, size: 64, offset: 64)
!528 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "path", file: !529, line: 8, size: 64, elements: !530)
!529 = !DIFile(filename: "./include/linux/path.h", directory: "/home/swb/ldr-linux")
!530 = !{!531, !535}
!531 = !DIDerivedType(tag: DW_TAG_member, name: "mnt", scope: !528, file: !529, line: 9, baseType: !532, size: 32)
!532 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !533, size: 32)
!533 = !DICompositeType(tag: DW_TAG_structure_type, name: "vfsmount", file: !534, line: 18, flags: DIFlagFwdDecl)
!534 = !DIFile(filename: "./include/linux/dcache.h", directory: "/home/swb/ldr-linux")
!535 = !DIDerivedType(tag: DW_TAG_member, name: "dentry", scope: !528, file: !529, line: 10, baseType: !536, size: 32, offset: 32)
!536 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !537, size: 32)
!537 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dentry", file: !534, line: 90, size: 1088, elements: !538)
!538 = !{!539, !540, !546, !554, !555, !570, !2682, !2686, !2699, !2700, !2701, !2702, !2703, !2709, !2710, !2711}
!539 = !DIDerivedType(tag: DW_TAG_member, name: "d_flags", scope: !537, file: !534, line: 92, baseType: !7, size: 32)
!540 = !DIDerivedType(tag: DW_TAG_member, name: "d_seq", scope: !537, file: !534, line: 93, baseType: !541, size: 32, offset: 32)
!541 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqcount_t", file: !542, line: 53, baseType: !543)
!542 = !DIFile(filename: "./include/linux/seqlock.h", directory: "/home/swb/ldr-linux")
!543 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seqcount", file: !542, line: 48, size: 32, elements: !544)
!544 = !{!545}
!545 = !DIDerivedType(tag: DW_TAG_member, name: "sequence", scope: !543, file: !542, line: 49, baseType: !7, size: 32)
!546 = !DIDerivedType(tag: DW_TAG_member, name: "d_hash", scope: !537, file: !534, line: 94, baseType: !547, size: 64, offset: 64)
!547 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hlist_bl_node", file: !548, line: 38, size: 64, elements: !549)
!548 = !DIFile(filename: "./include/linux/list_bl.h", directory: "/home/swb/ldr-linux")
!549 = !{!550, !552}
!550 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !547, file: !548, line: 39, baseType: !551, size: 32)
!551 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !547, size: 32)
!552 = !DIDerivedType(tag: DW_TAG_member, name: "pprev", scope: !547, file: !548, line: 39, baseType: !553, size: 32, offset: 32)
!553 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !551, size: 32)
!554 = !DIDerivedType(tag: DW_TAG_member, name: "d_parent", scope: !537, file: !534, line: 95, baseType: !536, size: 32, offset: 128)
!555 = !DIDerivedType(tag: DW_TAG_member, name: "d_name", scope: !537, file: !534, line: 96, baseType: !556, size: 128, offset: 192)
!556 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "qstr", file: !534, line: 47, size: 128, elements: !557)
!557 = !{!558, !567}
!558 = !DIDerivedType(tag: DW_TAG_member, scope: !556, file: !534, line: 48, baseType: !559, size: 64)
!559 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !556, file: !534, line: 48, size: 64, elements: !560)
!560 = !{!561, !566}
!561 = !DIDerivedType(tag: DW_TAG_member, scope: !559, file: !534, line: 49, baseType: !562, size: 64)
!562 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !559, file: !534, line: 49, size: 64, elements: !563)
!563 = !{!564, !565}
!564 = !DIDerivedType(tag: DW_TAG_member, name: "hash", scope: !562, file: !534, line: 50, baseType: !236, size: 32)
!565 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !562, file: !534, line: 50, baseType: !236, size: 32, offset: 32)
!566 = !DIDerivedType(tag: DW_TAG_member, name: "hash_len", scope: !559, file: !534, line: 52, baseType: !473, size: 64)
!567 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !556, file: !534, line: 54, baseType: !568, size: 32, offset: 64)
!568 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !569, size: 32)
!569 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !415)
!570 = !DIDerivedType(tag: DW_TAG_member, name: "d_inode", scope: !537, file: !534, line: 97, baseType: !571, size: 32, offset: 320)
!571 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !572, size: 32)
!572 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "inode", file: !36, line: 572, size: 2752, elements: !573)
!573 = !{!574, !575, !576, !584, !591, !592, !595, !596, !756, !2402, !2403, !2404, !2410, !2411, !2412, !2413, !2414, !2415, !2416, !2417, !2418, !2419, !2420, !2421, !2422, !2423, !2424, !2425, !2426, !2427, !2428, !2429, !2430, !2435, !2436, !2437, !2438, !2439, !2656, !2664, !2665, !2666, !2676, !2677, !2678, !2681}
!574 = !DIDerivedType(tag: DW_TAG_member, name: "i_mode", scope: !572, file: !36, line: 573, baseType: !310, size: 16)
!575 = !DIDerivedType(tag: DW_TAG_member, name: "i_opflags", scope: !572, file: !36, line: 574, baseType: !243, size: 16, offset: 16)
!576 = !DIDerivedType(tag: DW_TAG_member, name: "i_uid", scope: !572, file: !36, line: 575, baseType: !577, size: 32, offset: 32)
!577 = !DIDerivedType(tag: DW_TAG_typedef, name: "kuid_t", file: !578, line: 23, baseType: !579)
!578 = !DIFile(filename: "./include/linux/uidgid.h", directory: "/home/swb/ldr-linux")
!579 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !578, line: 21, size: 32, elements: !580)
!580 = !{!581}
!581 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !579, file: !578, line: 22, baseType: !582, size: 32)
!582 = !DIDerivedType(tag: DW_TAG_typedef, name: "uid_t", file: !188, line: 32, baseType: !583)
!583 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_uid32_t", file: !304, line: 49, baseType: !7)
!584 = !DIDerivedType(tag: DW_TAG_member, name: "i_gid", scope: !572, file: !36, line: 576, baseType: !585, size: 32, offset: 64)
!585 = !DIDerivedType(tag: DW_TAG_typedef, name: "kgid_t", file: !578, line: 28, baseType: !586)
!586 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !578, line: 26, size: 32, elements: !587)
!587 = !{!588}
!588 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !586, file: !578, line: 27, baseType: !589, size: 32)
!589 = !DIDerivedType(tag: DW_TAG_typedef, name: "gid_t", file: !188, line: 33, baseType: !590)
!590 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_gid32_t", file: !304, line: 50, baseType: !7)
!591 = !DIDerivedType(tag: DW_TAG_member, name: "i_flags", scope: !572, file: !36, line: 577, baseType: !7, size: 32, offset: 96)
!592 = !DIDerivedType(tag: DW_TAG_member, name: "i_acl", scope: !572, file: !36, line: 580, baseType: !593, size: 32, offset: 128)
!593 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !594, size: 32)
!594 = !DICompositeType(tag: DW_TAG_structure_type, name: "posix_acl", file: !36, line: 543, flags: DIFlagFwdDecl)
!595 = !DIDerivedType(tag: DW_TAG_member, name: "i_default_acl", scope: !572, file: !36, line: 581, baseType: !593, size: 32, offset: 160)
!596 = !DIDerivedType(tag: DW_TAG_member, name: "i_op", scope: !572, file: !36, line: 584, baseType: !597, size: 32, offset: 192)
!597 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !598, size: 32)
!598 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !599)
!599 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "inode_operations", file: !36, line: 1735, size: 1024, align: 512, elements: !600)
!600 = !{!601, !605, !615, !619, !623, !627, !631, !635, !639, !643, !647, !648, !656, !660, !685, !713, !717, !742, !747, !751, !752}
!601 = !DIDerivedType(tag: DW_TAG_member, name: "lookup", scope: !599, file: !36, line: 1736, baseType: !602, size: 32)
!602 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !603, size: 32)
!603 = !DISubroutineType(types: !604)
!604 = !{!536, !571, !536, !7}
!605 = !DIDerivedType(tag: DW_TAG_member, name: "get_link", scope: !599, file: !36, line: 1737, baseType: !606, size: 32, offset: 32)
!606 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !607, size: 32)
!607 = !DISubroutineType(types: !608)
!608 = !{!206, !536, !571, !609}
!609 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !610, size: 32)
!610 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "delayed_call", file: !611, line: 10, size: 64, elements: !612)
!611 = !DIFile(filename: "./include/linux/delayed_call.h", directory: "/home/swb/ldr-linux")
!612 = !{!613, !614}
!613 = !DIDerivedType(tag: DW_TAG_member, name: "fn", scope: !610, file: !611, line: 11, baseType: !352, size: 32)
!614 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !610, file: !611, line: 12, baseType: !338, size: 32, offset: 32)
!615 = !DIDerivedType(tag: DW_TAG_member, name: "permission", scope: !599, file: !36, line: 1738, baseType: !616, size: 32, offset: 64)
!616 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !617, size: 32)
!617 = !DISubroutineType(types: !618)
!618 = !{!181, !571, !181}
!619 = !DIDerivedType(tag: DW_TAG_member, name: "get_acl", scope: !599, file: !36, line: 1739, baseType: !620, size: 32, offset: 96)
!620 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !621, size: 32)
!621 = !DISubroutineType(types: !622)
!622 = !{!593, !571, !181}
!623 = !DIDerivedType(tag: DW_TAG_member, name: "readlink", scope: !599, file: !36, line: 1741, baseType: !624, size: 32, offset: 128)
!624 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !625, size: 32)
!625 = !DISubroutineType(types: !626)
!626 = !{!181, !536, !271, !181}
!627 = !DIDerivedType(tag: DW_TAG_member, name: "create", scope: !599, file: !36, line: 1743, baseType: !628, size: 32, offset: 160)
!628 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !629, size: 32)
!629 = !DISubroutineType(types: !630)
!630 = !{!181, !571, !536, !310, !332}
!631 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !599, file: !36, line: 1744, baseType: !632, size: 32, offset: 192)
!632 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !633, size: 32)
!633 = !DISubroutineType(types: !634)
!634 = !{!181, !536, !571, !536}
!635 = !DIDerivedType(tag: DW_TAG_member, name: "unlink", scope: !599, file: !36, line: 1745, baseType: !636, size: 32, offset: 224)
!636 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !637, size: 32)
!637 = !DISubroutineType(types: !638)
!638 = !{!181, !571, !536}
!639 = !DIDerivedType(tag: DW_TAG_member, name: "symlink", scope: !599, file: !36, line: 1746, baseType: !640, size: 32, offset: 256)
!640 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !641, size: 32)
!641 = !DISubroutineType(types: !642)
!642 = !{!181, !571, !536, !206}
!643 = !DIDerivedType(tag: DW_TAG_member, name: "mkdir", scope: !599, file: !36, line: 1747, baseType: !644, size: 32, offset: 288)
!644 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !645, size: 32)
!645 = !DISubroutineType(types: !646)
!646 = !{!181, !571, !536, !310}
!647 = !DIDerivedType(tag: DW_TAG_member, name: "rmdir", scope: !599, file: !36, line: 1748, baseType: !636, size: 32, offset: 320)
!648 = !DIDerivedType(tag: DW_TAG_member, name: "mknod", scope: !599, file: !36, line: 1749, baseType: !649, size: 32, offset: 352)
!649 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !650, size: 32)
!650 = !DISubroutineType(types: !651)
!651 = !{!181, !571, !536, !310, !652}
!652 = !DIDerivedType(tag: DW_TAG_typedef, name: "dev_t", file: !188, line: 16, baseType: !653)
!653 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_dev_t", file: !188, line: 13, baseType: !654)
!654 = !DIDerivedType(tag: DW_TAG_typedef, name: "__u32", file: !655, line: 27, baseType: !7)
!655 = !DIFile(filename: "./include/uapi/asm-generic/int-ll64.h", directory: "/home/swb/ldr-linux")
!656 = !DIDerivedType(tag: DW_TAG_member, name: "rename", scope: !599, file: !36, line: 1750, baseType: !657, size: 32, offset: 384)
!657 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !658, size: 32)
!658 = !DISubroutineType(types: !659)
!659 = !{!181, !571, !536, !571, !536, !7}
!660 = !DIDerivedType(tag: DW_TAG_member, name: "setattr", scope: !599, file: !36, line: 1752, baseType: !661, size: 32, offset: 416)
!661 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !662, size: 32)
!662 = !DISubroutineType(types: !663)
!663 = !{!181, !536, !664}
!664 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !665, size: 32)
!665 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "iattr", file: !36, line: 204, size: 448, elements: !666)
!666 = !{!667, !668, !669, !670, !671, !672, !681, !682, !683}
!667 = !DIDerivedType(tag: DW_TAG_member, name: "ia_valid", scope: !665, file: !36, line: 205, baseType: !7, size: 32)
!668 = !DIDerivedType(tag: DW_TAG_member, name: "ia_mode", scope: !665, file: !36, line: 206, baseType: !310, size: 16, offset: 32)
!669 = !DIDerivedType(tag: DW_TAG_member, name: "ia_uid", scope: !665, file: !36, line: 207, baseType: !577, size: 32, offset: 64)
!670 = !DIDerivedType(tag: DW_TAG_member, name: "ia_gid", scope: !665, file: !36, line: 208, baseType: !585, size: 32, offset: 96)
!671 = !DIDerivedType(tag: DW_TAG_member, name: "ia_size", scope: !665, file: !36, line: 209, baseType: !468, size: 64, offset: 128)
!672 = !DIDerivedType(tag: DW_TAG_member, name: "ia_atime", scope: !665, file: !36, line: 210, baseType: !673, size: 64, offset: 192)
!673 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timespec", file: !674, line: 10, size: 64, elements: !675)
!674 = !DIFile(filename: "./include/uapi/linux/time.h", directory: "/home/swb/ldr-linux")
!675 = !{!676, !680}
!676 = !DIDerivedType(tag: DW_TAG_member, name: "tv_sec", scope: !673, file: !674, line: 11, baseType: !677, size: 32)
!677 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_time_t", file: !304, line: 89, baseType: !678)
!678 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_long_t", file: !304, line: 15, baseType: !679)
!679 = !DIBasicType(name: "long int", size: 32, encoding: DW_ATE_signed)
!680 = !DIDerivedType(tag: DW_TAG_member, name: "tv_nsec", scope: !673, file: !674, line: 12, baseType: !679, size: 32, offset: 32)
!681 = !DIDerivedType(tag: DW_TAG_member, name: "ia_mtime", scope: !665, file: !36, line: 211, baseType: !673, size: 64, offset: 256)
!682 = !DIDerivedType(tag: DW_TAG_member, name: "ia_ctime", scope: !665, file: !36, line: 212, baseType: !673, size: 64, offset: 320)
!683 = !DIDerivedType(tag: DW_TAG_member, name: "ia_file", scope: !665, file: !36, line: 219, baseType: !684, size: 32, offset: 384)
!684 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !515, size: 32)
!685 = !DIDerivedType(tag: DW_TAG_member, name: "getattr", scope: !599, file: !36, line: 1753, baseType: !686, size: 32, offset: 448)
!686 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !687, size: 32)
!687 = !DISubroutineType(types: !688)
!688 = !{!181, !689, !691, !236, !7}
!689 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !690, size: 32)
!690 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !528)
!691 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !692, size: 32)
!692 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kstat", file: !693, line: 24, size: 832, elements: !694)
!693 = !DIFile(filename: "./include/linux/stat.h", directory: "/home/swb/ldr-linux")
!694 = !{!695, !696, !697, !698, !700, !701, !702, !703, !704, !705, !706, !707, !708, !709, !710, !711, !712}
!695 = !DIDerivedType(tag: DW_TAG_member, name: "result_mask", scope: !692, file: !693, line: 25, baseType: !236, size: 32)
!696 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !692, file: !693, line: 26, baseType: !310, size: 16, offset: 32)
!697 = !DIDerivedType(tag: DW_TAG_member, name: "nlink", scope: !692, file: !693, line: 27, baseType: !7, size: 32, offset: 64)
!698 = !DIDerivedType(tag: DW_TAG_member, name: "blksize", scope: !692, file: !693, line: 28, baseType: !699, size: 32, offset: 96)
!699 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !188, line: 109, baseType: !654)
!700 = !DIDerivedType(tag: DW_TAG_member, name: "attributes", scope: !692, file: !693, line: 29, baseType: !473, size: 64, offset: 128)
!701 = !DIDerivedType(tag: DW_TAG_member, name: "attributes_mask", scope: !692, file: !693, line: 30, baseType: !473, size: 64, offset: 192)
!702 = !DIDerivedType(tag: DW_TAG_member, name: "ino", scope: !692, file: !693, line: 38, baseType: !473, size: 64, offset: 256)
!703 = !DIDerivedType(tag: DW_TAG_member, name: "dev", scope: !692, file: !693, line: 39, baseType: !652, size: 32, offset: 320)
!704 = !DIDerivedType(tag: DW_TAG_member, name: "rdev", scope: !692, file: !693, line: 40, baseType: !652, size: 32, offset: 352)
!705 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !692, file: !693, line: 41, baseType: !577, size: 32, offset: 384)
!706 = !DIDerivedType(tag: DW_TAG_member, name: "gid", scope: !692, file: !693, line: 42, baseType: !585, size: 32, offset: 416)
!707 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !692, file: !693, line: 43, baseType: !468, size: 64, offset: 448)
!708 = !DIDerivedType(tag: DW_TAG_member, name: "atime", scope: !692, file: !693, line: 44, baseType: !673, size: 64, offset: 512)
!709 = !DIDerivedType(tag: DW_TAG_member, name: "mtime", scope: !692, file: !693, line: 45, baseType: !673, size: 64, offset: 576)
!710 = !DIDerivedType(tag: DW_TAG_member, name: "ctime", scope: !692, file: !693, line: 46, baseType: !673, size: 64, offset: 640)
!711 = !DIDerivedType(tag: DW_TAG_member, name: "btime", scope: !692, file: !693, line: 47, baseType: !673, size: 64, offset: 704)
!712 = !DIDerivedType(tag: DW_TAG_member, name: "blocks", scope: !692, file: !693, line: 48, baseType: !473, size: 64, offset: 768)
!713 = !DIDerivedType(tag: DW_TAG_member, name: "listxattr", scope: !599, file: !36, line: 1754, baseType: !714, size: 32, offset: 480)
!714 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !715, size: 32)
!715 = !DISubroutineType(types: !716)
!716 = !{!302, !536, !271, !315}
!717 = !DIDerivedType(tag: DW_TAG_member, name: "fiemap", scope: !599, file: !36, line: 1755, baseType: !718, size: 32, offset: 512)
!718 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !719, size: 32)
!719 = !DISubroutineType(types: !720)
!720 = !{!181, !571, !721, !473, !473}
!721 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !722, size: 32)
!722 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fiemap_extent_info", file: !36, line: 1623, size: 128, elements: !723)
!723 = !{!724, !725, !726, !727}
!724 = !DIDerivedType(tag: DW_TAG_member, name: "fi_flags", scope: !722, file: !36, line: 1624, baseType: !7, size: 32)
!725 = !DIDerivedType(tag: DW_TAG_member, name: "fi_extents_mapped", scope: !722, file: !36, line: 1625, baseType: !7, size: 32, offset: 32)
!726 = !DIDerivedType(tag: DW_TAG_member, name: "fi_extents_max", scope: !722, file: !36, line: 1626, baseType: !7, size: 32, offset: 64)
!727 = !DIDerivedType(tag: DW_TAG_member, name: "fi_extents_start", scope: !722, file: !36, line: 1627, baseType: !728, size: 32, offset: 96)
!728 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !729, size: 32)
!729 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fiemap_extent", file: !730, line: 17, size: 448, elements: !731)
!730 = !DIFile(filename: "./include/uapi/linux/fiemap.h", directory: "/home/swb/ldr-linux")
!731 = !{!732, !734, !735, !736, !739, !740}
!732 = !DIDerivedType(tag: DW_TAG_member, name: "fe_logical", scope: !729, file: !730, line: 18, baseType: !733, size: 64)
!733 = !DIDerivedType(tag: DW_TAG_typedef, name: "__u64", file: !655, line: 31, baseType: !474)
!734 = !DIDerivedType(tag: DW_TAG_member, name: "fe_physical", scope: !729, file: !730, line: 20, baseType: !733, size: 64, offset: 64)
!735 = !DIDerivedType(tag: DW_TAG_member, name: "fe_length", scope: !729, file: !730, line: 22, baseType: !733, size: 64, offset: 128)
!736 = !DIDerivedType(tag: DW_TAG_member, name: "fe_reserved64", scope: !729, file: !730, line: 23, baseType: !737, size: 128, offset: 192)
!737 = !DICompositeType(tag: DW_TAG_array_type, baseType: !733, size: 128, elements: !738)
!738 = !{!442}
!739 = !DIDerivedType(tag: DW_TAG_member, name: "fe_flags", scope: !729, file: !730, line: 24, baseType: !654, size: 32, offset: 320)
!740 = !DIDerivedType(tag: DW_TAG_member, name: "fe_reserved", scope: !729, file: !730, line: 25, baseType: !741, size: 96, offset: 352)
!741 = !DICompositeType(tag: DW_TAG_array_type, baseType: !654, size: 96, elements: !272)
!742 = !DIDerivedType(tag: DW_TAG_member, name: "update_time", scope: !599, file: !36, line: 1757, baseType: !743, size: 32, offset: 544)
!743 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !744, size: 32)
!744 = !DISubroutineType(types: !745)
!745 = !{!181, !571, !746, !181}
!746 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !673, size: 32)
!747 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_open", scope: !599, file: !36, line: 1758, baseType: !748, size: 32, offset: 576)
!748 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !749, size: 32)
!749 = !DISubroutineType(types: !750)
!750 = !{!181, !571, !536, !684, !7, !310, !453}
!751 = !DIDerivedType(tag: DW_TAG_member, name: "tmpfile", scope: !599, file: !36, line: 1761, baseType: !644, size: 32, offset: 608)
!752 = !DIDerivedType(tag: DW_TAG_member, name: "set_acl", scope: !599, file: !36, line: 1762, baseType: !753, size: 32, offset: 640)
!753 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !754, size: 32)
!754 = !DISubroutineType(types: !755)
!755 = !{!181, !571, !593, !181}
!756 = !DIDerivedType(tag: DW_TAG_member, name: "i_sb", scope: !572, file: !36, line: 585, baseType: !757, size: 32, offset: 224)
!757 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !758, size: 32)
!758 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "super_block", file: !36, line: 1340, size: 7680, elements: !759)
!759 = !{!760, !761, !762, !763, !764, !765, !802, !2015, !2055, !2138, !2142, !2143, !2144, !2145, !2146, !2147, !2148, !2149, !2154, !2158, !2162, !2163, !2196, !2197, !2200, !2201, !2202, !2243, !2271, !2273, !2281, !2282, !2283, !2285, !2286, !2287, !2288, !2347, !2348, !2363, !2364, !2365, !2368, !2369, !2370, !2393, !2394, !2395, !2396, !2397, !2398, !2399, !2400, !2401}
!760 = !DIDerivedType(tag: DW_TAG_member, name: "s_list", scope: !758, file: !36, line: 1341, baseType: !187, size: 64)
!761 = !DIDerivedType(tag: DW_TAG_member, name: "s_dev", scope: !758, file: !36, line: 1342, baseType: !652, size: 32, offset: 64)
!762 = !DIDerivedType(tag: DW_TAG_member, name: "s_blocksize_bits", scope: !758, file: !36, line: 1343, baseType: !415, size: 8, offset: 96)
!763 = !DIDerivedType(tag: DW_TAG_member, name: "s_blocksize", scope: !758, file: !36, line: 1344, baseType: !377, size: 32, offset: 128)
!764 = !DIDerivedType(tag: DW_TAG_member, name: "s_maxbytes", scope: !758, file: !36, line: 1345, baseType: !468, size: 64, offset: 192)
!765 = !DIDerivedType(tag: DW_TAG_member, name: "s_type", scope: !758, file: !36, line: 1346, baseType: !766, size: 32, offset: 256)
!766 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !767, size: 32)
!767 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_system_type", file: !36, line: 2073, size: 224, elements: !768)
!768 = !{!769, !770, !771, !775, !779, !780, !781, !791, !795, !796, !797, !799, !800, !801}
!769 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !767, file: !36, line: 2074, baseType: !206, size: 32)
!770 = !DIDerivedType(tag: DW_TAG_member, name: "fs_flags", scope: !767, file: !36, line: 2075, baseType: !181, size: 32, offset: 32)
!771 = !DIDerivedType(tag: DW_TAG_member, name: "mount", scope: !767, file: !36, line: 2081, baseType: !772, size: 32, offset: 64)
!772 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !773, size: 32)
!773 = !DISubroutineType(types: !774)
!774 = !{!536, !766, !181, !206, !338}
!775 = !DIDerivedType(tag: DW_TAG_member, name: "kill_sb", scope: !767, file: !36, line: 2083, baseType: !776, size: 32, offset: 96)
!776 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !777, size: 32)
!777 = !DISubroutineType(types: !778)
!778 = !{null, !757}
!779 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !767, file: !36, line: 2084, baseType: !182, size: 32, offset: 128)
!780 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !767, file: !36, line: 2085, baseType: !766, size: 32, offset: 160)
!781 = !DIDerivedType(tag: DW_TAG_member, name: "fs_supers", scope: !767, file: !36, line: 2086, baseType: !782, size: 32, offset: 192)
!782 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hlist_head", file: !188, line: 189, size: 32, elements: !783)
!783 = !{!784}
!784 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !782, file: !188, line: 190, baseType: !785, size: 32)
!785 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !786, size: 32)
!786 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hlist_node", file: !188, line: 193, size: 64, elements: !787)
!787 = !{!788, !789}
!788 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !786, file: !188, line: 194, baseType: !785, size: 32)
!789 = !DIDerivedType(tag: DW_TAG_member, name: "pprev", scope: !786, file: !188, line: 194, baseType: !790, size: 32, offset: 32)
!790 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !785, size: 32)
!791 = !DIDerivedType(tag: DW_TAG_member, name: "s_lock_key", scope: !767, file: !36, line: 2088, baseType: !792, offset: 224)
!792 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "lock_class_key", file: !793, line: 529, elements: !794)
!793 = !DIFile(filename: "./include/linux/lockdep.h", directory: "/home/swb/ldr-linux")
!794 = !{}
!795 = !DIDerivedType(tag: DW_TAG_member, name: "s_umount_key", scope: !767, file: !36, line: 2089, baseType: !792, offset: 224)
!796 = !DIDerivedType(tag: DW_TAG_member, name: "s_vfs_rename_key", scope: !767, file: !36, line: 2090, baseType: !792, offset: 224)
!797 = !DIDerivedType(tag: DW_TAG_member, name: "s_writers_key", scope: !767, file: !36, line: 2091, baseType: !798, offset: 224)
!798 = !DICompositeType(tag: DW_TAG_array_type, baseType: !792, elements: !272)
!799 = !DIDerivedType(tag: DW_TAG_member, name: "i_lock_key", scope: !767, file: !36, line: 2093, baseType: !792, offset: 224)
!800 = !DIDerivedType(tag: DW_TAG_member, name: "i_mutex_key", scope: !767, file: !36, line: 2094, baseType: !792, offset: 224)
!801 = !DIDerivedType(tag: DW_TAG_member, name: "i_mutex_dir_key", scope: !767, file: !36, line: 2095, baseType: !792, offset: 224)
!802 = !DIDerivedType(tag: DW_TAG_member, name: "s_op", scope: !758, file: !36, line: 1347, baseType: !803, size: 32, offset: 288)
!803 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !804, size: 32)
!804 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !805)
!805 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "super_operations", file: !36, line: 1807, size: 800, elements: !806)
!806 = !{!807, !811, !815, !819, !825, !829, !830, !831, !835, !839, !840, !841, !842, !848, !852, !853, !857, !858, !859, !860, !864, !868, !918, !2001, !2014}
!807 = !DIDerivedType(tag: DW_TAG_member, name: "alloc_inode", scope: !805, file: !36, line: 1808, baseType: !808, size: 32)
!808 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !809, size: 32)
!809 = !DISubroutineType(types: !810)
!810 = !{!571, !757}
!811 = !DIDerivedType(tag: DW_TAG_member, name: "destroy_inode", scope: !805, file: !36, line: 1809, baseType: !812, size: 32, offset: 32)
!812 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !813, size: 32)
!813 = !DISubroutineType(types: !814)
!814 = !{null, !571}
!815 = !DIDerivedType(tag: DW_TAG_member, name: "dirty_inode", scope: !805, file: !36, line: 1811, baseType: !816, size: 32, offset: 64)
!816 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !817, size: 32)
!817 = !DISubroutineType(types: !818)
!818 = !{null, !571, !181}
!819 = !DIDerivedType(tag: DW_TAG_member, name: "write_inode", scope: !805, file: !36, line: 1812, baseType: !820, size: 32, offset: 96)
!820 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !821, size: 32)
!821 = !DISubroutineType(types: !822)
!822 = !{!181, !571, !823}
!823 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !824, size: 32)
!824 = !DICompositeType(tag: DW_TAG_structure_type, name: "writeback_control", file: !36, line: 274, flags: DIFlagFwdDecl)
!825 = !DIDerivedType(tag: DW_TAG_member, name: "drop_inode", scope: !805, file: !36, line: 1813, baseType: !826, size: 32, offset: 128)
!826 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !827, size: 32)
!827 = !DISubroutineType(types: !828)
!828 = !{!181, !571}
!829 = !DIDerivedType(tag: DW_TAG_member, name: "evict_inode", scope: !805, file: !36, line: 1814, baseType: !812, size: 32, offset: 160)
!830 = !DIDerivedType(tag: DW_TAG_member, name: "put_super", scope: !805, file: !36, line: 1815, baseType: !776, size: 32, offset: 192)
!831 = !DIDerivedType(tag: DW_TAG_member, name: "sync_fs", scope: !805, file: !36, line: 1816, baseType: !832, size: 32, offset: 224)
!832 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !833, size: 32)
!833 = !DISubroutineType(types: !834)
!834 = !{!181, !757, !181}
!835 = !DIDerivedType(tag: DW_TAG_member, name: "freeze_super", scope: !805, file: !36, line: 1817, baseType: !836, size: 32, offset: 256)
!836 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !837, size: 32)
!837 = !DISubroutineType(types: !838)
!838 = !{!181, !757}
!839 = !DIDerivedType(tag: DW_TAG_member, name: "freeze_fs", scope: !805, file: !36, line: 1818, baseType: !836, size: 32, offset: 288)
!840 = !DIDerivedType(tag: DW_TAG_member, name: "thaw_super", scope: !805, file: !36, line: 1819, baseType: !836, size: 32, offset: 320)
!841 = !DIDerivedType(tag: DW_TAG_member, name: "unfreeze_fs", scope: !805, file: !36, line: 1820, baseType: !836, size: 32, offset: 352)
!842 = !DIDerivedType(tag: DW_TAG_member, name: "statfs", scope: !805, file: !36, line: 1821, baseType: !843, size: 32, offset: 384)
!843 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !844, size: 32)
!844 = !DISubroutineType(types: !845)
!845 = !{!181, !536, !846}
!846 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !847, size: 32)
!847 = !DICompositeType(tag: DW_TAG_structure_type, name: "kstatfs", file: !36, line: 52, flags: DIFlagFwdDecl)
!848 = !DIDerivedType(tag: DW_TAG_member, name: "remount_fs", scope: !805, file: !36, line: 1822, baseType: !849, size: 32, offset: 416)
!849 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !850, size: 32)
!850 = !DISubroutineType(types: !851)
!851 = !{!181, !757, !453, !271}
!852 = !DIDerivedType(tag: DW_TAG_member, name: "umount_begin", scope: !805, file: !36, line: 1823, baseType: !776, size: 32, offset: 448)
!853 = !DIDerivedType(tag: DW_TAG_member, name: "show_options", scope: !805, file: !36, line: 1825, baseType: !854, size: 32, offset: 480)
!854 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !855, size: 32)
!855 = !DISubroutineType(types: !856)
!856 = !{!181, !458, !536}
!857 = !DIDerivedType(tag: DW_TAG_member, name: "show_devname", scope: !805, file: !36, line: 1826, baseType: !854, size: 32, offset: 512)
!858 = !DIDerivedType(tag: DW_TAG_member, name: "show_path", scope: !805, file: !36, line: 1827, baseType: !854, size: 32, offset: 544)
!859 = !DIDerivedType(tag: DW_TAG_member, name: "show_stats", scope: !805, file: !36, line: 1828, baseType: !854, size: 32, offset: 576)
!860 = !DIDerivedType(tag: DW_TAG_member, name: "quota_read", scope: !805, file: !36, line: 1830, baseType: !861, size: 32, offset: 608)
!861 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !862, size: 32)
!862 = !DISubroutineType(types: !863)
!863 = !{!302, !757, !181, !271, !315, !468}
!864 = !DIDerivedType(tag: DW_TAG_member, name: "quota_write", scope: !805, file: !36, line: 1831, baseType: !865, size: 32, offset: 640)
!865 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !866, size: 32)
!866 = !DISubroutineType(types: !867)
!867 = !{!302, !757, !181, !206, !315, !468}
!868 = !DIDerivedType(tag: DW_TAG_member, name: "get_dquots", scope: !805, file: !36, line: 1832, baseType: !869, size: 32, offset: 672)
!869 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !870, size: 32)
!870 = !DISubroutineType(types: !871)
!871 = !{!872, !571}
!872 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !873, size: 32)
!873 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !874, size: 32)
!874 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dquot", file: !20, line: 295, size: 1280, elements: !875)
!875 = !{!876, !877, !878, !879, !880, !881, !882, !883, !884, !900, !901, !902}
!876 = !DIDerivedType(tag: DW_TAG_member, name: "dq_hash", scope: !874, file: !20, line: 296, baseType: !786, size: 64)
!877 = !DIDerivedType(tag: DW_TAG_member, name: "dq_inuse", scope: !874, file: !20, line: 297, baseType: !187, size: 64, offset: 64)
!878 = !DIDerivedType(tag: DW_TAG_member, name: "dq_free", scope: !874, file: !20, line: 298, baseType: !187, size: 64, offset: 128)
!879 = !DIDerivedType(tag: DW_TAG_member, name: "dq_dirty", scope: !874, file: !20, line: 299, baseType: !187, size: 64, offset: 192)
!880 = !DIDerivedType(tag: DW_TAG_member, name: "dq_lock", scope: !874, file: !20, line: 300, baseType: !476, size: 160, offset: 256)
!881 = !DIDerivedType(tag: DW_TAG_member, name: "dq_dqb_lock", scope: !874, file: !20, line: 301, baseType: !217, size: 32, offset: 416)
!882 = !DIDerivedType(tag: DW_TAG_member, name: "dq_count", scope: !874, file: !20, line: 302, baseType: !365, size: 32, offset: 448)
!883 = !DIDerivedType(tag: DW_TAG_member, name: "dq_sb", scope: !874, file: !20, line: 303, baseType: !757, size: 32, offset: 480)
!884 = !DIDerivedType(tag: DW_TAG_member, name: "dq_id", scope: !874, file: !20, line: 304, baseType: !885, size: 64, offset: 512)
!885 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kqid", file: !20, line: 68, size: 64, elements: !886)
!886 = !{!887, !899}
!887 = !DIDerivedType(tag: DW_TAG_member, scope: !885, file: !20, line: 69, baseType: !888, size: 32)
!888 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !885, file: !20, line: 69, size: 32, elements: !889)
!889 = !{!890, !891, !892}
!890 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !888, file: !20, line: 70, baseType: !577, size: 32)
!891 = !DIDerivedType(tag: DW_TAG_member, name: "gid", scope: !888, file: !20, line: 71, baseType: !585, size: 32)
!892 = !DIDerivedType(tag: DW_TAG_member, name: "projid", scope: !888, file: !20, line: 72, baseType: !893, size: 32)
!893 = !DIDerivedType(tag: DW_TAG_typedef, name: "kprojid_t", file: !894, line: 24, baseType: !895)
!894 = !DIFile(filename: "./include/linux/projid.h", directory: "/home/swb/ldr-linux")
!895 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !894, line: 22, size: 32, elements: !896)
!896 = !{!897}
!897 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !895, file: !894, line: 23, baseType: !898, size: 32)
!898 = !DIDerivedType(tag: DW_TAG_typedef, name: "projid_t", file: !894, line: 20, baseType: !583)
!899 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !885, file: !20, line: 74, baseType: !19, size: 32, offset: 32)
!900 = !DIDerivedType(tag: DW_TAG_member, name: "dq_off", scope: !874, file: !20, line: 305, baseType: !468, size: 64, offset: 576)
!901 = !DIDerivedType(tag: DW_TAG_member, name: "dq_flags", scope: !874, file: !20, line: 306, baseType: !377, size: 32, offset: 640)
!902 = !DIDerivedType(tag: DW_TAG_member, name: "dq_dqb", scope: !874, file: !20, line: 307, baseType: !903, size: 576, offset: 704)
!903 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mem_dqblk", file: !20, line: 205, size: 576, elements: !904)
!904 = !{!905, !907, !908, !909, !910, !911, !912, !913, !917}
!905 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_bhardlimit", scope: !903, file: !20, line: 206, baseType: !906, size: 64)
!906 = !DIDerivedType(tag: DW_TAG_typedef, name: "qsize_t", file: !20, line: 66, baseType: !470)
!907 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_bsoftlimit", scope: !903, file: !20, line: 207, baseType: !906, size: 64, offset: 64)
!908 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_curspace", scope: !903, file: !20, line: 208, baseType: !906, size: 64, offset: 128)
!909 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_rsvspace", scope: !903, file: !20, line: 209, baseType: !906, size: 64, offset: 192)
!910 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_ihardlimit", scope: !903, file: !20, line: 210, baseType: !906, size: 64, offset: 256)
!911 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_isoftlimit", scope: !903, file: !20, line: 211, baseType: !906, size: 64, offset: 320)
!912 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_curinodes", scope: !903, file: !20, line: 212, baseType: !906, size: 64, offset: 384)
!913 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_btime", scope: !903, file: !20, line: 213, baseType: !914, size: 64, offset: 448)
!914 = !DIDerivedType(tag: DW_TAG_typedef, name: "time64_t", file: !915, line: 8, baseType: !916)
!915 = !DIFile(filename: "./include/linux/time64.h", directory: "/home/swb/ldr-linux")
!916 = !DIDerivedType(tag: DW_TAG_typedef, name: "__s64", file: !655, line: 30, baseType: !470)
!917 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_itime", scope: !903, file: !20, line: 214, baseType: !914, size: 64, offset: 512)
!918 = !DIDerivedType(tag: DW_TAG_member, name: "bdev_try_to_free_page", scope: !805, file: !36, line: 1834, baseType: !919, size: 32, offset: 704)
!919 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !920, size: 32)
!920 = !DISubroutineType(types: !921)
!921 = !{!181, !757, !922, !409}
!922 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !923, size: 32)
!923 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "page", file: !924, line: 42, size: 288, elements: !925)
!924 = !DIFile(filename: "./include/linux/mm_types.h", directory: "/home/swb/ldr-linux")
!925 = !{!926, !927, !1946, !1951, !1971, !1991, !2000}
!926 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !923, file: !924, line: 44, baseType: !377, size: 32)
!927 = !DIDerivedType(tag: DW_TAG_member, scope: !923, file: !924, line: 46, baseType: !928, size: 32, offset: 32)
!928 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !923, file: !924, line: 46, size: 32, elements: !929)
!929 = !{!930, !1944, !1945}
!930 = !DIDerivedType(tag: DW_TAG_member, name: "mapping", scope: !928, file: !924, line: 47, baseType: !931, size: 32)
!931 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !932, size: 32)
!932 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "address_space", file: !36, line: 393, size: 768, align: 32, elements: !933)
!933 = !{!934, !935, !936, !937, !938, !943, !1827, !1828, !1829, !1830, !1936, !1937, !1938, !1939, !1940, !1941}
!934 = !DIDerivedType(tag: DW_TAG_member, name: "host", scope: !932, file: !36, line: 394, baseType: !571, size: 32)
!935 = !DIDerivedType(tag: DW_TAG_member, name: "page_tree", scope: !932, file: !36, line: 395, baseType: !405, size: 64, offset: 32)
!936 = !DIDerivedType(tag: DW_TAG_member, name: "tree_lock", scope: !932, file: !36, line: 396, baseType: !217, size: 32, offset: 96)
!937 = !DIDerivedType(tag: DW_TAG_member, name: "i_mmap_writable", scope: !932, file: !36, line: 397, baseType: !365, size: 32, offset: 128)
!938 = !DIDerivedType(tag: DW_TAG_member, name: "i_mmap", scope: !932, file: !36, line: 398, baseType: !939, size: 64, offset: 160)
!939 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rb_root_cached", file: !374, line: 57, size: 64, elements: !940)
!940 = !{!941, !942}
!941 = !DIDerivedType(tag: DW_TAG_member, name: "rb_root", scope: !939, file: !374, line: 58, baseType: !391, size: 32)
!942 = !DIDerivedType(tag: DW_TAG_member, name: "rb_leftmost", scope: !939, file: !374, line: 59, baseType: !379, size: 32, offset: 32)
!943 = !DIDerivedType(tag: DW_TAG_member, name: "i_mmap_rwsem", scope: !932, file: !36, line: 399, baseType: !944, size: 192, offset: 224)
!944 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rw_semaphore", file: !945, line: 30, size: 192, elements: !946)
!945 = !DIFile(filename: "./include/linux/rwsem.h", directory: "/home/swb/ldr-linux")
!946 = !{!947, !948, !949, !951, !952}
!947 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !944, file: !945, line: 31, baseType: !480, size: 32)
!948 = !DIDerivedType(tag: DW_TAG_member, name: "wait_list", scope: !944, file: !945, line: 32, baseType: !187, size: 64, offset: 32)
!949 = !DIDerivedType(tag: DW_TAG_member, name: "wait_lock", scope: !944, file: !945, line: 33, baseType: !950, size: 32, offset: 96)
!950 = !DIDerivedType(tag: DW_TAG_typedef, name: "raw_spinlock_t", file: !218, line: 32, baseType: !225)
!951 = !DIDerivedType(tag: DW_TAG_member, name: "osq", scope: !944, file: !945, line: 35, baseType: !484, size: 32, offset: 128)
!952 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !944, file: !945, line: 40, baseType: !953, size: 32, offset: 160)
!953 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !954, size: 32)
!954 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "task_struct", file: !955, line: 559, size: 12288, elements: !956)
!955 = !DIFile(filename: "./include/linux/sched.h", directory: "/home/swb/ldr-linux")
!956 = !{!957, !959, !960, !961, !962, !963, !964, !965, !966, !967, !968, !969, !970, !971, !972, !973, !974, !978, !1005, !1016, !1098, !1099, !1100, !1109, !1110, !1121, !1122, !1125, !1126, !1127, !1128, !1129, !1130, !1132, !1133, !1140, !1141, !1302, !1303, !1309, !1315, !1316, !1317, !1318, !1319, !1320, !1321, !1322, !1323, !1324, !1325, !1326, !1327, !1328, !1329, !1330, !1331, !1372, !1375, !1376, !1377, !1378, !1379, !1380, !1381, !1382, !1383, !1406, !1407, !1408, !1410, !1411, !1412, !1413, !1414, !1415, !1421, !1422, !1423, !1424, !1425, !1426, !1427, !1433, !1435, !1589, !1590, !1591, !1595, !1598, !1605, !1610, !1613, !1616, !1620, !1623, !1626, !1633, !1634, !1635, !1641, !1642, !1643, !1644, !1645, !1649, !1657, !1658, !1659, !1660, !1661, !1666, !1667, !1668, !1671, !1672, !1675, !1678, !1681, !1684, !1687, !1688, !1764, !1767, !1770, !1771, !1774, !1775, !1778, !1782, !1783, !1784, !1785, !1787, !1788, !1791, !1798, !1799, !1800, !1801, !1802, !1803, !1807, !1808, !1809, !1810, !1811, !1812}
!957 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !954, file: !955, line: 568, baseType: !958, size: 32)
!958 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !679)
!959 = !DIDerivedType(tag: DW_TAG_member, name: "stack", scope: !954, file: !955, line: 576, baseType: !338, size: 32, offset: 32)
!960 = !DIDerivedType(tag: DW_TAG_member, name: "usage", scope: !954, file: !955, line: 577, baseType: !365, size: 32, offset: 64)
!961 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !954, file: !955, line: 579, baseType: !7, size: 32, offset: 96)
!962 = !DIDerivedType(tag: DW_TAG_member, name: "ptrace", scope: !954, file: !955, line: 580, baseType: !7, size: 32, offset: 128)
!963 = !DIDerivedType(tag: DW_TAG_member, name: "wake_entry", scope: !954, file: !955, line: 583, baseType: !521, size: 32, offset: 160)
!964 = !DIDerivedType(tag: DW_TAG_member, name: "on_cpu", scope: !954, file: !955, line: 584, baseType: !181, size: 32, offset: 192)
!965 = !DIDerivedType(tag: DW_TAG_member, name: "wakee_flips", scope: !954, file: !955, line: 589, baseType: !7, size: 32, offset: 224)
!966 = !DIDerivedType(tag: DW_TAG_member, name: "wakee_flip_decay_ts", scope: !954, file: !955, line: 590, baseType: !377, size: 32, offset: 256)
!967 = !DIDerivedType(tag: DW_TAG_member, name: "last_wakee", scope: !954, file: !955, line: 591, baseType: !953, size: 32, offset: 288)
!968 = !DIDerivedType(tag: DW_TAG_member, name: "wake_cpu", scope: !954, file: !955, line: 593, baseType: !181, size: 32, offset: 320)
!969 = !DIDerivedType(tag: DW_TAG_member, name: "on_rq", scope: !954, file: !955, line: 595, baseType: !181, size: 32, offset: 352)
!970 = !DIDerivedType(tag: DW_TAG_member, name: "prio", scope: !954, file: !955, line: 597, baseType: !181, size: 32, offset: 384)
!971 = !DIDerivedType(tag: DW_TAG_member, name: "static_prio", scope: !954, file: !955, line: 598, baseType: !181, size: 32, offset: 416)
!972 = !DIDerivedType(tag: DW_TAG_member, name: "normal_prio", scope: !954, file: !955, line: 599, baseType: !181, size: 32, offset: 448)
!973 = !DIDerivedType(tag: DW_TAG_member, name: "rt_priority", scope: !954, file: !955, line: 600, baseType: !7, size: 32, offset: 480)
!974 = !DIDerivedType(tag: DW_TAG_member, name: "sched_class", scope: !954, file: !955, line: 602, baseType: !975, size: 32, offset: 512)
!975 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !976, size: 32)
!976 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !977)
!977 = !DICompositeType(tag: DW_TAG_structure_type, name: "sched_class", file: !955, line: 602, flags: DIFlagFwdDecl)
!978 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !954, file: !955, line: 603, baseType: !979, size: 1536, offset: 1024)
!979 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_entity", file: !955, line: 417, size: 1536, elements: !980)
!980 = !{!981, !986, !987, !988, !989, !990, !991, !992, !993, !994, !996}
!981 = !DIDerivedType(tag: DW_TAG_member, name: "load", scope: !979, file: !955, line: 419, baseType: !982, size: 64)
!982 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "load_weight", file: !955, line: 315, size: 64, elements: !983)
!983 = !{!984, !985}
!984 = !DIDerivedType(tag: DW_TAG_member, name: "weight", scope: !982, file: !955, line: 316, baseType: !377, size: 32)
!985 = !DIDerivedType(tag: DW_TAG_member, name: "inv_weight", scope: !982, file: !955, line: 317, baseType: !236, size: 32, offset: 32)
!986 = !DIDerivedType(tag: DW_TAG_member, name: "run_node", scope: !979, file: !955, line: 420, baseType: !373, size: 96, align: 32, offset: 64)
!987 = !DIDerivedType(tag: DW_TAG_member, name: "group_node", scope: !979, file: !955, line: 421, baseType: !187, size: 64, offset: 160)
!988 = !DIDerivedType(tag: DW_TAG_member, name: "on_rq", scope: !979, file: !955, line: 422, baseType: !7, size: 32, offset: 224)
!989 = !DIDerivedType(tag: DW_TAG_member, name: "exec_start", scope: !979, file: !955, line: 424, baseType: !473, size: 64, offset: 256)
!990 = !DIDerivedType(tag: DW_TAG_member, name: "sum_exec_runtime", scope: !979, file: !955, line: 425, baseType: !473, size: 64, offset: 320)
!991 = !DIDerivedType(tag: DW_TAG_member, name: "vruntime", scope: !979, file: !955, line: 426, baseType: !473, size: 64, offset: 384)
!992 = !DIDerivedType(tag: DW_TAG_member, name: "prev_sum_exec_runtime", scope: !979, file: !955, line: 427, baseType: !473, size: 64, offset: 448)
!993 = !DIDerivedType(tag: DW_TAG_member, name: "nr_migrations", scope: !979, file: !955, line: 429, baseType: !473, size: 64, offset: 512)
!994 = !DIDerivedType(tag: DW_TAG_member, name: "statistics", scope: !979, file: !955, line: 431, baseType: !995, offset: 576)
!995 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_statistics", file: !955, line: 381, elements: !794)
!996 = !DIDerivedType(tag: DW_TAG_member, name: "avg", scope: !979, file: !955, line: 449, baseType: !997, size: 256, align: 512, offset: 1024)
!997 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_avg", file: !955, line: 372, size: 256, elements: !998)
!998 = !{!999, !1000, !1001, !1002, !1003, !1004}
!999 = !DIDerivedType(tag: DW_TAG_member, name: "last_update_time", scope: !997, file: !955, line: 373, baseType: !473, size: 64)
!1000 = !DIDerivedType(tag: DW_TAG_member, name: "load_sum", scope: !997, file: !955, line: 374, baseType: !473, size: 64, offset: 64)
!1001 = !DIDerivedType(tag: DW_TAG_member, name: "util_sum", scope: !997, file: !955, line: 375, baseType: !236, size: 32, offset: 128)
!1002 = !DIDerivedType(tag: DW_TAG_member, name: "period_contrib", scope: !997, file: !955, line: 376, baseType: !236, size: 32, offset: 160)
!1003 = !DIDerivedType(tag: DW_TAG_member, name: "load_avg", scope: !997, file: !955, line: 377, baseType: !377, size: 32, offset: 192)
!1004 = !DIDerivedType(tag: DW_TAG_member, name: "util_avg", scope: !997, file: !955, line: 378, baseType: !377, size: 32, offset: 224)
!1005 = !DIDerivedType(tag: DW_TAG_member, name: "rt", scope: !954, file: !955, line: 604, baseType: !1006, size: 224, offset: 2560)
!1006 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_rt_entity", file: !955, line: 453, size: 224, elements: !1007)
!1007 = !{!1008, !1009, !1010, !1011, !1012, !1013, !1014}
!1008 = !DIDerivedType(tag: DW_TAG_member, name: "run_list", scope: !1006, file: !955, line: 454, baseType: !187, size: 64)
!1009 = !DIDerivedType(tag: DW_TAG_member, name: "timeout", scope: !1006, file: !955, line: 455, baseType: !377, size: 32, offset: 64)
!1010 = !DIDerivedType(tag: DW_TAG_member, name: "watchdog_stamp", scope: !1006, file: !955, line: 456, baseType: !377, size: 32, offset: 96)
!1011 = !DIDerivedType(tag: DW_TAG_member, name: "time_slice", scope: !1006, file: !955, line: 457, baseType: !7, size: 32, offset: 128)
!1012 = !DIDerivedType(tag: DW_TAG_member, name: "on_rq", scope: !1006, file: !955, line: 458, baseType: !243, size: 16, offset: 160)
!1013 = !DIDerivedType(tag: DW_TAG_member, name: "on_list", scope: !1006, file: !955, line: 459, baseType: !243, size: 16, offset: 176)
!1014 = !DIDerivedType(tag: DW_TAG_member, name: "back", scope: !1006, file: !955, line: 461, baseType: !1015, size: 32, offset: 192)
!1015 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1006, size: 32)
!1016 = !DIDerivedType(tag: DW_TAG_member, name: "dl", scope: !954, file: !955, line: 608, baseType: !1017, size: 1536, offset: 2816)
!1017 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_dl_entity", file: !955, line: 471, size: 1536, elements: !1018)
!1018 = !{!1019, !1020, !1021, !1022, !1023, !1024, !1025, !1027, !1028, !1029, !1030, !1031, !1032, !1033, !1097}
!1019 = !DIDerivedType(tag: DW_TAG_member, name: "rb_node", scope: !1017, file: !955, line: 472, baseType: !373, size: 96, align: 32)
!1020 = !DIDerivedType(tag: DW_TAG_member, name: "dl_runtime", scope: !1017, file: !955, line: 479, baseType: !473, size: 64, offset: 128)
!1021 = !DIDerivedType(tag: DW_TAG_member, name: "dl_deadline", scope: !1017, file: !955, line: 480, baseType: !473, size: 64, offset: 192)
!1022 = !DIDerivedType(tag: DW_TAG_member, name: "dl_period", scope: !1017, file: !955, line: 481, baseType: !473, size: 64, offset: 256)
!1023 = !DIDerivedType(tag: DW_TAG_member, name: "dl_bw", scope: !1017, file: !955, line: 482, baseType: !473, size: 64, offset: 320)
!1024 = !DIDerivedType(tag: DW_TAG_member, name: "dl_density", scope: !1017, file: !955, line: 483, baseType: !473, size: 64, offset: 384)
!1025 = !DIDerivedType(tag: DW_TAG_member, name: "runtime", scope: !1017, file: !955, line: 490, baseType: !1026, size: 64, offset: 448)
!1026 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !237, line: 25, baseType: !470)
!1027 = !DIDerivedType(tag: DW_TAG_member, name: "deadline", scope: !1017, file: !955, line: 491, baseType: !473, size: 64, offset: 512)
!1028 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1017, file: !955, line: 492, baseType: !7, size: 32, offset: 576)
!1029 = !DIDerivedType(tag: DW_TAG_member, name: "dl_throttled", scope: !1017, file: !955, line: 515, baseType: !181, size: 32, offset: 608)
!1030 = !DIDerivedType(tag: DW_TAG_member, name: "dl_boosted", scope: !1017, file: !955, line: 516, baseType: !181, size: 32, offset: 640)
!1031 = !DIDerivedType(tag: DW_TAG_member, name: "dl_yielded", scope: !1017, file: !955, line: 517, baseType: !181, size: 32, offset: 672)
!1032 = !DIDerivedType(tag: DW_TAG_member, name: "dl_non_contending", scope: !1017, file: !955, line: 518, baseType: !181, size: 32, offset: 704)
!1033 = !DIDerivedType(tag: DW_TAG_member, name: "dl_timer", scope: !1017, file: !955, line: 524, baseType: !1034, size: 384, offset: 768)
!1034 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hrtimer", file: !26, line: 93, size: 384, elements: !1035)
!1035 = !{!1036, !1044, !1045, !1050, !1094, !1096}
!1036 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !1034, file: !26, line: 94, baseType: !1037, size: 192)
!1037 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timerqueue_node", file: !1038, line: 9, size: 192, elements: !1039)
!1038 = !DIFile(filename: "./include/linux/timerqueue.h", directory: "/home/swb/ldr-linux")
!1039 = !{!1040, !1041}
!1040 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !1037, file: !1038, line: 10, baseType: !373, size: 96, align: 32)
!1041 = !DIDerivedType(tag: DW_TAG_member, name: "expires", scope: !1037, file: !1038, line: 11, baseType: !1042, size: 64, offset: 128)
!1042 = !DIDerivedType(tag: DW_TAG_typedef, name: "ktime_t", file: !1043, line: 28, baseType: !1026)
!1043 = !DIFile(filename: "./include/linux/ktime.h", directory: "/home/swb/ldr-linux")
!1044 = !DIDerivedType(tag: DW_TAG_member, name: "_softexpires", scope: !1034, file: !26, line: 95, baseType: !1042, size: 64, offset: 192)
!1045 = !DIDerivedType(tag: DW_TAG_member, name: "function", scope: !1034, file: !26, line: 96, baseType: !1046, size: 32, offset: 256)
!1046 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1047, size: 32)
!1047 = !DISubroutineType(types: !1048)
!1048 = !{!25, !1049}
!1049 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1034, size: 32)
!1050 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !1034, file: !26, line: 97, baseType: !1051, size: 32, offset: 288)
!1051 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1052, size: 32)
!1052 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hrtimer_clock_base", file: !26, line: 130, size: 256, align: 256, elements: !1053)
!1053 = !{!1054, !1079, !1080, !1083, !1089, !1093}
!1054 = !DIDerivedType(tag: DW_TAG_member, name: "cpu_base", scope: !1052, file: !26, line: 131, baseType: !1055, size: 32)
!1055 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1056, size: 32)
!1056 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hrtimer_cpu_base", file: !26, line: 174, size: 1536, align: 512, elements: !1057)
!1057 = !{!1058, !1059, !1060, !1061, !1062, !1063, !1064, !1065, !1066, !1067, !1068, !1069, !1070, !1071, !1072, !1073, !1074, !1075}
!1058 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !1056, file: !26, line: 175, baseType: !950, size: 32)
!1059 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !1056, file: !26, line: 176, baseType: !541, size: 32, offset: 32)
!1060 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !1056, file: !26, line: 177, baseType: !1049, size: 32, offset: 64)
!1061 = !DIDerivedType(tag: DW_TAG_member, name: "cpu", scope: !1056, file: !26, line: 178, baseType: !7, size: 32, offset: 96)
!1062 = !DIDerivedType(tag: DW_TAG_member, name: "active_bases", scope: !1056, file: !26, line: 179, baseType: !7, size: 32, offset: 128)
!1063 = !DIDerivedType(tag: DW_TAG_member, name: "clock_was_set_seq", scope: !1056, file: !26, line: 180, baseType: !7, size: 32, offset: 160)
!1064 = !DIDerivedType(tag: DW_TAG_member, name: "migration_enabled", scope: !1056, file: !26, line: 181, baseType: !332, size: 8, offset: 192)
!1065 = !DIDerivedType(tag: DW_TAG_member, name: "nohz_active", scope: !1056, file: !26, line: 182, baseType: !332, size: 8, offset: 200)
!1066 = !DIDerivedType(tag: DW_TAG_member, name: "in_hrtirq", scope: !1056, file: !26, line: 184, baseType: !7, size: 1, offset: 208, flags: DIFlagBitField, extraData: i64 208)
!1067 = !DIDerivedType(tag: DW_TAG_member, name: "hres_active", scope: !1056, file: !26, line: 185, baseType: !7, size: 1, offset: 209, flags: DIFlagBitField, extraData: i64 208)
!1068 = !DIDerivedType(tag: DW_TAG_member, name: "hang_detected", scope: !1056, file: !26, line: 186, baseType: !7, size: 1, offset: 210, flags: DIFlagBitField, extraData: i64 208)
!1069 = !DIDerivedType(tag: DW_TAG_member, name: "expires_next", scope: !1056, file: !26, line: 187, baseType: !1042, size: 64, offset: 256)
!1070 = !DIDerivedType(tag: DW_TAG_member, name: "next_timer", scope: !1056, file: !26, line: 188, baseType: !1049, size: 32, offset: 320)
!1071 = !DIDerivedType(tag: DW_TAG_member, name: "nr_events", scope: !1056, file: !26, line: 189, baseType: !7, size: 32, offset: 352)
!1072 = !DIDerivedType(tag: DW_TAG_member, name: "nr_retries", scope: !1056, file: !26, line: 190, baseType: !7, size: 32, offset: 384)
!1073 = !DIDerivedType(tag: DW_TAG_member, name: "nr_hangs", scope: !1056, file: !26, line: 191, baseType: !7, size: 32, offset: 416)
!1074 = !DIDerivedType(tag: DW_TAG_member, name: "max_hang_time", scope: !1056, file: !26, line: 192, baseType: !7, size: 32, offset: 448)
!1075 = !DIDerivedType(tag: DW_TAG_member, name: "clock_base", scope: !1056, file: !26, line: 194, baseType: !1076, size: 1024, offset: 512)
!1076 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1052, size: 1024, elements: !1077)
!1077 = !{!1078}
!1078 = !DISubrange(count: 4)
!1079 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !1052, file: !26, line: 132, baseType: !181, size: 32, offset: 32)
!1080 = !DIDerivedType(tag: DW_TAG_member, name: "clockid", scope: !1052, file: !26, line: 133, baseType: !1081, size: 32, offset: 64)
!1081 = !DIDerivedType(tag: DW_TAG_typedef, name: "clockid_t", file: !188, line: 27, baseType: !1082)
!1082 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_clockid_t", file: !304, line: 92, baseType: !181)
!1083 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !1052, file: !26, line: 134, baseType: !1084, size: 64, offset: 96)
!1084 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timerqueue_head", file: !1038, line: 14, size: 64, elements: !1085)
!1085 = !{!1086, !1087}
!1086 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1084, file: !1038, line: 15, baseType: !391, size: 32)
!1087 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1084, file: !1038, line: 16, baseType: !1088, size: 32, offset: 32)
!1088 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1037, size: 32)
!1089 = !DIDerivedType(tag: DW_TAG_member, name: "get_time", scope: !1052, file: !26, line: 135, baseType: !1090, size: 32, offset: 160)
!1090 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1091, size: 32)
!1091 = !DISubroutineType(types: !1092)
!1092 = !{!1042}
!1093 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !1052, file: !26, line: 136, baseType: !1042, size: 64, offset: 192)
!1094 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !1034, file: !26, line: 98, baseType: !1095, size: 8, offset: 320)
!1095 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !237, line: 17, baseType: !415)
!1096 = !DIDerivedType(tag: DW_TAG_member, name: "is_rel", scope: !1034, file: !26, line: 99, baseType: !1095, size: 8, offset: 328)
!1097 = !DIDerivedType(tag: DW_TAG_member, name: "inactive_timer", scope: !1017, file: !955, line: 533, baseType: !1034, size: 384, offset: 1152)
!1098 = !DIDerivedType(tag: DW_TAG_member, name: "policy", scope: !954, file: !955, line: 619, baseType: !7, size: 32, offset: 4352)
!1099 = !DIDerivedType(tag: DW_TAG_member, name: "nr_cpus_allowed", scope: !954, file: !955, line: 620, baseType: !181, size: 32, offset: 4384)
!1100 = !DIDerivedType(tag: DW_TAG_member, name: "cpus_allowed", scope: !954, file: !955, line: 621, baseType: !1101, size: 32, offset: 4416)
!1101 = !DIDerivedType(tag: DW_TAG_typedef, name: "cpumask_t", file: !1102, line: 16, baseType: !1103)
!1102 = !DIFile(filename: "./include/linux/cpumask.h", directory: "/home/swb/ldr-linux")
!1103 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cpumask", file: !1102, line: 16, size: 32, elements: !1104)
!1104 = !{!1105}
!1105 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !1103, file: !1102, line: 16, baseType: !1106, size: 32)
!1106 = !DICompositeType(tag: DW_TAG_array_type, baseType: !377, size: 32, elements: !1107)
!1107 = !{!1108}
!1108 = !DISubrange(count: 1)
!1109 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_read_lock_nesting", scope: !954, file: !955, line: 624, baseType: !181, size: 32, offset: 4448)
!1110 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_read_unlock_special", scope: !954, file: !955, line: 625, baseType: !1111, size: 32, offset: 4480)
!1111 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "rcu_special", file: !955, line: 536, size: 32, elements: !1112)
!1112 = !{!1113, !1120}
!1113 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !1111, file: !955, line: 544, baseType: !1114, size: 32)
!1114 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1111, file: !955, line: 537, size: 32, elements: !1115)
!1115 = !{!1116, !1117, !1118, !1119}
!1116 = !DIDerivedType(tag: DW_TAG_member, name: "blocked", scope: !1114, file: !955, line: 538, baseType: !1095, size: 8)
!1117 = !DIDerivedType(tag: DW_TAG_member, name: "need_qs", scope: !1114, file: !955, line: 539, baseType: !1095, size: 8, offset: 8)
!1118 = !DIDerivedType(tag: DW_TAG_member, name: "exp_need_qs", scope: !1114, file: !955, line: 540, baseType: !1095, size: 8, offset: 16)
!1119 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1114, file: !955, line: 543, baseType: !1095, size: 8, offset: 24)
!1120 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !1111, file: !955, line: 545, baseType: !236, size: 32)
!1121 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_node_entry", scope: !954, file: !955, line: 626, baseType: !187, size: 64, offset: 4512)
!1122 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_blocked_node", scope: !954, file: !955, line: 627, baseType: !1123, size: 32, offset: 4576)
!1123 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1124, size: 32)
!1124 = !DICompositeType(tag: DW_TAG_structure_type, name: "rcu_node", file: !955, line: 46, flags: DIFlagFwdDecl)
!1125 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_tasks_nvcsw", scope: !954, file: !955, line: 631, baseType: !377, size: 32, offset: 4608)
!1126 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_tasks_holdout", scope: !954, file: !955, line: 632, baseType: !1095, size: 8, offset: 4640)
!1127 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_tasks_idx", scope: !954, file: !955, line: 633, baseType: !1095, size: 8, offset: 4648)
!1128 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_tasks_idle_cpu", scope: !954, file: !955, line: 634, baseType: !181, size: 32, offset: 4672)
!1129 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_tasks_holdout_list", scope: !954, file: !955, line: 635, baseType: !187, size: 64, offset: 4704)
!1130 = !DIDerivedType(tag: DW_TAG_member, name: "sched_info", scope: !954, file: !955, line: 638, baseType: !1131, offset: 4768)
!1131 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_info", file: !955, line: 284, elements: !794)
!1132 = !DIDerivedType(tag: DW_TAG_member, name: "tasks", scope: !954, file: !955, line: 640, baseType: !187, size: 64, offset: 4768)
!1133 = !DIDerivedType(tag: DW_TAG_member, name: "pushable_tasks", scope: !954, file: !955, line: 642, baseType: !1134, size: 160, offset: 4832)
!1134 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "plist_node", file: !1135, line: 85, size: 160, elements: !1136)
!1135 = !DIFile(filename: "./include/linux/plist.h", directory: "/home/swb/ldr-linux")
!1136 = !{!1137, !1138, !1139}
!1137 = !DIDerivedType(tag: DW_TAG_member, name: "prio", scope: !1134, file: !1135, line: 86, baseType: !181, size: 32)
!1138 = !DIDerivedType(tag: DW_TAG_member, name: "prio_list", scope: !1134, file: !1135, line: 87, baseType: !187, size: 64, offset: 32)
!1139 = !DIDerivedType(tag: DW_TAG_member, name: "node_list", scope: !1134, file: !1135, line: 88, baseType: !187, size: 64, offset: 96)
!1140 = !DIDerivedType(tag: DW_TAG_member, name: "pushable_dl_tasks", scope: !954, file: !955, line: 643, baseType: !373, size: 96, align: 32, offset: 4992)
!1141 = !DIDerivedType(tag: DW_TAG_member, name: "mm", scope: !954, file: !955, line: 646, baseType: !1142, size: 32, offset: 5088)
!1142 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1143, size: 32)
!1143 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mm_struct", file: !924, line: 354, size: 3584, elements: !1144)
!1144 = !{!1145, !1180, !1181, !1182, !1186, !1187, !1188, !1189, !1190, !1195, !1196, !1197, !1198, !1199, !1200, !1201, !1202, !1203, !1204, !1205, !1206, !1207, !1208, !1209, !1210, !1211, !1212, !1213, !1214, !1215, !1216, !1217, !1218, !1219, !1220, !1221, !1222, !1226, !1232, !1235, !1238, !1252, !1253, !1276, !1277, !1278, !1281, !1282, !1285, !1286, !1287, !1290}
!1145 = !DIDerivedType(tag: DW_TAG_member, name: "mmap", scope: !1143, file: !924, line: 355, baseType: !1146, size: 32)
!1146 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1147, size: 32)
!1147 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vm_area_struct", file: !924, line: 278, size: 736, elements: !1148)
!1148 = !{!1149, !1150, !1151, !1152, !1153, !1154, !1155, !1156, !1160, !1161, !1166, !1167, !1170, !1174, !1175, !1176, !1177, !1178}
!1149 = !DIDerivedType(tag: DW_TAG_member, name: "vm_start", scope: !1147, file: !924, line: 281, baseType: !377, size: 32)
!1150 = !DIDerivedType(tag: DW_TAG_member, name: "vm_end", scope: !1147, file: !924, line: 282, baseType: !377, size: 32, offset: 32)
!1151 = !DIDerivedType(tag: DW_TAG_member, name: "vm_next", scope: !1147, file: !924, line: 286, baseType: !1146, size: 32, offset: 64)
!1152 = !DIDerivedType(tag: DW_TAG_member, name: "vm_prev", scope: !1147, file: !924, line: 286, baseType: !1146, size: 32, offset: 96)
!1153 = !DIDerivedType(tag: DW_TAG_member, name: "vm_rb", scope: !1147, file: !924, line: 288, baseType: !373, size: 96, align: 32, offset: 128)
!1154 = !DIDerivedType(tag: DW_TAG_member, name: "rb_subtree_gap", scope: !1147, file: !924, line: 296, baseType: !377, size: 32, offset: 224)
!1155 = !DIDerivedType(tag: DW_TAG_member, name: "vm_mm", scope: !1147, file: !924, line: 300, baseType: !1142, size: 32, offset: 256)
!1156 = !DIDerivedType(tag: DW_TAG_member, name: "vm_page_prot", scope: !1147, file: !924, line: 301, baseType: !1157, size: 32, offset: 288)
!1157 = !DIDerivedType(tag: DW_TAG_typedef, name: "pgprot_t", file: !1158, line: 54, baseType: !1159)
!1158 = !DIFile(filename: "./arch/arm/include/asm/pgtable-2level-types.h", directory: "/home/swb/ldr-linux")
!1159 = !DIDerivedType(tag: DW_TAG_typedef, name: "pteval_t", file: !1158, line: 24, baseType: !236)
!1160 = !DIDerivedType(tag: DW_TAG_member, name: "vm_flags", scope: !1147, file: !924, line: 302, baseType: !377, size: 32, offset: 320)
!1161 = !DIDerivedType(tag: DW_TAG_member, name: "shared", scope: !1147, file: !924, line: 311, baseType: !1162, size: 128, offset: 352)
!1162 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1147, file: !924, line: 308, size: 128, elements: !1163)
!1163 = !{!1164, !1165}
!1164 = !DIDerivedType(tag: DW_TAG_member, name: "rb", scope: !1162, file: !924, line: 309, baseType: !373, size: 96, align: 32)
!1165 = !DIDerivedType(tag: DW_TAG_member, name: "rb_subtree_last", scope: !1162, file: !924, line: 310, baseType: !377, size: 32, offset: 96)
!1166 = !DIDerivedType(tag: DW_TAG_member, name: "anon_vma_chain", scope: !1147, file: !924, line: 319, baseType: !187, size: 64, offset: 480)
!1167 = !DIDerivedType(tag: DW_TAG_member, name: "anon_vma", scope: !1147, file: !924, line: 321, baseType: !1168, size: 32, offset: 544)
!1168 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1169, size: 32)
!1169 = !DICompositeType(tag: DW_TAG_structure_type, name: "anon_vma", file: !924, line: 321, flags: DIFlagFwdDecl)
!1170 = !DIDerivedType(tag: DW_TAG_member, name: "vm_ops", scope: !1147, file: !924, line: 324, baseType: !1171, size: 32, offset: 576)
!1171 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1172, size: 32)
!1172 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1173)
!1173 = !DICompositeType(tag: DW_TAG_structure_type, name: "vm_operations_struct", file: !362, line: 214, flags: DIFlagFwdDecl)
!1174 = !DIDerivedType(tag: DW_TAG_member, name: "vm_pgoff", scope: !1147, file: !924, line: 327, baseType: !377, size: 32, offset: 608)
!1175 = !DIDerivedType(tag: DW_TAG_member, name: "vm_file", scope: !1147, file: !924, line: 329, baseType: !684, size: 32, offset: 640)
!1176 = !DIDerivedType(tag: DW_TAG_member, name: "vm_private_data", scope: !1147, file: !924, line: 330, baseType: !338, size: 32, offset: 672)
!1177 = !DIDerivedType(tag: DW_TAG_member, name: "swap_readahead_info", scope: !1147, file: !924, line: 332, baseType: !480, size: 32, offset: 704)
!1178 = !DIDerivedType(tag: DW_TAG_member, name: "vm_userfaultfd_ctx", scope: !1147, file: !924, line: 339, baseType: !1179, offset: 736)
!1179 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vm_userfaultfd_ctx", file: !924, line: 269, elements: !794)
!1180 = !DIDerivedType(tag: DW_TAG_member, name: "mm_rb", scope: !1143, file: !924, line: 356, baseType: !391, size: 32, offset: 32)
!1181 = !DIDerivedType(tag: DW_TAG_member, name: "vmacache_seqnum", scope: !1143, file: !924, line: 357, baseType: !473, size: 64, offset: 64)
!1182 = !DIDerivedType(tag: DW_TAG_member, name: "get_unmapped_area", scope: !1143, file: !924, line: 359, baseType: !1183, size: 32, offset: 128)
!1183 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1184, size: 32)
!1184 = !DISubroutineType(types: !1185)
!1185 = !{!377, !684, !377, !377, !377, !377}
!1186 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_base", scope: !1143, file: !924, line: 363, baseType: !377, size: 32, offset: 160)
!1187 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_legacy_base", scope: !1143, file: !924, line: 364, baseType: !377, size: 32, offset: 192)
!1188 = !DIDerivedType(tag: DW_TAG_member, name: "task_size", scope: !1143, file: !924, line: 370, baseType: !377, size: 32, offset: 224)
!1189 = !DIDerivedType(tag: DW_TAG_member, name: "highest_vm_end", scope: !1143, file: !924, line: 371, baseType: !377, size: 32, offset: 256)
!1190 = !DIDerivedType(tag: DW_TAG_member, name: "pgd", scope: !1143, file: !924, line: 372, baseType: !1191, size: 32, offset: 288)
!1191 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1192, size: 32)
!1192 = !DIDerivedType(tag: DW_TAG_typedef, name: "pgd_t", file: !1158, line: 53, baseType: !1193)
!1193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1194, size: 64, elements: !738)
!1194 = !DIDerivedType(tag: DW_TAG_typedef, name: "pmdval_t", file: !1158, line: 25, baseType: !236)
!1195 = !DIDerivedType(tag: DW_TAG_member, name: "mm_users", scope: !1143, file: !924, line: 383, baseType: !365, size: 32, offset: 320)
!1196 = !DIDerivedType(tag: DW_TAG_member, name: "mm_count", scope: !1143, file: !924, line: 392, baseType: !365, size: 32, offset: 352)
!1197 = !DIDerivedType(tag: DW_TAG_member, name: "nr_ptes", scope: !1143, file: !924, line: 394, baseType: !480, size: 32, offset: 384)
!1198 = !DIDerivedType(tag: DW_TAG_member, name: "map_count", scope: !1143, file: !924, line: 398, baseType: !181, size: 32, offset: 416)
!1199 = !DIDerivedType(tag: DW_TAG_member, name: "page_table_lock", scope: !1143, file: !924, line: 400, baseType: !217, size: 32, offset: 448)
!1200 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_sem", scope: !1143, file: !924, line: 401, baseType: !944, size: 192, offset: 480)
!1201 = !DIDerivedType(tag: DW_TAG_member, name: "mmlist", scope: !1143, file: !924, line: 403, baseType: !187, size: 64, offset: 672)
!1202 = !DIDerivedType(tag: DW_TAG_member, name: "hiwater_rss", scope: !1143, file: !924, line: 409, baseType: !377, size: 32, offset: 736)
!1203 = !DIDerivedType(tag: DW_TAG_member, name: "hiwater_vm", scope: !1143, file: !924, line: 410, baseType: !377, size: 32, offset: 768)
!1204 = !DIDerivedType(tag: DW_TAG_member, name: "total_vm", scope: !1143, file: !924, line: 412, baseType: !377, size: 32, offset: 800)
!1205 = !DIDerivedType(tag: DW_TAG_member, name: "locked_vm", scope: !1143, file: !924, line: 413, baseType: !377, size: 32, offset: 832)
!1206 = !DIDerivedType(tag: DW_TAG_member, name: "pinned_vm", scope: !1143, file: !924, line: 414, baseType: !377, size: 32, offset: 864)
!1207 = !DIDerivedType(tag: DW_TAG_member, name: "data_vm", scope: !1143, file: !924, line: 415, baseType: !377, size: 32, offset: 896)
!1208 = !DIDerivedType(tag: DW_TAG_member, name: "exec_vm", scope: !1143, file: !924, line: 416, baseType: !377, size: 32, offset: 928)
!1209 = !DIDerivedType(tag: DW_TAG_member, name: "stack_vm", scope: !1143, file: !924, line: 417, baseType: !377, size: 32, offset: 960)
!1210 = !DIDerivedType(tag: DW_TAG_member, name: "def_flags", scope: !1143, file: !924, line: 418, baseType: !377, size: 32, offset: 992)
!1211 = !DIDerivedType(tag: DW_TAG_member, name: "start_code", scope: !1143, file: !924, line: 419, baseType: !377, size: 32, offset: 1024)
!1212 = !DIDerivedType(tag: DW_TAG_member, name: "end_code", scope: !1143, file: !924, line: 419, baseType: !377, size: 32, offset: 1056)
!1213 = !DIDerivedType(tag: DW_TAG_member, name: "start_data", scope: !1143, file: !924, line: 419, baseType: !377, size: 32, offset: 1088)
!1214 = !DIDerivedType(tag: DW_TAG_member, name: "end_data", scope: !1143, file: !924, line: 419, baseType: !377, size: 32, offset: 1120)
!1215 = !DIDerivedType(tag: DW_TAG_member, name: "start_brk", scope: !1143, file: !924, line: 420, baseType: !377, size: 32, offset: 1152)
!1216 = !DIDerivedType(tag: DW_TAG_member, name: "brk", scope: !1143, file: !924, line: 420, baseType: !377, size: 32, offset: 1184)
!1217 = !DIDerivedType(tag: DW_TAG_member, name: "start_stack", scope: !1143, file: !924, line: 420, baseType: !377, size: 32, offset: 1216)
!1218 = !DIDerivedType(tag: DW_TAG_member, name: "arg_start", scope: !1143, file: !924, line: 421, baseType: !377, size: 32, offset: 1248)
!1219 = !DIDerivedType(tag: DW_TAG_member, name: "arg_end", scope: !1143, file: !924, line: 421, baseType: !377, size: 32, offset: 1280)
!1220 = !DIDerivedType(tag: DW_TAG_member, name: "env_start", scope: !1143, file: !924, line: 421, baseType: !377, size: 32, offset: 1312)
!1221 = !DIDerivedType(tag: DW_TAG_member, name: "env_end", scope: !1143, file: !924, line: 421, baseType: !377, size: 32, offset: 1344)
!1222 = !DIDerivedType(tag: DW_TAG_member, name: "saved_auxv", scope: !1143, file: !924, line: 423, baseType: !1223, size: 1344, offset: 1376)
!1223 = !DICompositeType(tag: DW_TAG_array_type, baseType: !377, size: 1344, elements: !1224)
!1224 = !{!1225}
!1225 = !DISubrange(count: 42)
!1226 = !DIDerivedType(tag: DW_TAG_member, name: "rss_stat", scope: !1143, file: !924, line: 429, baseType: !1227, size: 128, offset: 2720)
!1227 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mm_rss_stat", file: !1228, line: 56, size: 128, elements: !1229)
!1228 = !DIFile(filename: "./include/linux/mm_types_task.h", directory: "/home/swb/ldr-linux")
!1229 = !{!1230}
!1230 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1227, file: !1228, line: 57, baseType: !1231, size: 128)
!1231 = !DICompositeType(tag: DW_TAG_array_type, baseType: !480, size: 128, elements: !1077)
!1232 = !DIDerivedType(tag: DW_TAG_member, name: "binfmt", scope: !1143, file: !924, line: 431, baseType: !1233, size: 32, offset: 2848)
!1233 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1234, size: 32)
!1234 = !DICompositeType(tag: DW_TAG_structure_type, name: "linux_binfmt", file: !924, line: 431, flags: DIFlagFwdDecl)
!1235 = !DIDerivedType(tag: DW_TAG_member, name: "cpu_vm_mask_var", scope: !1143, file: !924, line: 433, baseType: !1236, size: 32, offset: 2880)
!1236 = !DIDerivedType(tag: DW_TAG_typedef, name: "cpumask_var_t", file: !1102, line: 694, baseType: !1237)
!1237 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1103, size: 32, elements: !1107)
!1238 = !DIDerivedType(tag: DW_TAG_member, name: "context", scope: !1143, file: !924, line: 436, baseType: !1239, size: 192, offset: 2944)
!1239 = !DIDerivedType(tag: DW_TAG_typedef, name: "mm_context_t", file: !1240, line: 18, baseType: !1241)
!1240 = !DIFile(filename: "./arch/arm/include/asm/mmu.h", directory: "/home/swb/ldr-linux")
!1241 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1240, line: 7, size: 192, elements: !1242)
!1242 = !{!1243, !1249, !1250, !1251}
!1243 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1241, file: !1240, line: 9, baseType: !1244, size: 64)
!1244 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic64_t", file: !1245, line: 271, baseType: !1246)
!1245 = !DIFile(filename: "./arch/arm/include/asm/atomic.h", directory: "/home/swb/ldr-linux")
!1246 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1245, line: 269, size: 64, elements: !1247)
!1247 = !{!1248}
!1248 = !DIDerivedType(tag: DW_TAG_member, name: "counter", scope: !1246, file: !1245, line: 270, baseType: !470, size: 64)
!1249 = !DIDerivedType(tag: DW_TAG_member, name: "vmalloc_seq", scope: !1241, file: !1240, line: 13, baseType: !7, size: 32, offset: 64)
!1250 = !DIDerivedType(tag: DW_TAG_member, name: "sigpage", scope: !1241, file: !1240, line: 14, baseType: !377, size: 32, offset: 96)
!1251 = !DIDerivedType(tag: DW_TAG_member, name: "vdso", scope: !1241, file: !1240, line: 16, baseType: !377, size: 32, offset: 128)
!1252 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1143, file: !924, line: 438, baseType: !377, size: 32, offset: 3136)
!1253 = !DIDerivedType(tag: DW_TAG_member, name: "core_state", scope: !1143, file: !924, line: 440, baseType: !1254, size: 32, offset: 3168)
!1254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1255, size: 32)
!1255 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "core_state", file: !924, line: 347, size: 224, elements: !1256)
!1256 = !{!1257, !1258, !1264}
!1257 = !DIDerivedType(tag: DW_TAG_member, name: "nr_threads", scope: !1255, file: !924, line: 348, baseType: !365, size: 32)
!1258 = !DIDerivedType(tag: DW_TAG_member, name: "dumper", scope: !1255, file: !924, line: 349, baseType: !1259, size: 64, offset: 32)
!1259 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "core_thread", file: !924, line: 342, size: 64, elements: !1260)
!1260 = !{!1261, !1262}
!1261 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !1259, file: !924, line: 343, baseType: !953, size: 32)
!1262 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1259, file: !924, line: 344, baseType: !1263, size: 32, offset: 32)
!1263 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1259, size: 32)
!1264 = !DIDerivedType(tag: DW_TAG_member, name: "startup", scope: !1255, file: !924, line: 350, baseType: !1265, size: 128, offset: 96)
!1265 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "completion", file: !1266, line: 29, size: 128, elements: !1267)
!1266 = !DIFile(filename: "./include/linux/completion.h", directory: "/home/swb/ldr-linux")
!1267 = !{!1268, !1269}
!1268 = !DIDerivedType(tag: DW_TAG_member, name: "done", scope: !1265, file: !1266, line: 30, baseType: !7, size: 32)
!1269 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !1265, file: !1266, line: 31, baseType: !1270, size: 96, offset: 32)
!1270 = !DIDerivedType(tag: DW_TAG_typedef, name: "wait_queue_head_t", file: !1271, line: 38, baseType: !1272)
!1271 = !DIFile(filename: "./include/linux/wait.h", directory: "/home/swb/ldr-linux")
!1272 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "wait_queue_head", file: !1271, line: 34, size: 96, elements: !1273)
!1273 = !{!1274, !1275}
!1274 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !1272, file: !1271, line: 35, baseType: !217, size: 32)
!1275 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1272, file: !1271, line: 36, baseType: !187, size: 64, offset: 32)
!1276 = !DIDerivedType(tag: DW_TAG_member, name: "membarrier_state", scope: !1143, file: !924, line: 442, baseType: !365, size: 32, offset: 3200)
!1277 = !DIDerivedType(tag: DW_TAG_member, name: "ioctx_lock", scope: !1143, file: !924, line: 445, baseType: !217, size: 32, offset: 3232)
!1278 = !DIDerivedType(tag: DW_TAG_member, name: "ioctx_table", scope: !1143, file: !924, line: 446, baseType: !1279, size: 32, offset: 3264)
!1279 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1280, size: 32)
!1280 = !DICompositeType(tag: DW_TAG_structure_type, name: "kioctx_table", file: !924, line: 353, flags: DIFlagFwdDecl)
!1281 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !1143, file: !924, line: 459, baseType: !953, size: 32, offset: 3296)
!1282 = !DIDerivedType(tag: DW_TAG_member, name: "user_ns", scope: !1143, file: !924, line: 461, baseType: !1283, size: 32, offset: 3328)
!1283 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1284, size: 32)
!1284 = !DICompositeType(tag: DW_TAG_structure_type, name: "user_namespace", file: !578, line: 18, flags: DIFlagFwdDecl)
!1285 = !DIDerivedType(tag: DW_TAG_member, name: "exe_file", scope: !1143, file: !924, line: 464, baseType: !684, size: 32, offset: 3360)
!1286 = !DIDerivedType(tag: DW_TAG_member, name: "tlb_flush_pending", scope: !1143, file: !924, line: 493, baseType: !365, size: 32, offset: 3392)
!1287 = !DIDerivedType(tag: DW_TAG_member, name: "uprobes_state", scope: !1143, file: !924, line: 498, baseType: !1288, offset: 3424)
!1288 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "uprobes_state", file: !1289, line: 153, elements: !794)
!1289 = !DIFile(filename: "./include/linux/uprobes.h", directory: "/home/swb/ldr-linux")
!1290 = !DIDerivedType(tag: DW_TAG_member, name: "async_put_work", scope: !1143, file: !924, line: 502, baseType: !1291, size: 128, offset: 3424)
!1291 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "work_struct", file: !1292, line: 101, size: 128, elements: !1293)
!1292 = !DIFile(filename: "./include/linux/workqueue.h", directory: "/home/swb/ldr-linux")
!1293 = !{!1294, !1295, !1296}
!1294 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1291, file: !1292, line: 102, baseType: !480, size: 32)
!1295 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !1291, file: !1292, line: 103, baseType: !187, size: 64, offset: 32)
!1296 = !DIDerivedType(tag: DW_TAG_member, name: "func", scope: !1291, file: !1292, line: 104, baseType: !1297, size: 32, offset: 96)
!1297 = !DIDerivedType(tag: DW_TAG_typedef, name: "work_func_t", file: !1292, line: 20, baseType: !1298)
!1298 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1299, size: 32)
!1299 = !DISubroutineType(types: !1300)
!1300 = !{null, !1301}
!1301 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1291, size: 32)
!1302 = !DIDerivedType(tag: DW_TAG_member, name: "active_mm", scope: !954, file: !955, line: 647, baseType: !1142, size: 32, offset: 5120)
!1303 = !DIDerivedType(tag: DW_TAG_member, name: "vmacache", scope: !954, file: !955, line: 650, baseType: !1304, size: 192, offset: 5184)
!1304 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vmacache", file: !1228, line: 34, size: 192, elements: !1305)
!1305 = !{!1306, !1307}
!1306 = !DIDerivedType(tag: DW_TAG_member, name: "seqnum", scope: !1304, file: !1228, line: 35, baseType: !473, size: 64)
!1307 = !DIDerivedType(tag: DW_TAG_member, name: "vmas", scope: !1304, file: !1228, line: 36, baseType: !1308, size: 128, offset: 64)
!1308 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1146, size: 128, elements: !1077)
!1309 = !DIDerivedType(tag: DW_TAG_member, name: "rss_stat", scope: !954, file: !955, line: 653, baseType: !1310, size: 160, offset: 5376)
!1310 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "task_rss_stat", file: !1228, line: 50, size: 160, elements: !1311)
!1311 = !{!1312, !1313}
!1312 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !1310, file: !1228, line: 51, baseType: !181, size: 32)
!1313 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1310, file: !1228, line: 52, baseType: !1314, size: 128, offset: 32)
!1314 = !DICompositeType(tag: DW_TAG_array_type, baseType: !181, size: 128, elements: !1077)
!1315 = !DIDerivedType(tag: DW_TAG_member, name: "exit_state", scope: !954, file: !955, line: 655, baseType: !181, size: 32, offset: 5536)
!1316 = !DIDerivedType(tag: DW_TAG_member, name: "exit_code", scope: !954, file: !955, line: 656, baseType: !181, size: 32, offset: 5568)
!1317 = !DIDerivedType(tag: DW_TAG_member, name: "exit_signal", scope: !954, file: !955, line: 657, baseType: !181, size: 32, offset: 5600)
!1318 = !DIDerivedType(tag: DW_TAG_member, name: "pdeath_signal", scope: !954, file: !955, line: 659, baseType: !181, size: 32, offset: 5632)
!1319 = !DIDerivedType(tag: DW_TAG_member, name: "jobctl", scope: !954, file: !955, line: 661, baseType: !377, size: 32, offset: 5664)
!1320 = !DIDerivedType(tag: DW_TAG_member, name: "personality", scope: !954, file: !955, line: 664, baseType: !7, size: 32, offset: 5696)
!1321 = !DIDerivedType(tag: DW_TAG_member, name: "sched_reset_on_fork", scope: !954, file: !955, line: 667, baseType: !7, size: 1, offset: 5728, flags: DIFlagBitField, extraData: i64 5728)
!1322 = !DIDerivedType(tag: DW_TAG_member, name: "sched_contributes_to_load", scope: !954, file: !955, line: 668, baseType: !7, size: 1, offset: 5729, flags: DIFlagBitField, extraData: i64 5728)
!1323 = !DIDerivedType(tag: DW_TAG_member, name: "sched_migrated", scope: !954, file: !955, line: 669, baseType: !7, size: 1, offset: 5730, flags: DIFlagBitField, extraData: i64 5728)
!1324 = !DIDerivedType(tag: DW_TAG_member, name: "sched_remote_wakeup", scope: !954, file: !955, line: 670, baseType: !7, size: 1, offset: 5731, flags: DIFlagBitField, extraData: i64 5728)
!1325 = !DIDerivedType(tag: DW_TAG_member, name: "in_execve", scope: !954, file: !955, line: 677, baseType: !7, size: 1, offset: 5760, flags: DIFlagBitField, extraData: i64 5760)
!1326 = !DIDerivedType(tag: DW_TAG_member, name: "in_iowait", scope: !954, file: !955, line: 678, baseType: !7, size: 1, offset: 5761, flags: DIFlagBitField, extraData: i64 5760)
!1327 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_may_oom", scope: !954, file: !955, line: 683, baseType: !7, size: 1, offset: 5762, flags: DIFlagBitField, extraData: i64 5760)
!1328 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_kmem_skip_account", scope: !954, file: !955, line: 685, baseType: !7, size: 1, offset: 5763, flags: DIFlagBitField, extraData: i64 5760)
!1329 = !DIDerivedType(tag: DW_TAG_member, name: "no_cgroup_migration", scope: !954, file: !955, line: 693, baseType: !7, size: 1, offset: 5764, flags: DIFlagBitField, extraData: i64 5760)
!1330 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_flags", scope: !954, file: !955, line: 696, baseType: !377, size: 32, offset: 5792)
!1331 = !DIDerivedType(tag: DW_TAG_member, name: "restart_block", scope: !954, file: !955, line: 698, baseType: !1332, size: 320, offset: 5824)
!1332 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "restart_block", file: !31, line: 26, size: 320, elements: !1333)
!1333 = !{!1334, !1339}
!1334 = !DIDerivedType(tag: DW_TAG_member, name: "fn", scope: !1332, file: !31, line: 27, baseType: !1335, size: 32)
!1335 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1336, size: 32)
!1336 = !DISubroutineType(types: !1337)
!1337 = !{!679, !1338}
!1338 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1332, size: 32)
!1339 = !DIDerivedType(tag: DW_TAG_member, scope: !1332, file: !31, line: 28, baseType: !1340, size: 256, offset: 64)
!1340 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1332, file: !31, line: 28, size: 256, elements: !1341)
!1341 = !{!1342, !1352, !1362}
!1342 = !DIDerivedType(tag: DW_TAG_member, name: "futex", scope: !1340, file: !31, line: 37, baseType: !1343, size: 256)
!1343 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1340, file: !31, line: 30, size: 256, elements: !1344)
!1344 = !{!1345, !1347, !1348, !1349, !1350, !1351}
!1345 = !DIDerivedType(tag: DW_TAG_member, name: "uaddr", scope: !1343, file: !31, line: 31, baseType: !1346, size: 32)
!1346 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !236, size: 32)
!1347 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !1343, file: !31, line: 32, baseType: !236, size: 32, offset: 32)
!1348 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1343, file: !31, line: 33, baseType: !236, size: 32, offset: 64)
!1349 = !DIDerivedType(tag: DW_TAG_member, name: "bitset", scope: !1343, file: !31, line: 34, baseType: !236, size: 32, offset: 96)
!1350 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !1343, file: !31, line: 35, baseType: !473, size: 64, offset: 128)
!1351 = !DIDerivedType(tag: DW_TAG_member, name: "uaddr2", scope: !1343, file: !31, line: 36, baseType: !1346, size: 32, offset: 192)
!1352 = !DIDerivedType(tag: DW_TAG_member, name: "nanosleep", scope: !1340, file: !31, line: 49, baseType: !1353, size: 192)
!1353 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1340, file: !31, line: 39, size: 192, elements: !1354)
!1354 = !{!1355, !1356, !1357, !1361}
!1355 = !DIDerivedType(tag: DW_TAG_member, name: "clockid", scope: !1353, file: !31, line: 40, baseType: !1081, size: 32)
!1356 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !1353, file: !31, line: 41, baseType: !30, size: 32, offset: 32)
!1357 = !DIDerivedType(tag: DW_TAG_member, scope: !1353, file: !31, line: 42, baseType: !1358, size: 32, offset: 64)
!1358 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1353, file: !31, line: 42, size: 32, elements: !1359)
!1359 = !{!1360}
!1360 = !DIDerivedType(tag: DW_TAG_member, name: "rmtp", scope: !1358, file: !31, line: 43, baseType: !746, size: 32)
!1361 = !DIDerivedType(tag: DW_TAG_member, name: "expires", scope: !1353, file: !31, line: 48, baseType: !473, size: 64, offset: 128)
!1362 = !DIDerivedType(tag: DW_TAG_member, name: "poll", scope: !1340, file: !31, line: 57, baseType: !1363, size: 160)
!1363 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1340, file: !31, line: 51, size: 160, elements: !1364)
!1364 = !{!1365, !1368, !1369, !1370, !1371}
!1365 = !DIDerivedType(tag: DW_TAG_member, name: "ufds", scope: !1363, file: !31, line: 52, baseType: !1366, size: 32)
!1366 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1367, size: 32)
!1367 = !DICompositeType(tag: DW_TAG_structure_type, name: "pollfd", file: !31, line: 13, flags: DIFlagFwdDecl)
!1368 = !DIDerivedType(tag: DW_TAG_member, name: "nfds", scope: !1363, file: !31, line: 53, baseType: !181, size: 32, offset: 32)
!1369 = !DIDerivedType(tag: DW_TAG_member, name: "has_timeout", scope: !1363, file: !31, line: 54, baseType: !181, size: 32, offset: 64)
!1370 = !DIDerivedType(tag: DW_TAG_member, name: "tv_sec", scope: !1363, file: !31, line: 55, baseType: !377, size: 32, offset: 96)
!1371 = !DIDerivedType(tag: DW_TAG_member, name: "tv_nsec", scope: !1363, file: !31, line: 56, baseType: !377, size: 32, offset: 128)
!1372 = !DIDerivedType(tag: DW_TAG_member, name: "pid", scope: !954, file: !955, line: 700, baseType: !1373, size: 32, offset: 6144)
!1373 = !DIDerivedType(tag: DW_TAG_typedef, name: "pid_t", file: !188, line: 22, baseType: !1374)
!1374 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_pid_t", file: !304, line: 28, baseType: !181)
!1375 = !DIDerivedType(tag: DW_TAG_member, name: "tgid", scope: !954, file: !955, line: 701, baseType: !1373, size: 32, offset: 6176)
!1376 = !DIDerivedType(tag: DW_TAG_member, name: "real_parent", scope: !954, file: !955, line: 714, baseType: !953, size: 32, offset: 6208)
!1377 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !954, file: !955, line: 717, baseType: !953, size: 32, offset: 6240)
!1378 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !954, file: !955, line: 722, baseType: !187, size: 64, offset: 6272)
!1379 = !DIDerivedType(tag: DW_TAG_member, name: "sibling", scope: !954, file: !955, line: 723, baseType: !187, size: 64, offset: 6336)
!1380 = !DIDerivedType(tag: DW_TAG_member, name: "group_leader", scope: !954, file: !955, line: 724, baseType: !953, size: 32, offset: 6400)
!1381 = !DIDerivedType(tag: DW_TAG_member, name: "ptraced", scope: !954, file: !955, line: 732, baseType: !187, size: 64, offset: 6432)
!1382 = !DIDerivedType(tag: DW_TAG_member, name: "ptrace_entry", scope: !954, file: !955, line: 733, baseType: !187, size: 64, offset: 6496)
!1383 = !DIDerivedType(tag: DW_TAG_member, name: "pids", scope: !954, file: !955, line: 736, baseType: !1384, size: 288, offset: 6560)
!1384 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1385, size: 288, elements: !272)
!1385 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "pid_link", file: !58, line: 72, size: 96, elements: !1386)
!1386 = !{!1387, !1388}
!1387 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !1385, file: !58, line: 74, baseType: !786, size: 64)
!1388 = !DIDerivedType(tag: DW_TAG_member, name: "pid", scope: !1385, file: !58, line: 75, baseType: !1389, size: 32, offset: 64)
!1389 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1390, size: 32)
!1390 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "pid", file: !58, line: 60, size: 352, elements: !1391)
!1391 = !{!1392, !1393, !1394, !1396, !1397}
!1392 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1390, file: !58, line: 62, baseType: !365, size: 32)
!1393 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !1390, file: !58, line: 63, baseType: !7, size: 32, offset: 32)
!1394 = !DIDerivedType(tag: DW_TAG_member, name: "tasks", scope: !1390, file: !58, line: 65, baseType: !1395, size: 96, offset: 64)
!1395 = !DICompositeType(tag: DW_TAG_array_type, baseType: !782, size: 96, elements: !272)
!1396 = !DIDerivedType(tag: DW_TAG_member, name: "rcu", scope: !1390, file: !58, line: 66, baseType: !427, size: 64, align: 32, offset: 160)
!1397 = !DIDerivedType(tag: DW_TAG_member, name: "numbers", scope: !1390, file: !58, line: 67, baseType: !1398, size: 128, offset: 224)
!1398 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1399, size: 128, elements: !1107)
!1399 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "upid", file: !58, line: 53, size: 128, elements: !1400)
!1400 = !{!1401, !1402, !1405}
!1401 = !DIDerivedType(tag: DW_TAG_member, name: "nr", scope: !1399, file: !58, line: 55, baseType: !181, size: 32)
!1402 = !DIDerivedType(tag: DW_TAG_member, name: "ns", scope: !1399, file: !58, line: 56, baseType: !1403, size: 32, offset: 32)
!1403 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1404, size: 32)
!1404 = !DICompositeType(tag: DW_TAG_structure_type, name: "pid_namespace", file: !58, line: 56, flags: DIFlagFwdDecl)
!1405 = !DIDerivedType(tag: DW_TAG_member, name: "pid_chain", scope: !1399, file: !58, line: 57, baseType: !786, size: 64, offset: 64)
!1406 = !DIDerivedType(tag: DW_TAG_member, name: "thread_group", scope: !954, file: !955, line: 737, baseType: !187, size: 64, offset: 6848)
!1407 = !DIDerivedType(tag: DW_TAG_member, name: "thread_node", scope: !954, file: !955, line: 738, baseType: !187, size: 64, offset: 6912)
!1408 = !DIDerivedType(tag: DW_TAG_member, name: "vfork_done", scope: !954, file: !955, line: 740, baseType: !1409, size: 32, offset: 6976)
!1409 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1265, size: 32)
!1410 = !DIDerivedType(tag: DW_TAG_member, name: "set_child_tid", scope: !954, file: !955, line: 743, baseType: !453, size: 32, offset: 7008)
!1411 = !DIDerivedType(tag: DW_TAG_member, name: "clear_child_tid", scope: !954, file: !955, line: 746, baseType: !453, size: 32, offset: 7040)
!1412 = !DIDerivedType(tag: DW_TAG_member, name: "utime", scope: !954, file: !955, line: 748, baseType: !473, size: 64, offset: 7104)
!1413 = !DIDerivedType(tag: DW_TAG_member, name: "stime", scope: !954, file: !955, line: 749, baseType: !473, size: 64, offset: 7168)
!1414 = !DIDerivedType(tag: DW_TAG_member, name: "gtime", scope: !954, file: !955, line: 754, baseType: !473, size: 64, offset: 7232)
!1415 = !DIDerivedType(tag: DW_TAG_member, name: "prev_cputime", scope: !954, file: !955, line: 755, baseType: !1416, size: 192, offset: 7296)
!1416 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "prev_cputime", file: !955, line: 237, size: 192, elements: !1417)
!1417 = !{!1418, !1419, !1420}
!1418 = !DIDerivedType(tag: DW_TAG_member, name: "utime", scope: !1416, file: !955, line: 239, baseType: !473, size: 64)
!1419 = !DIDerivedType(tag: DW_TAG_member, name: "stime", scope: !1416, file: !955, line: 240, baseType: !473, size: 64, offset: 64)
!1420 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !1416, file: !955, line: 241, baseType: !950, size: 32, offset: 128)
!1421 = !DIDerivedType(tag: DW_TAG_member, name: "nvcsw", scope: !954, file: !955, line: 764, baseType: !377, size: 32, offset: 7488)
!1422 = !DIDerivedType(tag: DW_TAG_member, name: "nivcsw", scope: !954, file: !955, line: 765, baseType: !377, size: 32, offset: 7520)
!1423 = !DIDerivedType(tag: DW_TAG_member, name: "start_time", scope: !954, file: !955, line: 768, baseType: !473, size: 64, offset: 7552)
!1424 = !DIDerivedType(tag: DW_TAG_member, name: "real_start_time", scope: !954, file: !955, line: 771, baseType: !473, size: 64, offset: 7616)
!1425 = !DIDerivedType(tag: DW_TAG_member, name: "min_flt", scope: !954, file: !955, line: 774, baseType: !377, size: 32, offset: 7680)
!1426 = !DIDerivedType(tag: DW_TAG_member, name: "maj_flt", scope: !954, file: !955, line: 775, baseType: !377, size: 32, offset: 7712)
!1427 = !DIDerivedType(tag: DW_TAG_member, name: "cputime_expires", scope: !954, file: !955, line: 778, baseType: !1428, size: 192, offset: 7744)
!1428 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "task_cputime", file: !955, line: 255, size: 192, elements: !1429)
!1429 = !{!1430, !1431, !1432}
!1430 = !DIDerivedType(tag: DW_TAG_member, name: "utime", scope: !1428, file: !955, line: 256, baseType: !473, size: 64)
!1431 = !DIDerivedType(tag: DW_TAG_member, name: "stime", scope: !1428, file: !955, line: 257, baseType: !473, size: 64, offset: 64)
!1432 = !DIDerivedType(tag: DW_TAG_member, name: "sum_exec_runtime", scope: !1428, file: !955, line: 258, baseType: !474, size: 64, offset: 128)
!1433 = !DIDerivedType(tag: DW_TAG_member, name: "cpu_timers", scope: !954, file: !955, line: 779, baseType: !1434, size: 192, offset: 7936)
!1434 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 192, elements: !272)
!1435 = !DIDerivedType(tag: DW_TAG_member, name: "ptracer_cred", scope: !954, file: !955, line: 785, baseType: !1436, size: 32, offset: 8128)
!1436 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1437, size: 32)
!1437 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1438)
!1438 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cred", file: !1439, line: 111, size: 960, elements: !1440)
!1439 = !DIFile(filename: "./include/linux/cred.h", directory: "/home/swb/ldr-linux")
!1440 = !{!1441, !1442, !1443, !1444, !1445, !1446, !1447, !1448, !1449, !1450, !1451, !1458, !1459, !1460, !1461, !1462, !1463, !1556, !1557, !1558, !1559, !1577, !1578, !1588}
!1441 = !DIDerivedType(tag: DW_TAG_member, name: "usage", scope: !1438, file: !1439, line: 112, baseType: !365, size: 32)
!1442 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !1438, file: !1439, line: 120, baseType: !577, size: 32, offset: 32)
!1443 = !DIDerivedType(tag: DW_TAG_member, name: "gid", scope: !1438, file: !1439, line: 121, baseType: !585, size: 32, offset: 64)
!1444 = !DIDerivedType(tag: DW_TAG_member, name: "suid", scope: !1438, file: !1439, line: 122, baseType: !577, size: 32, offset: 96)
!1445 = !DIDerivedType(tag: DW_TAG_member, name: "sgid", scope: !1438, file: !1439, line: 123, baseType: !585, size: 32, offset: 128)
!1446 = !DIDerivedType(tag: DW_TAG_member, name: "euid", scope: !1438, file: !1439, line: 124, baseType: !577, size: 32, offset: 160)
!1447 = !DIDerivedType(tag: DW_TAG_member, name: "egid", scope: !1438, file: !1439, line: 125, baseType: !585, size: 32, offset: 192)
!1448 = !DIDerivedType(tag: DW_TAG_member, name: "fsuid", scope: !1438, file: !1439, line: 126, baseType: !577, size: 32, offset: 224)
!1449 = !DIDerivedType(tag: DW_TAG_member, name: "fsgid", scope: !1438, file: !1439, line: 127, baseType: !585, size: 32, offset: 256)
!1450 = !DIDerivedType(tag: DW_TAG_member, name: "securebits", scope: !1438, file: !1439, line: 128, baseType: !7, size: 32, offset: 288)
!1451 = !DIDerivedType(tag: DW_TAG_member, name: "cap_inheritable", scope: !1438, file: !1439, line: 129, baseType: !1452, size: 64, offset: 320)
!1452 = !DIDerivedType(tag: DW_TAG_typedef, name: "kernel_cap_t", file: !1453, line: 26, baseType: !1454)
!1453 = !DIFile(filename: "./include/linux/capability.h", directory: "/home/swb/ldr-linux")
!1454 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_cap_struct", file: !1453, line: 24, size: 64, elements: !1455)
!1455 = !{!1456}
!1456 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !1454, file: !1453, line: 25, baseType: !1457, size: 64)
!1457 = !DICompositeType(tag: DW_TAG_array_type, baseType: !654, size: 64, elements: !738)
!1458 = !DIDerivedType(tag: DW_TAG_member, name: "cap_permitted", scope: !1438, file: !1439, line: 130, baseType: !1452, size: 64, offset: 384)
!1459 = !DIDerivedType(tag: DW_TAG_member, name: "cap_effective", scope: !1438, file: !1439, line: 131, baseType: !1452, size: 64, offset: 448)
!1460 = !DIDerivedType(tag: DW_TAG_member, name: "cap_bset", scope: !1438, file: !1439, line: 132, baseType: !1452, size: 64, offset: 512)
!1461 = !DIDerivedType(tag: DW_TAG_member, name: "cap_ambient", scope: !1438, file: !1439, line: 133, baseType: !1452, size: 64, offset: 576)
!1462 = !DIDerivedType(tag: DW_TAG_member, name: "jit_keyring", scope: !1438, file: !1439, line: 135, baseType: !415, size: 8, offset: 640)
!1463 = !DIDerivedType(tag: DW_TAG_member, name: "session_keyring", scope: !1438, file: !1439, line: 137, baseType: !1464, size: 32, offset: 672)
!1464 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1465, size: 32)
!1465 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "key", file: !1466, line: 154, size: 928, elements: !1467)
!1466 = !DIFile(filename: "./include/linux/key.h", directory: "/home/swb/ldr-linux")
!1467 = !{!1468, !1474, !1478, !1483, !1484, !1487, !1488, !1494, !1495, !1496, !1497, !1499, !1500, !1501, !1503, !1504, !1520, !1541}
!1468 = !DIDerivedType(tag: DW_TAG_member, name: "usage", scope: !1465, file: !1466, line: 155, baseType: !1469, size: 32)
!1469 = !DIDerivedType(tag: DW_TAG_typedef, name: "refcount_t", file: !1470, line: 20, baseType: !1471)
!1470 = !DIFile(filename: "./include/linux/refcount.h", directory: "/home/swb/ldr-linux")
!1471 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "refcount_struct", file: !1470, line: 18, size: 32, elements: !1472)
!1472 = !{!1473}
!1473 = !DIDerivedType(tag: DW_TAG_member, name: "refs", scope: !1471, file: !1470, line: 19, baseType: !365, size: 32)
!1474 = !DIDerivedType(tag: DW_TAG_member, name: "serial", scope: !1465, file: !1466, line: 156, baseType: !1475, size: 32, offset: 32)
!1475 = !DIDerivedType(tag: DW_TAG_typedef, name: "key_serial_t", file: !1466, line: 32, baseType: !1476)
!1476 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !188, line: 103, baseType: !1477)
!1477 = !DIDerivedType(tag: DW_TAG_typedef, name: "__s32", file: !655, line: 26, baseType: !181)
!1478 = !DIDerivedType(tag: DW_TAG_member, scope: !1465, file: !1466, line: 157, baseType: !1479, size: 96, offset: 64)
!1479 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1465, file: !1466, line: 157, size: 96, elements: !1480)
!1480 = !{!1481, !1482}
!1481 = !DIDerivedType(tag: DW_TAG_member, name: "graveyard_link", scope: !1479, file: !1466, line: 158, baseType: !187, size: 64)
!1482 = !DIDerivedType(tag: DW_TAG_member, name: "serial_node", scope: !1479, file: !1466, line: 159, baseType: !373, size: 96, align: 32)
!1483 = !DIDerivedType(tag: DW_TAG_member, name: "sem", scope: !1465, file: !1466, line: 161, baseType: !944, size: 192, offset: 160)
!1484 = !DIDerivedType(tag: DW_TAG_member, name: "user", scope: !1465, file: !1466, line: 162, baseType: !1485, size: 32, offset: 352)
!1485 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1486, size: 32)
!1486 = !DICompositeType(tag: DW_TAG_structure_type, name: "key_user", file: !1466, line: 162, flags: DIFlagFwdDecl)
!1487 = !DIDerivedType(tag: DW_TAG_member, name: "security", scope: !1465, file: !1466, line: 163, baseType: !338, size: 32, offset: 384)
!1488 = !DIDerivedType(tag: DW_TAG_member, scope: !1465, file: !1466, line: 164, baseType: !1489, size: 32, offset: 416)
!1489 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1465, file: !1466, line: 164, size: 32, elements: !1490)
!1490 = !{!1491, !1493}
!1491 = !DIDerivedType(tag: DW_TAG_member, name: "expiry", scope: !1489, file: !1466, line: 165, baseType: !1492, size: 32)
!1492 = !DIDerivedType(tag: DW_TAG_typedef, name: "time_t", file: !188, line: 70, baseType: !677)
!1493 = !DIDerivedType(tag: DW_TAG_member, name: "revoked_at", scope: !1489, file: !1466, line: 166, baseType: !1492, size: 32)
!1494 = !DIDerivedType(tag: DW_TAG_member, name: "last_used_at", scope: !1465, file: !1466, line: 168, baseType: !1492, size: 32, offset: 448)
!1495 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !1465, file: !1466, line: 169, baseType: !577, size: 32, offset: 480)
!1496 = !DIDerivedType(tag: DW_TAG_member, name: "gid", scope: !1465, file: !1466, line: 170, baseType: !585, size: 32, offset: 512)
!1497 = !DIDerivedType(tag: DW_TAG_member, name: "perm", scope: !1465, file: !1466, line: 171, baseType: !1498, size: 32, offset: 544)
!1498 = !DIDerivedType(tag: DW_TAG_typedef, name: "key_perm_t", file: !1466, line: 35, baseType: !699)
!1499 = !DIDerivedType(tag: DW_TAG_member, name: "quotalen", scope: !1465, file: !1466, line: 172, baseType: !243, size: 16, offset: 576)
!1500 = !DIDerivedType(tag: DW_TAG_member, name: "datalen", scope: !1465, file: !1466, line: 173, baseType: !243, size: 16, offset: 592)
!1501 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !1465, file: !1466, line: 177, baseType: !1502, size: 16, offset: 608)
!1502 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!1503 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1465, file: !1466, line: 184, baseType: !377, size: 32, offset: 640)
!1504 = !DIDerivedType(tag: DW_TAG_member, scope: !1465, file: !1466, line: 201, baseType: !1505, size: 96, offset: 672)
!1505 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1465, file: !1466, line: 201, size: 96, elements: !1506)
!1506 = !{!1507, !1515}
!1507 = !DIDerivedType(tag: DW_TAG_member, name: "index_key", scope: !1505, file: !1466, line: 202, baseType: !1508, size: 96)
!1508 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "keyring_index_key", file: !1466, line: 87, size: 96, elements: !1509)
!1509 = !{!1510, !1513, !1514}
!1510 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !1508, file: !1466, line: 88, baseType: !1511, size: 32)
!1511 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1512, size: 32)
!1512 = !DICompositeType(tag: DW_TAG_structure_type, name: "key_type", file: !1466, line: 82, flags: DIFlagFwdDecl)
!1513 = !DIDerivedType(tag: DW_TAG_member, name: "description", scope: !1508, file: !1466, line: 89, baseType: !206, size: 32, offset: 32)
!1514 = !DIDerivedType(tag: DW_TAG_member, name: "desc_len", scope: !1508, file: !1466, line: 90, baseType: !315, size: 32, offset: 64)
!1515 = !DIDerivedType(tag: DW_TAG_member, scope: !1505, file: !1466, line: 203, baseType: !1516, size: 64)
!1516 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1505, file: !1466, line: 203, size: 64, elements: !1517)
!1517 = !{!1518, !1519}
!1518 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !1516, file: !1466, line: 204, baseType: !1511, size: 32)
!1519 = !DIDerivedType(tag: DW_TAG_member, name: "description", scope: !1516, file: !1466, line: 205, baseType: !271, size: 32, offset: 32)
!1520 = !DIDerivedType(tag: DW_TAG_member, scope: !1465, file: !1466, line: 213, baseType: !1521, size: 128, offset: 768)
!1521 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1465, file: !1466, line: 213, size: 128, elements: !1522)
!1522 = !{!1523, !1529}
!1523 = !DIDerivedType(tag: DW_TAG_member, name: "payload", scope: !1521, file: !1466, line: 214, baseType: !1524, size: 128)
!1524 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "key_payload", file: !1466, line: 93, size: 128, elements: !1525)
!1525 = !{!1526, !1527}
!1526 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_data0", scope: !1524, file: !1466, line: 94, baseType: !338, size: 32)
!1527 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1524, file: !1466, line: 95, baseType: !1528, size: 128)
!1528 = !DICompositeType(tag: DW_TAG_array_type, baseType: !338, size: 128, elements: !1077)
!1529 = !DIDerivedType(tag: DW_TAG_member, scope: !1521, file: !1466, line: 215, baseType: !1530, size: 128)
!1530 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1521, file: !1466, line: 215, size: 128, elements: !1531)
!1531 = !{!1532, !1533}
!1532 = !DIDerivedType(tag: DW_TAG_member, name: "name_link", scope: !1530, file: !1466, line: 217, baseType: !187, size: 64)
!1533 = !DIDerivedType(tag: DW_TAG_member, name: "keys", scope: !1530, file: !1466, line: 218, baseType: !1534, size: 64, offset: 64)
!1534 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "assoc_array", file: !1535, line: 26, size: 64, elements: !1536)
!1535 = !DIFile(filename: "./include/linux/assoc_array.h", directory: "/home/swb/ldr-linux")
!1536 = !{!1537, !1540}
!1537 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !1534, file: !1535, line: 27, baseType: !1538, size: 32)
!1538 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1539, size: 32)
!1539 = !DICompositeType(tag: DW_TAG_structure_type, name: "assoc_array_ptr", file: !1535, line: 27, flags: DIFlagFwdDecl)
!1540 = !DIDerivedType(tag: DW_TAG_member, name: "nr_leaves_on_tree", scope: !1534, file: !1535, line: 28, baseType: !377, size: 32, offset: 32)
!1541 = !DIDerivedType(tag: DW_TAG_member, name: "restrict_link", scope: !1465, file: !1466, line: 233, baseType: !1542, size: 32, offset: 896)
!1542 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1543, size: 32)
!1543 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "key_restriction", file: !1466, line: 135, size: 96, elements: !1544)
!1544 = !{!1545, !1554, !1555}
!1545 = !DIDerivedType(tag: DW_TAG_member, name: "check", scope: !1543, file: !1466, line: 136, baseType: !1546, size: 32)
!1546 = !DIDerivedType(tag: DW_TAG_typedef, name: "key_restrict_link_func_t", file: !1466, line: 130, baseType: !1547)
!1547 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1548, size: 32)
!1548 = !DISubroutineType(types: !1549)
!1549 = !{!181, !1464, !1550, !1552, !1464}
!1550 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1551, size: 32)
!1551 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1512)
!1552 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1553, size: 32)
!1553 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1524)
!1554 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !1543, file: !1466, line: 137, baseType: !1464, size: 32, offset: 32)
!1555 = !DIDerivedType(tag: DW_TAG_member, name: "keytype", scope: !1543, file: !1466, line: 138, baseType: !1511, size: 32, offset: 64)
!1556 = !DIDerivedType(tag: DW_TAG_member, name: "process_keyring", scope: !1438, file: !1439, line: 138, baseType: !1464, size: 32, offset: 704)
!1557 = !DIDerivedType(tag: DW_TAG_member, name: "thread_keyring", scope: !1438, file: !1439, line: 139, baseType: !1464, size: 32, offset: 736)
!1558 = !DIDerivedType(tag: DW_TAG_member, name: "request_key_auth", scope: !1438, file: !1439, line: 140, baseType: !1464, size: 32, offset: 768)
!1559 = !DIDerivedType(tag: DW_TAG_member, name: "user", scope: !1438, file: !1439, line: 145, baseType: !1560, size: 32, offset: 800)
!1560 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1561, size: 32)
!1561 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "user_struct", file: !1562, line: 13, size: 448, elements: !1563)
!1562 = !DIFile(filename: "./include/linux/sched/user.h", directory: "/home/swb/ldr-linux")
!1563 = !{!1564, !1565, !1566, !1567, !1568, !1569, !1570, !1571, !1572, !1573, !1574, !1575, !1576}
!1564 = !DIDerivedType(tag: DW_TAG_member, name: "__count", scope: !1561, file: !1562, line: 14, baseType: !365, size: 32)
!1565 = !DIDerivedType(tag: DW_TAG_member, name: "processes", scope: !1561, file: !1562, line: 15, baseType: !365, size: 32, offset: 32)
!1566 = !DIDerivedType(tag: DW_TAG_member, name: "sigpending", scope: !1561, file: !1562, line: 16, baseType: !365, size: 32, offset: 64)
!1567 = !DIDerivedType(tag: DW_TAG_member, name: "epoll_watches", scope: !1561, file: !1562, line: 21, baseType: !480, size: 32, offset: 96)
!1568 = !DIDerivedType(tag: DW_TAG_member, name: "mq_bytes", scope: !1561, file: !1562, line: 25, baseType: !377, size: 32, offset: 128)
!1569 = !DIDerivedType(tag: DW_TAG_member, name: "locked_shm", scope: !1561, file: !1562, line: 27, baseType: !377, size: 32, offset: 160)
!1570 = !DIDerivedType(tag: DW_TAG_member, name: "unix_inflight", scope: !1561, file: !1562, line: 28, baseType: !377, size: 32, offset: 192)
!1571 = !DIDerivedType(tag: DW_TAG_member, name: "pipe_bufs", scope: !1561, file: !1562, line: 29, baseType: !480, size: 32, offset: 224)
!1572 = !DIDerivedType(tag: DW_TAG_member, name: "uid_keyring", scope: !1561, file: !1562, line: 32, baseType: !1464, size: 32, offset: 256)
!1573 = !DIDerivedType(tag: DW_TAG_member, name: "session_keyring", scope: !1561, file: !1562, line: 33, baseType: !1464, size: 32, offset: 288)
!1574 = !DIDerivedType(tag: DW_TAG_member, name: "uidhash_node", scope: !1561, file: !1562, line: 37, baseType: !786, size: 64, offset: 320)
!1575 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !1561, file: !1562, line: 38, baseType: !577, size: 32, offset: 384)
!1576 = !DIDerivedType(tag: DW_TAG_member, name: "locked_vm", scope: !1561, file: !1562, line: 42, baseType: !480, size: 32, offset: 416)
!1577 = !DIDerivedType(tag: DW_TAG_member, name: "user_ns", scope: !1438, file: !1439, line: 146, baseType: !1283, size: 32, offset: 832)
!1578 = !DIDerivedType(tag: DW_TAG_member, name: "group_info", scope: !1438, file: !1439, line: 147, baseType: !1579, size: 32, offset: 864)
!1579 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1580, size: 32)
!1580 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "group_info", file: !1439, line: 30, size: 64, elements: !1581)
!1581 = !{!1582, !1583, !1584}
!1582 = !DIDerivedType(tag: DW_TAG_member, name: "usage", scope: !1580, file: !1439, line: 31, baseType: !365, size: 32)
!1583 = !DIDerivedType(tag: DW_TAG_member, name: "ngroups", scope: !1580, file: !1439, line: 32, baseType: !181, size: 32, offset: 32)
!1584 = !DIDerivedType(tag: DW_TAG_member, name: "gid", scope: !1580, file: !1439, line: 33, baseType: !1585, offset: 64)
!1585 = !DICompositeType(tag: DW_TAG_array_type, baseType: !585, elements: !1586)
!1586 = !{!1587}
!1587 = !DISubrange(count: 0)
!1588 = !DIDerivedType(tag: DW_TAG_member, name: "rcu", scope: !1438, file: !1439, line: 148, baseType: !427, size: 64, align: 32, offset: 896)
!1589 = !DIDerivedType(tag: DW_TAG_member, name: "real_cred", scope: !954, file: !955, line: 788, baseType: !1436, size: 32, offset: 8160)
!1590 = !DIDerivedType(tag: DW_TAG_member, name: "cred", scope: !954, file: !955, line: 791, baseType: !1436, size: 32, offset: 8192)
!1591 = !DIDerivedType(tag: DW_TAG_member, name: "comm", scope: !954, file: !955, line: 800, baseType: !1592, size: 128, offset: 8224)
!1592 = !DICompositeType(tag: DW_TAG_array_type, baseType: !195, size: 128, elements: !1593)
!1593 = !{!1594}
!1594 = !DISubrange(count: 16)
!1595 = !DIDerivedType(tag: DW_TAG_member, name: "nameidata", scope: !954, file: !955, line: 802, baseType: !1596, size: 32, offset: 8352)
!1596 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1597, size: 32)
!1597 = !DICompositeType(tag: DW_TAG_structure_type, name: "nameidata", file: !955, line: 41, flags: DIFlagFwdDecl)
!1598 = !DIDerivedType(tag: DW_TAG_member, name: "sysvsem", scope: !954, file: !955, line: 805, baseType: !1599, size: 32, offset: 8384)
!1599 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sysv_sem", file: !1600, line: 50, size: 32, elements: !1601)
!1600 = !DIFile(filename: "./include/linux/sem.h", directory: "/home/swb/ldr-linux")
!1601 = !{!1602}
!1602 = !DIDerivedType(tag: DW_TAG_member, name: "undo_list", scope: !1599, file: !1600, line: 51, baseType: !1603, size: 32)
!1603 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1604, size: 32)
!1604 = !DICompositeType(tag: DW_TAG_structure_type, name: "sem_undo_list", file: !1600, line: 51, flags: DIFlagFwdDecl)
!1605 = !DIDerivedType(tag: DW_TAG_member, name: "sysvshm", scope: !954, file: !955, line: 806, baseType: !1606, size: 64, offset: 8416)
!1606 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sysv_shm", file: !1607, line: 33, size: 64, elements: !1608)
!1607 = !DIFile(filename: "./include/linux/shm.h", directory: "/home/swb/ldr-linux")
!1608 = !{!1609}
!1609 = !DIDerivedType(tag: DW_TAG_member, name: "shm_clist", scope: !1606, file: !1607, line: 34, baseType: !187, size: 64)
!1610 = !DIDerivedType(tag: DW_TAG_member, name: "fs", scope: !954, file: !955, line: 812, baseType: !1611, size: 32, offset: 8480)
!1611 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1612, size: 32)
!1612 = !DICompositeType(tag: DW_TAG_structure_type, name: "fs_struct", file: !955, line: 37, flags: DIFlagFwdDecl)
!1613 = !DIDerivedType(tag: DW_TAG_member, name: "files", scope: !954, file: !955, line: 815, baseType: !1614, size: 32, offset: 8512)
!1614 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1615, size: 32)
!1615 = !DICompositeType(tag: DW_TAG_structure_type, name: "files_struct", file: !36, line: 1095, flags: DIFlagFwdDecl)
!1616 = !DIDerivedType(tag: DW_TAG_member, name: "nsproxy", scope: !954, file: !955, line: 818, baseType: !1617, size: 32, offset: 8544)
!1617 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1618, size: 32)
!1618 = !DICompositeType(tag: DW_TAG_structure_type, name: "nsproxy", file: !1619, line: 35, flags: DIFlagFwdDecl)
!1619 = !DIFile(filename: "./include/linux/sysctl.h", directory: "/home/swb/ldr-linux")
!1620 = !DIDerivedType(tag: DW_TAG_member, name: "signal", scope: !954, file: !955, line: 821, baseType: !1621, size: 32, offset: 8576)
!1621 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1622, size: 32)
!1622 = !DICompositeType(tag: DW_TAG_structure_type, name: "signal_struct", file: !1466, line: 79, flags: DIFlagFwdDecl)
!1623 = !DIDerivedType(tag: DW_TAG_member, name: "sighand", scope: !954, file: !955, line: 822, baseType: !1624, size: 32, offset: 8608)
!1624 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1625, size: 32)
!1625 = !DICompositeType(tag: DW_TAG_structure_type, name: "sighand_struct", file: !955, line: 52, flags: DIFlagFwdDecl)
!1626 = !DIDerivedType(tag: DW_TAG_member, name: "blocked", scope: !954, file: !955, line: 823, baseType: !1627, size: 64, offset: 8640)
!1627 = !DIDerivedType(tag: DW_TAG_typedef, name: "sigset_t", file: !1628, line: 18, baseType: !1629)
!1628 = !DIFile(filename: "./arch/arm/include/asm/signal.h", directory: "/home/swb/ldr-linux")
!1629 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1628, line: 16, size: 64, elements: !1630)
!1630 = !{!1631}
!1631 = !DIDerivedType(tag: DW_TAG_member, name: "sig", scope: !1629, file: !1628, line: 17, baseType: !1632, size: 64)
!1632 = !DICompositeType(tag: DW_TAG_array_type, baseType: !377, size: 64, elements: !738)
!1633 = !DIDerivedType(tag: DW_TAG_member, name: "real_blocked", scope: !954, file: !955, line: 824, baseType: !1627, size: 64, offset: 8704)
!1634 = !DIDerivedType(tag: DW_TAG_member, name: "saved_sigmask", scope: !954, file: !955, line: 826, baseType: !1627, size: 64, offset: 8768)
!1635 = !DIDerivedType(tag: DW_TAG_member, name: "pending", scope: !954, file: !955, line: 827, baseType: !1636, size: 128, offset: 8832)
!1636 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sigpending", file: !1637, line: 26, size: 128, elements: !1638)
!1637 = !DIFile(filename: "./include/linux/signal_types.h", directory: "/home/swb/ldr-linux")
!1638 = !{!1639, !1640}
!1639 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !1636, file: !1637, line: 27, baseType: !187, size: 64)
!1640 = !DIDerivedType(tag: DW_TAG_member, name: "signal", scope: !1636, file: !1637, line: 28, baseType: !1627, size: 64, offset: 64)
!1641 = !DIDerivedType(tag: DW_TAG_member, name: "sas_ss_sp", scope: !954, file: !955, line: 828, baseType: !377, size: 32, offset: 8960)
!1642 = !DIDerivedType(tag: DW_TAG_member, name: "sas_ss_size", scope: !954, file: !955, line: 829, baseType: !315, size: 32, offset: 8992)
!1643 = !DIDerivedType(tag: DW_TAG_member, name: "sas_ss_flags", scope: !954, file: !955, line: 830, baseType: !7, size: 32, offset: 9024)
!1644 = !DIDerivedType(tag: DW_TAG_member, name: "task_works", scope: !954, file: !955, line: 832, baseType: !430, size: 32, offset: 9056)
!1645 = !DIDerivedType(tag: DW_TAG_member, name: "audit_context", scope: !954, file: !955, line: 834, baseType: !1646, size: 32, offset: 9088)
!1646 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1647, size: 32)
!1647 = !DICompositeType(tag: DW_TAG_structure_type, name: "audit_context", file: !1648, line: 18, flags: DIFlagFwdDecl)
!1648 = !DIFile(filename: "./include/linux/selinux.h", directory: "/home/swb/ldr-linux")
!1649 = !DIDerivedType(tag: DW_TAG_member, name: "seccomp", scope: !954, file: !955, line: 839, baseType: !1650, size: 64, offset: 9120)
!1650 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seccomp", file: !1651, line: 28, size: 64, elements: !1652)
!1651 = !DIFile(filename: "./include/linux/seccomp.h", directory: "/home/swb/ldr-linux")
!1652 = !{!1653, !1654}
!1653 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !1650, file: !1651, line: 29, baseType: !181, size: 32)
!1654 = !DIDerivedType(tag: DW_TAG_member, name: "filter", scope: !1650, file: !1651, line: 30, baseType: !1655, size: 32, offset: 32)
!1655 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1656, size: 32)
!1656 = !DICompositeType(tag: DW_TAG_structure_type, name: "seccomp_filter", file: !1651, line: 16, flags: DIFlagFwdDecl)
!1657 = !DIDerivedType(tag: DW_TAG_member, name: "parent_exec_id", scope: !954, file: !955, line: 842, baseType: !236, size: 32, offset: 9184)
!1658 = !DIDerivedType(tag: DW_TAG_member, name: "self_exec_id", scope: !954, file: !955, line: 843, baseType: !236, size: 32, offset: 9216)
!1659 = !DIDerivedType(tag: DW_TAG_member, name: "alloc_lock", scope: !954, file: !955, line: 846, baseType: !217, size: 32, offset: 9248)
!1660 = !DIDerivedType(tag: DW_TAG_member, name: "pi_lock", scope: !954, file: !955, line: 849, baseType: !950, size: 32, offset: 9280)
!1661 = !DIDerivedType(tag: DW_TAG_member, name: "wake_q", scope: !954, file: !955, line: 851, baseType: !1662, size: 32, offset: 9312)
!1662 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "wake_q_node", file: !955, line: 555, size: 32, elements: !1663)
!1663 = !{!1664}
!1664 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1662, file: !955, line: 556, baseType: !1665, size: 32)
!1665 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1662, size: 32)
!1666 = !DIDerivedType(tag: DW_TAG_member, name: "pi_waiters", scope: !954, file: !955, line: 855, baseType: !939, size: 64, offset: 9344)
!1667 = !DIDerivedType(tag: DW_TAG_member, name: "pi_top_task", scope: !954, file: !955, line: 857, baseType: !953, size: 32, offset: 9408)
!1668 = !DIDerivedType(tag: DW_TAG_member, name: "pi_blocked_on", scope: !954, file: !955, line: 859, baseType: !1669, size: 32, offset: 9440)
!1669 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1670, size: 32)
!1670 = !DICompositeType(tag: DW_TAG_structure_type, name: "rt_mutex_waiter", file: !955, line: 859, flags: DIFlagFwdDecl)
!1671 = !DIDerivedType(tag: DW_TAG_member, name: "journal_info", scope: !954, file: !955, line: 907, baseType: !338, size: 32, offset: 9472)
!1672 = !DIDerivedType(tag: DW_TAG_member, name: "bio_list", scope: !954, file: !955, line: 910, baseType: !1673, size: 32, offset: 9504)
!1673 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1674, size: 32)
!1674 = !DICompositeType(tag: DW_TAG_structure_type, name: "bio_list", file: !955, line: 34, flags: DIFlagFwdDecl)
!1675 = !DIDerivedType(tag: DW_TAG_member, name: "plug", scope: !954, file: !955, line: 914, baseType: !1676, size: 32, offset: 9536)
!1676 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1677, size: 32)
!1677 = !DICompositeType(tag: DW_TAG_structure_type, name: "blk_plug", file: !955, line: 35, flags: DIFlagFwdDecl)
!1678 = !DIDerivedType(tag: DW_TAG_member, name: "reclaim_state", scope: !954, file: !955, line: 918, baseType: !1679, size: 32, offset: 9568)
!1679 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1680, size: 32)
!1680 = !DICompositeType(tag: DW_TAG_structure_type, name: "reclaim_state", file: !955, line: 47, flags: DIFlagFwdDecl)
!1681 = !DIDerivedType(tag: DW_TAG_member, name: "backing_dev_info", scope: !954, file: !955, line: 920, baseType: !1682, size: 32, offset: 9600)
!1682 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1683, size: 32)
!1683 = !DICompositeType(tag: DW_TAG_structure_type, name: "backing_dev_info", file: !36, line: 42, flags: DIFlagFwdDecl)
!1684 = !DIDerivedType(tag: DW_TAG_member, name: "io_context", scope: !954, file: !955, line: 922, baseType: !1685, size: 32, offset: 9632)
!1685 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1686, size: 32)
!1686 = !DICompositeType(tag: DW_TAG_structure_type, name: "io_context", file: !955, line: 39, flags: DIFlagFwdDecl)
!1687 = !DIDerivedType(tag: DW_TAG_member, name: "ptrace_message", scope: !954, file: !955, line: 925, baseType: !377, size: 32, offset: 9664)
!1688 = !DIDerivedType(tag: DW_TAG_member, name: "last_siginfo", scope: !954, file: !955, line: 926, baseType: !1689, size: 32, offset: 9696)
!1689 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1690, size: 32)
!1690 = !DIDerivedType(tag: DW_TAG_typedef, name: "siginfo_t", file: !1691, line: 119, baseType: !1692)
!1691 = !DIFile(filename: "./include/uapi/asm-generic/siginfo.h", directory: "/home/swb/ldr-linux")
!1692 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "siginfo", file: !1691, line: 49, size: 1024, elements: !1693)
!1693 = !{!1694, !1695, !1696, !1697}
!1694 = !DIDerivedType(tag: DW_TAG_member, name: "si_signo", scope: !1692, file: !1691, line: 50, baseType: !181, size: 32)
!1695 = !DIDerivedType(tag: DW_TAG_member, name: "si_errno", scope: !1692, file: !1691, line: 51, baseType: !181, size: 32, offset: 32)
!1696 = !DIDerivedType(tag: DW_TAG_member, name: "si_code", scope: !1692, file: !1691, line: 52, baseType: !181, size: 32, offset: 64)
!1697 = !DIDerivedType(tag: DW_TAG_member, name: "_sifields", scope: !1692, file: !1691, line: 118, baseType: !1698, size: 928, offset: 96)
!1698 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1692, file: !1691, line: 54, size: 928, elements: !1699)
!1699 = !{!1700, !1704, !1709, !1724, !1730, !1739, !1753, !1758}
!1700 = !DIDerivedType(tag: DW_TAG_member, name: "_pad", scope: !1698, file: !1691, line: 55, baseType: !1701, size: 928)
!1701 = !DICompositeType(tag: DW_TAG_array_type, baseType: !181, size: 928, elements: !1702)
!1702 = !{!1703}
!1703 = !DISubrange(count: 29)
!1704 = !DIDerivedType(tag: DW_TAG_member, name: "_kill", scope: !1698, file: !1691, line: 61, baseType: !1705, size: 64)
!1705 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1698, file: !1691, line: 58, size: 64, elements: !1706)
!1706 = !{!1707, !1708}
!1707 = !DIDerivedType(tag: DW_TAG_member, name: "_pid", scope: !1705, file: !1691, line: 59, baseType: !1374, size: 32)
!1708 = !DIDerivedType(tag: DW_TAG_member, name: "_uid", scope: !1705, file: !1691, line: 60, baseType: !583, size: 32, offset: 32)
!1709 = !DIDerivedType(tag: DW_TAG_member, name: "_timer", scope: !1698, file: !1691, line: 70, baseType: !1710, size: 128)
!1710 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1698, file: !1691, line: 64, size: 128, elements: !1711)
!1711 = !{!1712, !1714, !1715, !1717, !1723}
!1712 = !DIDerivedType(tag: DW_TAG_member, name: "_tid", scope: !1710, file: !1691, line: 65, baseType: !1713, size: 32)
!1713 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_timer_t", file: !304, line: 91, baseType: !181)
!1714 = !DIDerivedType(tag: DW_TAG_member, name: "_overrun", scope: !1710, file: !1691, line: 66, baseType: !181, size: 32, offset: 32)
!1715 = !DIDerivedType(tag: DW_TAG_member, name: "_pad", scope: !1710, file: !1691, line: 67, baseType: !1716, offset: 64)
!1716 = !DICompositeType(tag: DW_TAG_array_type, baseType: !195, elements: !1586)
!1717 = !DIDerivedType(tag: DW_TAG_member, name: "_sigval", scope: !1710, file: !1691, line: 68, baseType: !1718, size: 32, offset: 64)
!1718 = !DIDerivedType(tag: DW_TAG_typedef, name: "sigval_t", file: !1691, line: 11, baseType: !1719)
!1719 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "sigval", file: !1691, line: 8, size: 32, elements: !1720)
!1720 = !{!1721, !1722}
!1721 = !DIDerivedType(tag: DW_TAG_member, name: "sival_int", scope: !1719, file: !1691, line: 9, baseType: !181, size: 32)
!1722 = !DIDerivedType(tag: DW_TAG_member, name: "sival_ptr", scope: !1719, file: !1691, line: 10, baseType: !338, size: 32)
!1723 = !DIDerivedType(tag: DW_TAG_member, name: "_sys_private", scope: !1710, file: !1691, line: 69, baseType: !181, size: 32, offset: 96)
!1724 = !DIDerivedType(tag: DW_TAG_member, name: "_rt", scope: !1698, file: !1691, line: 77, baseType: !1725, size: 96)
!1725 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1698, file: !1691, line: 73, size: 96, elements: !1726)
!1726 = !{!1727, !1728, !1729}
!1727 = !DIDerivedType(tag: DW_TAG_member, name: "_pid", scope: !1725, file: !1691, line: 74, baseType: !1374, size: 32)
!1728 = !DIDerivedType(tag: DW_TAG_member, name: "_uid", scope: !1725, file: !1691, line: 75, baseType: !583, size: 32, offset: 32)
!1729 = !DIDerivedType(tag: DW_TAG_member, name: "_sigval", scope: !1725, file: !1691, line: 76, baseType: !1718, size: 32, offset: 64)
!1730 = !DIDerivedType(tag: DW_TAG_member, name: "_sigchld", scope: !1698, file: !1691, line: 86, baseType: !1731, size: 160)
!1731 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1698, file: !1691, line: 80, size: 160, elements: !1732)
!1732 = !{!1733, !1734, !1735, !1736, !1738}
!1733 = !DIDerivedType(tag: DW_TAG_member, name: "_pid", scope: !1731, file: !1691, line: 81, baseType: !1374, size: 32)
!1734 = !DIDerivedType(tag: DW_TAG_member, name: "_uid", scope: !1731, file: !1691, line: 82, baseType: !583, size: 32, offset: 32)
!1735 = !DIDerivedType(tag: DW_TAG_member, name: "_status", scope: !1731, file: !1691, line: 83, baseType: !181, size: 32, offset: 64)
!1736 = !DIDerivedType(tag: DW_TAG_member, name: "_utime", scope: !1731, file: !1691, line: 84, baseType: !1737, size: 32, offset: 96)
!1737 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_clock_t", file: !304, line: 90, baseType: !678)
!1738 = !DIDerivedType(tag: DW_TAG_member, name: "_stime", scope: !1731, file: !1691, line: 85, baseType: !1737, size: 32, offset: 128)
!1739 = !DIDerivedType(tag: DW_TAG_member, name: "_sigfault", scope: !1698, file: !1691, line: 104, baseType: !1740, size: 128)
!1740 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1698, file: !1691, line: 89, size: 128, elements: !1741)
!1741 = !{!1742, !1743, !1744}
!1742 = !DIDerivedType(tag: DW_TAG_member, name: "_addr", scope: !1740, file: !1691, line: 90, baseType: !338, size: 32)
!1743 = !DIDerivedType(tag: DW_TAG_member, name: "_addr_lsb", scope: !1740, file: !1691, line: 94, baseType: !1502, size: 16, offset: 32)
!1744 = !DIDerivedType(tag: DW_TAG_member, scope: !1740, file: !1691, line: 95, baseType: !1745, size: 64, offset: 64)
!1745 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1740, file: !1691, line: 95, size: 64, elements: !1746)
!1746 = !{!1747, !1752}
!1747 = !DIDerivedType(tag: DW_TAG_member, name: "_addr_bnd", scope: !1745, file: !1691, line: 100, baseType: !1748, size: 64)
!1748 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1745, file: !1691, line: 97, size: 64, elements: !1749)
!1749 = !{!1750, !1751}
!1750 = !DIDerivedType(tag: DW_TAG_member, name: "_lower", scope: !1748, file: !1691, line: 98, baseType: !338, size: 32)
!1751 = !DIDerivedType(tag: DW_TAG_member, name: "_upper", scope: !1748, file: !1691, line: 99, baseType: !338, size: 32, offset: 32)
!1752 = !DIDerivedType(tag: DW_TAG_member, name: "_pkey", scope: !1745, file: !1691, line: 102, baseType: !654, size: 32)
!1753 = !DIDerivedType(tag: DW_TAG_member, name: "_sigpoll", scope: !1698, file: !1691, line: 110, baseType: !1754, size: 64)
!1754 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1698, file: !1691, line: 107, size: 64, elements: !1755)
!1755 = !{!1756, !1757}
!1756 = !DIDerivedType(tag: DW_TAG_member, name: "_band", scope: !1754, file: !1691, line: 108, baseType: !679, size: 32)
!1757 = !DIDerivedType(tag: DW_TAG_member, name: "_fd", scope: !1754, file: !1691, line: 109, baseType: !181, size: 32, offset: 32)
!1758 = !DIDerivedType(tag: DW_TAG_member, name: "_sigsys", scope: !1698, file: !1691, line: 117, baseType: !1759, size: 96)
!1759 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1698, file: !1691, line: 113, size: 96, elements: !1760)
!1760 = !{!1761, !1762, !1763}
!1761 = !DIDerivedType(tag: DW_TAG_member, name: "_call_addr", scope: !1759, file: !1691, line: 114, baseType: !338, size: 32)
!1762 = !DIDerivedType(tag: DW_TAG_member, name: "_syscall", scope: !1759, file: !1691, line: 115, baseType: !181, size: 32, offset: 32)
!1763 = !DIDerivedType(tag: DW_TAG_member, name: "_arch", scope: !1759, file: !1691, line: 116, baseType: !7, size: 32, offset: 64)
!1764 = !DIDerivedType(tag: DW_TAG_member, name: "ioac", scope: !954, file: !955, line: 928, baseType: !1765, offset: 9728)
!1765 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "task_io_accounting", file: !1766, line: 12, elements: !794)
!1766 = !DIFile(filename: "./include/linux/task_io_accounting.h", directory: "/home/swb/ldr-linux")
!1767 = !DIDerivedType(tag: DW_TAG_member, name: "cgroups", scope: !954, file: !955, line: 947, baseType: !1768, size: 32, offset: 9728)
!1768 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1769, size: 32)
!1769 = !DICompositeType(tag: DW_TAG_structure_type, name: "css_set", file: !955, line: 947, flags: DIFlagFwdDecl)
!1770 = !DIDerivedType(tag: DW_TAG_member, name: "cg_list", scope: !954, file: !955, line: 949, baseType: !187, size: 64, offset: 9760)
!1771 = !DIDerivedType(tag: DW_TAG_member, name: "robust_list", scope: !954, file: !955, line: 956, baseType: !1772, size: 32, offset: 9824)
!1772 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1773, size: 32)
!1773 = !DICompositeType(tag: DW_TAG_structure_type, name: "robust_list_head", file: !955, line: 48, flags: DIFlagFwdDecl)
!1774 = !DIDerivedType(tag: DW_TAG_member, name: "pi_state_list", scope: !954, file: !955, line: 960, baseType: !187, size: 64, offset: 9856)
!1775 = !DIDerivedType(tag: DW_TAG_member, name: "pi_state_cache", scope: !954, file: !955, line: 961, baseType: !1776, size: 32, offset: 9920)
!1776 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1777, size: 32)
!1777 = !DICompositeType(tag: DW_TAG_structure_type, name: "futex_pi_state", file: !955, line: 38, flags: DIFlagFwdDecl)
!1778 = !DIDerivedType(tag: DW_TAG_member, name: "perf_event_ctxp", scope: !954, file: !955, line: 964, baseType: !1779, size: 64, offset: 9952)
!1779 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1780, size: 64, elements: !738)
!1780 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1781, size: 32)
!1781 = !DICompositeType(tag: DW_TAG_structure_type, name: "perf_event_context", file: !955, line: 43, flags: DIFlagFwdDecl)
!1782 = !DIDerivedType(tag: DW_TAG_member, name: "perf_event_mutex", scope: !954, file: !955, line: 965, baseType: !476, size: 160, offset: 10016)
!1783 = !DIDerivedType(tag: DW_TAG_member, name: "perf_event_list", scope: !954, file: !955, line: 966, baseType: !187, size: 64, offset: 10176)
!1784 = !DIDerivedType(tag: DW_TAG_member, name: "preempt_disable_ip", scope: !954, file: !955, line: 969, baseType: !377, size: 32, offset: 10240)
!1785 = !DIDerivedType(tag: DW_TAG_member, name: "tlb_ubc", scope: !954, file: !955, line: 1020, baseType: !1786, offset: 10272)
!1786 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "tlbflush_unmap_batch", file: !1228, line: 72, elements: !794)
!1787 = !DIDerivedType(tag: DW_TAG_member, name: "rcu", scope: !954, file: !955, line: 1022, baseType: !427, size: 64, align: 32, offset: 10272)
!1788 = !DIDerivedType(tag: DW_TAG_member, name: "splice_pipe", scope: !954, file: !955, line: 1025, baseType: !1789, size: 32, offset: 10336)
!1789 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1790, size: 32)
!1790 = !DICompositeType(tag: DW_TAG_structure_type, name: "pipe_inode_info", file: !36, line: 50, flags: DIFlagFwdDecl)
!1791 = !DIDerivedType(tag: DW_TAG_member, name: "task_frag", scope: !954, file: !955, line: 1027, baseType: !1792, size: 64, offset: 10368)
!1792 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "page_frag", file: !1228, line: 60, size: 64, elements: !1793)
!1793 = !{!1794, !1795, !1797}
!1794 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !1792, file: !1228, line: 61, baseType: !922, size: 32)
!1795 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !1792, file: !1228, line: 66, baseType: !1796, size: 16, offset: 32)
!1796 = !DIDerivedType(tag: DW_TAG_typedef, name: "__u16", file: !655, line: 24, baseType: !243)
!1797 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !1792, file: !1228, line: 67, baseType: !1796, size: 16, offset: 48)
!1798 = !DIDerivedType(tag: DW_TAG_member, name: "nr_dirtied", scope: !954, file: !955, line: 1041, baseType: !181, size: 32, offset: 10432)
!1799 = !DIDerivedType(tag: DW_TAG_member, name: "nr_dirtied_pause", scope: !954, file: !955, line: 1042, baseType: !181, size: 32, offset: 10464)
!1800 = !DIDerivedType(tag: DW_TAG_member, name: "dirty_paused_when", scope: !954, file: !955, line: 1044, baseType: !377, size: 32, offset: 10496)
!1801 = !DIDerivedType(tag: DW_TAG_member, name: "timer_slack_ns", scope: !954, file: !955, line: 1054, baseType: !473, size: 64, offset: 10560)
!1802 = !DIDerivedType(tag: DW_TAG_member, name: "default_timer_slack_ns", scope: !954, file: !955, line: 1055, baseType: !473, size: 64, offset: 10624)
!1803 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_in_oom", scope: !954, file: !955, line: 1104, baseType: !1804, size: 32, offset: 10688)
!1804 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1805, size: 32)
!1805 = !DICompositeType(tag: DW_TAG_structure_type, name: "mem_cgroup", file: !1806, line: 117, flags: DIFlagFwdDecl)
!1806 = !DIFile(filename: "./include/linux/slab.h", directory: "/home/swb/ldr-linux")
!1807 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_oom_gfp_mask", scope: !954, file: !955, line: 1105, baseType: !409, size: 32, offset: 10720)
!1808 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_oom_order", scope: !954, file: !955, line: 1106, baseType: !181, size: 32, offset: 10752)
!1809 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_nr_pages_over_high", scope: !954, file: !955, line: 1109, baseType: !7, size: 32, offset: 10784)
!1810 = !DIDerivedType(tag: DW_TAG_member, name: "pagefault_disabled", scope: !954, file: !955, line: 1122, baseType: !181, size: 32, offset: 10816)
!1811 = !DIDerivedType(tag: DW_TAG_member, name: "oom_reaper_list", scope: !954, file: !955, line: 1124, baseType: !953, size: 32, offset: 10848)
!1812 = !DIDerivedType(tag: DW_TAG_member, name: "thread", scope: !954, file: !955, line: 1148, baseType: !1813, size: 1120, offset: 10880)
!1813 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "thread_struct", file: !1814, line: 39, size: 1120, elements: !1815)
!1814 = !DIFile(filename: "./arch/arm/include/asm/processor.h", directory: "/home/swb/ldr-linux")
!1815 = !{!1816, !1817, !1818, !1819}
!1816 = !DIDerivedType(tag: DW_TAG_member, name: "address", scope: !1813, file: !1814, line: 41, baseType: !377, size: 32)
!1817 = !DIDerivedType(tag: DW_TAG_member, name: "trap_no", scope: !1813, file: !1814, line: 42, baseType: !377, size: 32, offset: 32)
!1818 = !DIDerivedType(tag: DW_TAG_member, name: "error_code", scope: !1813, file: !1814, line: 43, baseType: !377, size: 32, offset: 64)
!1819 = !DIDerivedType(tag: DW_TAG_member, name: "debug", scope: !1813, file: !1814, line: 45, baseType: !1820, size: 1024, offset: 96)
!1820 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "debug_info", file: !1814, line: 33, size: 1024, elements: !1821)
!1821 = !{!1822}
!1822 = !DIDerivedType(tag: DW_TAG_member, name: "hbp", scope: !1820, file: !1814, line: 35, baseType: !1823, size: 1024)
!1823 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1824, size: 1024, elements: !276)
!1824 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1825, size: 32)
!1825 = !DICompositeType(tag: DW_TAG_structure_type, name: "perf_event", file: !1826, line: 115, flags: DIFlagFwdDecl)
!1826 = !DIFile(filename: "./arch/arm/include/asm/hw_breakpoint.h", directory: "/home/swb/ldr-linux")
!1827 = !DIDerivedType(tag: DW_TAG_member, name: "nrpages", scope: !932, file: !36, line: 401, baseType: !377, size: 32, offset: 416)
!1828 = !DIDerivedType(tag: DW_TAG_member, name: "nrexceptional", scope: !932, file: !36, line: 403, baseType: !377, size: 32, offset: 448)
!1829 = !DIDerivedType(tag: DW_TAG_member, name: "writeback_index", scope: !932, file: !36, line: 404, baseType: !377, size: 32, offset: 480)
!1830 = !DIDerivedType(tag: DW_TAG_member, name: "a_ops", scope: !932, file: !36, line: 405, baseType: !1831, size: 32, offset: 512)
!1831 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1832, size: 32)
!1832 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1833)
!1833 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "address_space_operations", file: !36, line: 333, size: 672, elements: !1834)
!1834 = !{!1835, !1839, !1843, !1847, !1851, !1855, !1861, !1865, !1870, !1874, !1878, !1882, !1900, !1904, !1910, !1911, !1912, !1916, !1921, !1925, !1932}
!1835 = !DIDerivedType(tag: DW_TAG_member, name: "writepage", scope: !1833, file: !36, line: 334, baseType: !1836, size: 32)
!1836 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1837, size: 32)
!1837 = !DISubroutineType(types: !1838)
!1838 = !{!181, !922, !823}
!1839 = !DIDerivedType(tag: DW_TAG_member, name: "readpage", scope: !1833, file: !36, line: 335, baseType: !1840, size: 32, offset: 32)
!1840 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1841, size: 32)
!1841 = !DISubroutineType(types: !1842)
!1842 = !{!181, !684, !922}
!1843 = !DIDerivedType(tag: DW_TAG_member, name: "writepages", scope: !1833, file: !36, line: 338, baseType: !1844, size: 32, offset: 64)
!1844 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1845, size: 32)
!1845 = !DISubroutineType(types: !1846)
!1846 = !{!181, !931, !823}
!1847 = !DIDerivedType(tag: DW_TAG_member, name: "set_page_dirty", scope: !1833, file: !36, line: 341, baseType: !1848, size: 32, offset: 96)
!1848 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1849, size: 32)
!1849 = !DISubroutineType(types: !1850)
!1850 = !{!181, !922}
!1851 = !DIDerivedType(tag: DW_TAG_member, name: "readpages", scope: !1833, file: !36, line: 343, baseType: !1852, size: 32, offset: 128)
!1852 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1853, size: 32)
!1853 = !DISubroutineType(types: !1854)
!1854 = !{!181, !684, !931, !191, !7}
!1855 = !DIDerivedType(tag: DW_TAG_member, name: "write_begin", scope: !1833, file: !36, line: 346, baseType: !1856, size: 32, offset: 160)
!1856 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1857, size: 32)
!1857 = !DISubroutineType(types: !1858)
!1858 = !{!181, !684, !931, !468, !7, !7, !1859, !1860}
!1859 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !922, size: 32)
!1860 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !338, size: 32)
!1861 = !DIDerivedType(tag: DW_TAG_member, name: "write_end", scope: !1833, file: !36, line: 349, baseType: !1862, size: 32, offset: 192)
!1862 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1863, size: 32)
!1863 = !DISubroutineType(types: !1864)
!1864 = !{!181, !684, !931, !468, !7, !7, !922, !338}
!1865 = !DIDerivedType(tag: DW_TAG_member, name: "bmap", scope: !1833, file: !36, line: 354, baseType: !1866, size: 32, offset: 224)
!1866 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1867, size: 32)
!1867 = !DISubroutineType(types: !1868)
!1868 = !{!1869, !931, !1869}
!1869 = !DIDerivedType(tag: DW_TAG_typedef, name: "sector_t", file: !188, line: 131, baseType: !473)
!1870 = !DIDerivedType(tag: DW_TAG_member, name: "invalidatepage", scope: !1833, file: !36, line: 355, baseType: !1871, size: 32, offset: 256)
!1871 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1872, size: 32)
!1872 = !DISubroutineType(types: !1873)
!1873 = !{null, !922, !7, !7}
!1874 = !DIDerivedType(tag: DW_TAG_member, name: "releasepage", scope: !1833, file: !36, line: 356, baseType: !1875, size: 32, offset: 288)
!1875 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1876, size: 32)
!1876 = !DISubroutineType(types: !1877)
!1877 = !{!181, !922, !409}
!1878 = !DIDerivedType(tag: DW_TAG_member, name: "freepage", scope: !1833, file: !36, line: 357, baseType: !1879, size: 32, offset: 320)
!1879 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1880, size: 32)
!1880 = !DISubroutineType(types: !1881)
!1881 = !{null, !922}
!1882 = !DIDerivedType(tag: DW_TAG_member, name: "direct_IO", scope: !1833, file: !36, line: 358, baseType: !1883, size: 32, offset: 352)
!1883 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1884, size: 32)
!1884 = !DISubroutineType(types: !1885)
!1885 = !{!302, !1886, !1898}
!1886 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1887, size: 32)
!1887 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kiocb", file: !36, line: 297, size: 256, elements: !1888)
!1888 = !{!1889, !1890, !1891, !1895, !1896, !1897}
!1889 = !DIDerivedType(tag: DW_TAG_member, name: "ki_filp", scope: !1887, file: !36, line: 298, baseType: !684, size: 32)
!1890 = !DIDerivedType(tag: DW_TAG_member, name: "ki_pos", scope: !1887, file: !36, line: 299, baseType: !468, size: 64, offset: 64)
!1891 = !DIDerivedType(tag: DW_TAG_member, name: "ki_complete", scope: !1887, file: !36, line: 300, baseType: !1892, size: 32, offset: 128)
!1892 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1893, size: 32)
!1893 = !DISubroutineType(types: !1894)
!1894 = !{null, !1886, !679, !679}
!1895 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !1887, file: !36, line: 301, baseType: !338, size: 32, offset: 160)
!1896 = !DIDerivedType(tag: DW_TAG_member, name: "ki_flags", scope: !1887, file: !36, line: 302, baseType: !181, size: 32, offset: 192)
!1897 = !DIDerivedType(tag: DW_TAG_member, name: "ki_hint", scope: !1887, file: !36, line: 303, baseType: !35, size: 32, offset: 224)
!1898 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1899, size: 32)
!1899 = !DICompositeType(tag: DW_TAG_structure_type, name: "iov_iter", file: !36, line: 59, flags: DIFlagFwdDecl)
!1900 = !DIDerivedType(tag: DW_TAG_member, name: "migratepage", scope: !1833, file: !36, line: 363, baseType: !1901, size: 32, offset: 384)
!1901 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1902, size: 32)
!1902 = !DISubroutineType(types: !1903)
!1903 = !{!181, !931, !922, !922, !44}
!1904 = !DIDerivedType(tag: DW_TAG_member, name: "isolate_page", scope: !1833, file: !36, line: 365, baseType: !1905, size: 32, offset: 416)
!1905 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1906, size: 32)
!1906 = !DISubroutineType(types: !1907)
!1907 = !{!332, !922, !1908}
!1908 = !DIDerivedType(tag: DW_TAG_typedef, name: "isolate_mode_t", file: !1909, line: 261, baseType: !7)
!1909 = !DIFile(filename: "./include/linux/mmzone.h", directory: "/home/swb/ldr-linux")
!1910 = !DIDerivedType(tag: DW_TAG_member, name: "putback_page", scope: !1833, file: !36, line: 366, baseType: !1879, size: 32, offset: 448)
!1911 = !DIDerivedType(tag: DW_TAG_member, name: "launder_page", scope: !1833, file: !36, line: 367, baseType: !1848, size: 32, offset: 480)
!1912 = !DIDerivedType(tag: DW_TAG_member, name: "is_partially_uptodate", scope: !1833, file: !36, line: 368, baseType: !1913, size: 32, offset: 512)
!1913 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1914, size: 32)
!1914 = !DISubroutineType(types: !1915)
!1915 = !{!181, !922, !377, !377}
!1916 = !DIDerivedType(tag: DW_TAG_member, name: "is_dirty_writeback", scope: !1833, file: !36, line: 370, baseType: !1917, size: 32, offset: 544)
!1917 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1918, size: 32)
!1918 = !DISubroutineType(types: !1919)
!1919 = !{null, !922, !1920, !1920}
!1920 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !332, size: 32)
!1921 = !DIDerivedType(tag: DW_TAG_member, name: "error_remove_page", scope: !1833, file: !36, line: 371, baseType: !1922, size: 32, offset: 576)
!1922 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1923, size: 32)
!1923 = !DISubroutineType(types: !1924)
!1924 = !{!181, !931, !922}
!1925 = !DIDerivedType(tag: DW_TAG_member, name: "swap_activate", scope: !1833, file: !36, line: 374, baseType: !1926, size: 32, offset: 608)
!1926 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1927, size: 32)
!1927 = !DISubroutineType(types: !1928)
!1928 = !{!181, !1929, !684, !1931}
!1929 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1930, size: 32)
!1930 = !DICompositeType(tag: DW_TAG_structure_type, name: "swap_info_struct", file: !36, line: 56, flags: DIFlagFwdDecl)
!1931 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1869, size: 32)
!1932 = !DIDerivedType(tag: DW_TAG_member, name: "swap_deactivate", scope: !1833, file: !36, line: 376, baseType: !1933, size: 32, offset: 640)
!1933 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1934, size: 32)
!1934 = !DISubroutineType(types: !1935)
!1935 = !{null, !684}
!1936 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !932, file: !36, line: 406, baseType: !377, size: 32, offset: 544)
!1937 = !DIDerivedType(tag: DW_TAG_member, name: "private_lock", scope: !932, file: !36, line: 407, baseType: !217, size: 32, offset: 576)
!1938 = !DIDerivedType(tag: DW_TAG_member, name: "gfp_mask", scope: !932, file: !36, line: 408, baseType: !409, size: 32, offset: 608)
!1939 = !DIDerivedType(tag: DW_TAG_member, name: "private_list", scope: !932, file: !36, line: 409, baseType: !187, size: 64, offset: 640)
!1940 = !DIDerivedType(tag: DW_TAG_member, name: "private_data", scope: !932, file: !36, line: 410, baseType: !338, size: 32, offset: 704)
!1941 = !DIDerivedType(tag: DW_TAG_member, name: "wb_err", scope: !932, file: !36, line: 411, baseType: !1942, size: 32, offset: 736)
!1942 = !DIDerivedType(tag: DW_TAG_typedef, name: "errseq_t", file: !1943, line: 8, baseType: !236)
!1943 = !DIFile(filename: "./include/linux/errseq.h", directory: "/home/swb/ldr-linux")
!1944 = !DIDerivedType(tag: DW_TAG_member, name: "s_mem", scope: !928, file: !924, line: 54, baseType: !338, size: 32)
!1945 = !DIDerivedType(tag: DW_TAG_member, name: "compound_mapcount", scope: !928, file: !924, line: 55, baseType: !365, size: 32)
!1946 = !DIDerivedType(tag: DW_TAG_member, scope: !923, file: !924, line: 60, baseType: !1947, size: 32, offset: 64)
!1947 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !923, file: !924, line: 60, size: 32, elements: !1948)
!1948 = !{!1949, !1950}
!1949 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !1947, file: !924, line: 61, baseType: !377, size: 32)
!1950 = !DIDerivedType(tag: DW_TAG_member, name: "freelist", scope: !1947, file: !924, line: 62, baseType: !338, size: 32)
!1951 = !DIDerivedType(tag: DW_TAG_member, scope: !923, file: !924, line: 66, baseType: !1952, size: 64, offset: 96)
!1952 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !923, file: !924, line: 66, size: 64, elements: !1953)
!1953 = !{!1954, !1955}
!1954 = !DIDerivedType(tag: DW_TAG_member, name: "counters", scope: !1952, file: !924, line: 77, baseType: !7, size: 32)
!1955 = !DIDerivedType(tag: DW_TAG_member, scope: !1952, file: !924, line: 79, baseType: !1956, size: 64)
!1956 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1952, file: !924, line: 79, size: 64, elements: !1957)
!1957 = !{!1958, !1970}
!1958 = !DIDerivedType(tag: DW_TAG_member, scope: !1956, file: !924, line: 81, baseType: !1959, size: 32)
!1959 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1956, file: !924, line: 81, size: 32, elements: !1960)
!1960 = !{!1961, !1962, !1963, !1969}
!1961 = !DIDerivedType(tag: DW_TAG_member, name: "_mapcount", scope: !1959, file: !924, line: 91, baseType: !365, size: 32)
!1962 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !1959, file: !924, line: 93, baseType: !7, size: 32)
!1963 = !DIDerivedType(tag: DW_TAG_member, scope: !1959, file: !924, line: 94, baseType: !1964, size: 32)
!1964 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1959, file: !924, line: 94, size: 32, elements: !1965)
!1965 = !{!1966, !1967, !1968}
!1966 = !DIDerivedType(tag: DW_TAG_member, name: "inuse", scope: !1964, file: !924, line: 95, baseType: !7, size: 16, flags: DIFlagBitField, extraData: i64 0)
!1967 = !DIDerivedType(tag: DW_TAG_member, name: "objects", scope: !1964, file: !924, line: 96, baseType: !7, size: 15, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!1968 = !DIDerivedType(tag: DW_TAG_member, name: "frozen", scope: !1964, file: !924, line: 97, baseType: !7, size: 1, offset: 31, flags: DIFlagBitField, extraData: i64 0)
!1969 = !DIDerivedType(tag: DW_TAG_member, name: "units", scope: !1959, file: !924, line: 99, baseType: !181, size: 32)
!1970 = !DIDerivedType(tag: DW_TAG_member, name: "_refcount", scope: !1956, file: !924, line: 105, baseType: !365, size: 32, offset: 32)
!1971 = !DIDerivedType(tag: DW_TAG_member, scope: !923, file: !924, line: 116, baseType: !1972, size: 64, offset: 160)
!1972 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !923, file: !924, line: 116, size: 64, elements: !1973)
!1973 = !{!1974, !1975, !1978, !1984, !1985}
!1974 = !DIDerivedType(tag: DW_TAG_member, name: "lru", scope: !1972, file: !924, line: 117, baseType: !187, size: 64)
!1975 = !DIDerivedType(tag: DW_TAG_member, name: "pgmap", scope: !1972, file: !924, line: 122, baseType: !1976, size: 32)
!1976 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1977, size: 32)
!1977 = !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pagemap", file: !924, line: 122, flags: DIFlagFwdDecl)
!1978 = !DIDerivedType(tag: DW_TAG_member, scope: !1972, file: !924, line: 127, baseType: !1979, size: 64)
!1979 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1972, file: !924, line: 127, size: 64, elements: !1980)
!1980 = !{!1981, !1982, !1983}
!1981 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1979, file: !924, line: 128, baseType: !922, size: 32)
!1982 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !1979, file: !924, line: 133, baseType: !1502, size: 16, offset: 32)
!1983 = !DIDerivedType(tag: DW_TAG_member, name: "pobjects", scope: !1979, file: !924, line: 134, baseType: !1502, size: 16, offset: 48)
!1984 = !DIDerivedType(tag: DW_TAG_member, name: "callback_head", scope: !1972, file: !924, line: 138, baseType: !427, size: 64, align: 32)
!1985 = !DIDerivedType(tag: DW_TAG_member, scope: !1972, file: !924, line: 142, baseType: !1986, size: 64)
!1986 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1972, file: !924, line: 142, size: 64, elements: !1987)
!1987 = !{!1988, !1989, !1990}
!1988 = !DIDerivedType(tag: DW_TAG_member, name: "compound_head", scope: !1986, file: !924, line: 143, baseType: !377, size: 32)
!1989 = !DIDerivedType(tag: DW_TAG_member, name: "compound_dtor", scope: !1986, file: !924, line: 156, baseType: !243, size: 16, offset: 32)
!1990 = !DIDerivedType(tag: DW_TAG_member, name: "compound_order", scope: !1986, file: !924, line: 157, baseType: !243, size: 16, offset: 48)
!1991 = !DIDerivedType(tag: DW_TAG_member, scope: !923, file: !924, line: 173, baseType: !1992, size: 32, offset: 224)
!1992 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !923, file: !924, line: 173, size: 32, elements: !1993)
!1993 = !{!1994, !1995, !1996}
!1994 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !1992, file: !924, line: 174, baseType: !377, size: 32)
!1995 = !DIDerivedType(tag: DW_TAG_member, name: "ptl", scope: !1992, file: !924, line: 185, baseType: !217, size: 32)
!1996 = !DIDerivedType(tag: DW_TAG_member, name: "slab_cache", scope: !1992, file: !924, line: 188, baseType: !1997, size: 32)
!1997 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1998, size: 32)
!1998 = !DICompositeType(tag: DW_TAG_structure_type, name: "kmem_cache", file: !1999, line: 7, flags: DIFlagFwdDecl)
!1999 = !DIFile(filename: "./include/linux/kasan.h", directory: "/home/swb/ldr-linux")
!2000 = !DIDerivedType(tag: DW_TAG_member, name: "mem_cgroup", scope: !923, file: !924, line: 192, baseType: !1804, size: 32, offset: 256)
!2001 = !DIDerivedType(tag: DW_TAG_member, name: "nr_cached_objects", scope: !805, file: !36, line: 1835, baseType: !2002, size: 32, offset: 736)
!2002 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2003, size: 32)
!2003 = !DISubroutineType(types: !2004)
!2004 = !{!679, !757, !2005}
!2005 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2006, size: 32)
!2006 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "shrink_control", file: !2007, line: 12, size: 160, elements: !2008)
!2007 = !DIFile(filename: "./include/linux/shrinker.h", directory: "/home/swb/ldr-linux")
!2008 = !{!2009, !2010, !2011, !2012, !2013}
!2009 = !DIDerivedType(tag: DW_TAG_member, name: "gfp_mask", scope: !2006, file: !2007, line: 13, baseType: !409, size: 32)
!2010 = !DIDerivedType(tag: DW_TAG_member, name: "nr_to_scan", scope: !2006, file: !2007, line: 20, baseType: !377, size: 32, offset: 32)
!2011 = !DIDerivedType(tag: DW_TAG_member, name: "nr_scanned", scope: !2006, file: !2007, line: 27, baseType: !377, size: 32, offset: 64)
!2012 = !DIDerivedType(tag: DW_TAG_member, name: "nid", scope: !2006, file: !2007, line: 30, baseType: !181, size: 32, offset: 96)
!2013 = !DIDerivedType(tag: DW_TAG_member, name: "memcg", scope: !2006, file: !2007, line: 33, baseType: !1804, size: 32, offset: 128)
!2014 = !DIDerivedType(tag: DW_TAG_member, name: "free_cached_objects", scope: !805, file: !36, line: 1837, baseType: !2002, size: 32, offset: 768)
!2015 = !DIDerivedType(tag: DW_TAG_member, name: "dq_op", scope: !758, file: !36, line: 1348, baseType: !2016, size: 32, offset: 320)
!2016 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2017, size: 32)
!2017 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2018)
!2018 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dquot_operations", file: !20, line: 323, size: 352, elements: !2019)
!2019 = !{!2020, !2024, !2028, !2032, !2033, !2034, !2035, !2036, !2041, !2046, !2050}
!2020 = !DIDerivedType(tag: DW_TAG_member, name: "write_dquot", scope: !2018, file: !20, line: 324, baseType: !2021, size: 32)
!2021 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2022, size: 32)
!2022 = !DISubroutineType(types: !2023)
!2023 = !{!181, !873}
!2024 = !DIDerivedType(tag: DW_TAG_member, name: "alloc_dquot", scope: !2018, file: !20, line: 325, baseType: !2025, size: 32, offset: 32)
!2025 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2026, size: 32)
!2026 = !DISubroutineType(types: !2027)
!2027 = !{!873, !757, !181}
!2028 = !DIDerivedType(tag: DW_TAG_member, name: "destroy_dquot", scope: !2018, file: !20, line: 326, baseType: !2029, size: 32, offset: 64)
!2029 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2030, size: 32)
!2030 = !DISubroutineType(types: !2031)
!2031 = !{null, !873}
!2032 = !DIDerivedType(tag: DW_TAG_member, name: "acquire_dquot", scope: !2018, file: !20, line: 327, baseType: !2021, size: 32, offset: 96)
!2033 = !DIDerivedType(tag: DW_TAG_member, name: "release_dquot", scope: !2018, file: !20, line: 328, baseType: !2021, size: 32, offset: 128)
!2034 = !DIDerivedType(tag: DW_TAG_member, name: "mark_dirty", scope: !2018, file: !20, line: 329, baseType: !2021, size: 32, offset: 160)
!2035 = !DIDerivedType(tag: DW_TAG_member, name: "write_info", scope: !2018, file: !20, line: 330, baseType: !832, size: 32, offset: 192)
!2036 = !DIDerivedType(tag: DW_TAG_member, name: "get_reserved_space", scope: !2018, file: !20, line: 333, baseType: !2037, size: 32, offset: 224)
!2037 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2038, size: 32)
!2038 = !DISubroutineType(types: !2039)
!2039 = !{!2040, !571}
!2040 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !906, size: 32)
!2041 = !DIDerivedType(tag: DW_TAG_member, name: "get_projid", scope: !2018, file: !20, line: 334, baseType: !2042, size: 32, offset: 256)
!2042 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2043, size: 32)
!2043 = !DISubroutineType(types: !2044)
!2044 = !{!181, !571, !2045}
!2045 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !893, size: 32)
!2046 = !DIDerivedType(tag: DW_TAG_member, name: "get_inode_usage", scope: !2018, file: !20, line: 336, baseType: !2047, size: 32, offset: 288)
!2047 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2048, size: 32)
!2048 = !DISubroutineType(types: !2049)
!2049 = !{!181, !571, !2040}
!2050 = !DIDerivedType(tag: DW_TAG_member, name: "get_next_id", scope: !2018, file: !20, line: 338, baseType: !2051, size: 32, offset: 320)
!2051 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2052, size: 32)
!2052 = !DISubroutineType(types: !2053)
!2053 = !{!181, !757, !2054}
!2054 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !885, size: 32)
!2055 = !DIDerivedType(tag: DW_TAG_member, name: "s_qcop", scope: !758, file: !36, line: 1349, baseType: !2056, size: 32, offset: 352)
!2056 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2057, size: 32)
!2057 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2058)
!2058 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "quotactl_ops", file: !20, line: 435, size: 352, elements: !2059)
!2059 = !{!2060, !2064, !2065, !2069, !2070, !2071, !2086, !2109, !2113, !2114, !2137}
!2060 = !DIDerivedType(tag: DW_TAG_member, name: "quota_on", scope: !2058, file: !20, line: 436, baseType: !2061, size: 32)
!2061 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2062, size: 32)
!2062 = !DISubroutineType(types: !2063)
!2063 = !{!181, !757, !181, !181, !689}
!2064 = !DIDerivedType(tag: DW_TAG_member, name: "quota_off", scope: !2058, file: !20, line: 437, baseType: !832, size: 32, offset: 32)
!2065 = !DIDerivedType(tag: DW_TAG_member, name: "quota_enable", scope: !2058, file: !20, line: 438, baseType: !2066, size: 32, offset: 64)
!2066 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2067, size: 32)
!2067 = !DISubroutineType(types: !2068)
!2068 = !{!181, !757, !7}
!2069 = !DIDerivedType(tag: DW_TAG_member, name: "quota_disable", scope: !2058, file: !20, line: 439, baseType: !2066, size: 32, offset: 96)
!2070 = !DIDerivedType(tag: DW_TAG_member, name: "quota_sync", scope: !2058, file: !20, line: 440, baseType: !832, size: 32, offset: 128)
!2071 = !DIDerivedType(tag: DW_TAG_member, name: "set_info", scope: !2058, file: !20, line: 441, baseType: !2072, size: 32, offset: 160)
!2072 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2073, size: 32)
!2073 = !DISubroutineType(types: !2074)
!2074 = !{!181, !757, !181, !2075}
!2075 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2076, size: 32)
!2076 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "qc_info", file: !20, line: 422, size: 256, elements: !2077)
!2077 = !{!2078, !2079, !2080, !2081, !2082, !2083, !2084, !2085}
!2078 = !DIDerivedType(tag: DW_TAG_member, name: "i_fieldmask", scope: !2076, file: !20, line: 423, baseType: !181, size: 32)
!2079 = !DIDerivedType(tag: DW_TAG_member, name: "i_flags", scope: !2076, file: !20, line: 424, baseType: !7, size: 32, offset: 32)
!2080 = !DIDerivedType(tag: DW_TAG_member, name: "i_spc_timelimit", scope: !2076, file: !20, line: 425, baseType: !7, size: 32, offset: 64)
!2081 = !DIDerivedType(tag: DW_TAG_member, name: "i_ino_timelimit", scope: !2076, file: !20, line: 427, baseType: !7, size: 32, offset: 96)
!2082 = !DIDerivedType(tag: DW_TAG_member, name: "i_rt_spc_timelimit", scope: !2076, file: !20, line: 428, baseType: !7, size: 32, offset: 128)
!2083 = !DIDerivedType(tag: DW_TAG_member, name: "i_spc_warnlimit", scope: !2076, file: !20, line: 429, baseType: !7, size: 32, offset: 160)
!2084 = !DIDerivedType(tag: DW_TAG_member, name: "i_ino_warnlimit", scope: !2076, file: !20, line: 430, baseType: !7, size: 32, offset: 192)
!2085 = !DIDerivedType(tag: DW_TAG_member, name: "i_rt_spc_warnlimit", scope: !2076, file: !20, line: 431, baseType: !7, size: 32, offset: 224)
!2086 = !DIDerivedType(tag: DW_TAG_member, name: "get_dqblk", scope: !2058, file: !20, line: 442, baseType: !2087, size: 32, offset: 192)
!2087 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2088, size: 32)
!2088 = !DISubroutineType(types: !2089)
!2089 = !{!181, !757, !885, !2090}
!2090 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2091, size: 32)
!2091 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "qc_dqblk", file: !20, line: 344, size: 960, elements: !2092)
!2092 = !{!2093, !2094, !2095, !2096, !2097, !2098, !2099, !2100, !2101, !2102, !2103, !2104, !2105, !2106, !2107, !2108}
!2093 = !DIDerivedType(tag: DW_TAG_member, name: "d_fieldmask", scope: !2091, file: !20, line: 345, baseType: !181, size: 32)
!2094 = !DIDerivedType(tag: DW_TAG_member, name: "d_spc_hardlimit", scope: !2091, file: !20, line: 346, baseType: !473, size: 64, offset: 64)
!2095 = !DIDerivedType(tag: DW_TAG_member, name: "d_spc_softlimit", scope: !2091, file: !20, line: 347, baseType: !473, size: 64, offset: 128)
!2096 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino_hardlimit", scope: !2091, file: !20, line: 348, baseType: !473, size: 64, offset: 192)
!2097 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino_softlimit", scope: !2091, file: !20, line: 349, baseType: !473, size: 64, offset: 256)
!2098 = !DIDerivedType(tag: DW_TAG_member, name: "d_space", scope: !2091, file: !20, line: 350, baseType: !473, size: 64, offset: 320)
!2099 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino_count", scope: !2091, file: !20, line: 351, baseType: !473, size: 64, offset: 384)
!2100 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino_timer", scope: !2091, file: !20, line: 352, baseType: !1026, size: 64, offset: 448)
!2101 = !DIDerivedType(tag: DW_TAG_member, name: "d_spc_timer", scope: !2091, file: !20, line: 354, baseType: !1026, size: 64, offset: 512)
!2102 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino_warns", scope: !2091, file: !20, line: 355, baseType: !181, size: 32, offset: 576)
!2103 = !DIDerivedType(tag: DW_TAG_member, name: "d_spc_warns", scope: !2091, file: !20, line: 356, baseType: !181, size: 32, offset: 608)
!2104 = !DIDerivedType(tag: DW_TAG_member, name: "d_rt_spc_hardlimit", scope: !2091, file: !20, line: 357, baseType: !473, size: 64, offset: 640)
!2105 = !DIDerivedType(tag: DW_TAG_member, name: "d_rt_spc_softlimit", scope: !2091, file: !20, line: 358, baseType: !473, size: 64, offset: 704)
!2106 = !DIDerivedType(tag: DW_TAG_member, name: "d_rt_space", scope: !2091, file: !20, line: 359, baseType: !473, size: 64, offset: 768)
!2107 = !DIDerivedType(tag: DW_TAG_member, name: "d_rt_spc_timer", scope: !2091, file: !20, line: 360, baseType: !1026, size: 64, offset: 832)
!2108 = !DIDerivedType(tag: DW_TAG_member, name: "d_rt_spc_warns", scope: !2091, file: !20, line: 361, baseType: !181, size: 32, offset: 896)
!2109 = !DIDerivedType(tag: DW_TAG_member, name: "get_nextdqblk", scope: !2058, file: !20, line: 443, baseType: !2110, size: 32, offset: 224)
!2110 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2111, size: 32)
!2111 = !DISubroutineType(types: !2112)
!2112 = !{!181, !757, !2054, !2090}
!2113 = !DIDerivedType(tag: DW_TAG_member, name: "set_dqblk", scope: !2058, file: !20, line: 445, baseType: !2087, size: 32, offset: 256)
!2114 = !DIDerivedType(tag: DW_TAG_member, name: "get_state", scope: !2058, file: !20, line: 446, baseType: !2115, size: 32, offset: 288)
!2115 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2116, size: 32)
!2116 = !DISubroutineType(types: !2117)
!2117 = !{!181, !757, !2118}
!2118 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2119, size: 32)
!2119 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "qc_state", file: !20, line: 410, size: 1408, elements: !2120)
!2120 = !{!2121, !2122}
!2121 = !DIDerivedType(tag: DW_TAG_member, name: "s_incoredqs", scope: !2119, file: !20, line: 411, baseType: !7, size: 32)
!2122 = !DIDerivedType(tag: DW_TAG_member, name: "s_state", scope: !2119, file: !20, line: 418, baseType: !2123, size: 1344, offset: 64)
!2123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2124, size: 1344, elements: !272)
!2124 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "qc_type_state", file: !20, line: 396, size: 448, elements: !2125)
!2125 = !{!2126, !2127, !2128, !2129, !2130, !2131, !2132, !2133, !2134, !2136}
!2126 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2124, file: !20, line: 397, baseType: !7, size: 32)
!2127 = !DIDerivedType(tag: DW_TAG_member, name: "spc_timelimit", scope: !2124, file: !20, line: 398, baseType: !7, size: 32, offset: 32)
!2128 = !DIDerivedType(tag: DW_TAG_member, name: "ino_timelimit", scope: !2124, file: !20, line: 400, baseType: !7, size: 32, offset: 64)
!2129 = !DIDerivedType(tag: DW_TAG_member, name: "rt_spc_timelimit", scope: !2124, file: !20, line: 401, baseType: !7, size: 32, offset: 96)
!2130 = !DIDerivedType(tag: DW_TAG_member, name: "spc_warnlimit", scope: !2124, file: !20, line: 402, baseType: !7, size: 32, offset: 128)
!2131 = !DIDerivedType(tag: DW_TAG_member, name: "ino_warnlimit", scope: !2124, file: !20, line: 403, baseType: !7, size: 32, offset: 160)
!2132 = !DIDerivedType(tag: DW_TAG_member, name: "rt_spc_warnlimit", scope: !2124, file: !20, line: 404, baseType: !7, size: 32, offset: 192)
!2133 = !DIDerivedType(tag: DW_TAG_member, name: "ino", scope: !2124, file: !20, line: 405, baseType: !474, size: 64, offset: 256)
!2134 = !DIDerivedType(tag: DW_TAG_member, name: "blocks", scope: !2124, file: !20, line: 406, baseType: !2135, size: 64, offset: 320)
!2135 = !DIDerivedType(tag: DW_TAG_typedef, name: "blkcnt_t", file: !188, line: 132, baseType: !473)
!2136 = !DIDerivedType(tag: DW_TAG_member, name: "nextents", scope: !2124, file: !20, line: 407, baseType: !2135, size: 64, offset: 384)
!2137 = !DIDerivedType(tag: DW_TAG_member, name: "rm_xquota", scope: !2058, file: !20, line: 447, baseType: !2066, size: 32, offset: 320)
!2138 = !DIDerivedType(tag: DW_TAG_member, name: "s_export_op", scope: !758, file: !36, line: 1350, baseType: !2139, size: 32, offset: 384)
!2139 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2140, size: 32)
!2140 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2141)
!2141 = !DICompositeType(tag: DW_TAG_structure_type, name: "export_operations", file: !36, line: 45, flags: DIFlagFwdDecl)
!2142 = !DIDerivedType(tag: DW_TAG_member, name: "s_flags", scope: !758, file: !36, line: 1351, baseType: !377, size: 32, offset: 416)
!2143 = !DIDerivedType(tag: DW_TAG_member, name: "s_iflags", scope: !758, file: !36, line: 1352, baseType: !377, size: 32, offset: 448)
!2144 = !DIDerivedType(tag: DW_TAG_member, name: "s_magic", scope: !758, file: !36, line: 1353, baseType: !377, size: 32, offset: 480)
!2145 = !DIDerivedType(tag: DW_TAG_member, name: "s_root", scope: !758, file: !36, line: 1354, baseType: !536, size: 32, offset: 512)
!2146 = !DIDerivedType(tag: DW_TAG_member, name: "s_umount", scope: !758, file: !36, line: 1355, baseType: !944, size: 192, offset: 544)
!2147 = !DIDerivedType(tag: DW_TAG_member, name: "s_count", scope: !758, file: !36, line: 1356, baseType: !181, size: 32, offset: 736)
!2148 = !DIDerivedType(tag: DW_TAG_member, name: "s_active", scope: !758, file: !36, line: 1357, baseType: !365, size: 32, offset: 768)
!2149 = !DIDerivedType(tag: DW_TAG_member, name: "s_xattr", scope: !758, file: !36, line: 1361, baseType: !2150, size: 32, offset: 800)
!2150 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2151, size: 32)
!2151 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2152, size: 32)
!2152 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2153)
!2153 = !DICompositeType(tag: DW_TAG_structure_type, name: "xattr_handler", file: !36, line: 1361, flags: DIFlagFwdDecl)
!2154 = !DIDerivedType(tag: DW_TAG_member, name: "s_cop", scope: !758, file: !36, line: 1363, baseType: !2155, size: 32, offset: 832)
!2155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2156, size: 32)
!2156 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2157)
!2157 = !DICompositeType(tag: DW_TAG_structure_type, name: "fscrypt_operations", file: !36, line: 61, flags: DIFlagFwdDecl)
!2158 = !DIDerivedType(tag: DW_TAG_member, name: "s_anon", scope: !758, file: !36, line: 1365, baseType: !2159, size: 32, offset: 864)
!2159 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hlist_bl_head", file: !548, line: 34, size: 32, elements: !2160)
!2160 = !{!2161}
!2161 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !2159, file: !548, line: 35, baseType: !551, size: 32)
!2162 = !DIDerivedType(tag: DW_TAG_member, name: "s_mounts", scope: !758, file: !36, line: 1366, baseType: !187, size: 64, offset: 896)
!2163 = !DIDerivedType(tag: DW_TAG_member, name: "s_bdev", scope: !758, file: !36, line: 1367, baseType: !2164, size: 32, offset: 960)
!2164 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2165, size: 32)
!2165 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "block_device", file: !36, line: 420, size: 1056, elements: !2166)
!2166 = !{!2167, !2168, !2169, !2170, !2171, !2172, !2173, !2174, !2175, !2176, !2177, !2178, !2179, !2180, !2183, !2184, !2185, !2188, !2191, !2192, !2193, !2194, !2195}
!2167 = !DIDerivedType(tag: DW_TAG_member, name: "bd_dev", scope: !2165, file: !36, line: 421, baseType: !652, size: 32)
!2168 = !DIDerivedType(tag: DW_TAG_member, name: "bd_openers", scope: !2165, file: !36, line: 422, baseType: !181, size: 32, offset: 32)
!2169 = !DIDerivedType(tag: DW_TAG_member, name: "bd_inode", scope: !2165, file: !36, line: 423, baseType: !571, size: 32, offset: 64)
!2170 = !DIDerivedType(tag: DW_TAG_member, name: "bd_super", scope: !2165, file: !36, line: 424, baseType: !757, size: 32, offset: 96)
!2171 = !DIDerivedType(tag: DW_TAG_member, name: "bd_mutex", scope: !2165, file: !36, line: 425, baseType: !476, size: 160, offset: 128)
!2172 = !DIDerivedType(tag: DW_TAG_member, name: "bd_claiming", scope: !2165, file: !36, line: 426, baseType: !338, size: 32, offset: 288)
!2173 = !DIDerivedType(tag: DW_TAG_member, name: "bd_holder", scope: !2165, file: !36, line: 427, baseType: !338, size: 32, offset: 320)
!2174 = !DIDerivedType(tag: DW_TAG_member, name: "bd_holders", scope: !2165, file: !36, line: 428, baseType: !181, size: 32, offset: 352)
!2175 = !DIDerivedType(tag: DW_TAG_member, name: "bd_write_holder", scope: !2165, file: !36, line: 429, baseType: !332, size: 8, offset: 384)
!2176 = !DIDerivedType(tag: DW_TAG_member, name: "bd_holder_disks", scope: !2165, file: !36, line: 431, baseType: !187, size: 64, offset: 416)
!2177 = !DIDerivedType(tag: DW_TAG_member, name: "bd_contains", scope: !2165, file: !36, line: 433, baseType: !2164, size: 32, offset: 480)
!2178 = !DIDerivedType(tag: DW_TAG_member, name: "bd_block_size", scope: !2165, file: !36, line: 434, baseType: !7, size: 32, offset: 512)
!2179 = !DIDerivedType(tag: DW_TAG_member, name: "bd_partno", scope: !2165, file: !36, line: 435, baseType: !1095, size: 8, offset: 544)
!2180 = !DIDerivedType(tag: DW_TAG_member, name: "bd_part", scope: !2165, file: !36, line: 436, baseType: !2181, size: 32, offset: 576)
!2181 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2182, size: 32)
!2182 = !DICompositeType(tag: DW_TAG_structure_type, name: "hd_struct", file: !36, line: 436, flags: DIFlagFwdDecl)
!2183 = !DIDerivedType(tag: DW_TAG_member, name: "bd_part_count", scope: !2165, file: !36, line: 438, baseType: !7, size: 32, offset: 608)
!2184 = !DIDerivedType(tag: DW_TAG_member, name: "bd_invalidated", scope: !2165, file: !36, line: 439, baseType: !181, size: 32, offset: 640)
!2185 = !DIDerivedType(tag: DW_TAG_member, name: "bd_disk", scope: !2165, file: !36, line: 440, baseType: !2186, size: 32, offset: 672)
!2186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2187, size: 32)
!2187 = !DICompositeType(tag: DW_TAG_structure_type, name: "gendisk", file: !36, line: 440, flags: DIFlagFwdDecl)
!2188 = !DIDerivedType(tag: DW_TAG_member, name: "bd_queue", scope: !2165, file: !36, line: 441, baseType: !2189, size: 32, offset: 704)
!2189 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2190, size: 32)
!2190 = !DICompositeType(tag: DW_TAG_structure_type, name: "request_queue", file: !36, line: 418, flags: DIFlagFwdDecl)
!2191 = !DIDerivedType(tag: DW_TAG_member, name: "bd_bdi", scope: !2165, file: !36, line: 442, baseType: !1682, size: 32, offset: 736)
!2192 = !DIDerivedType(tag: DW_TAG_member, name: "bd_list", scope: !2165, file: !36, line: 443, baseType: !187, size: 64, offset: 768)
!2193 = !DIDerivedType(tag: DW_TAG_member, name: "bd_private", scope: !2165, file: !36, line: 450, baseType: !377, size: 32, offset: 832)
!2194 = !DIDerivedType(tag: DW_TAG_member, name: "bd_fsfreeze_count", scope: !2165, file: !36, line: 453, baseType: !181, size: 32, offset: 864)
!2195 = !DIDerivedType(tag: DW_TAG_member, name: "bd_fsfreeze_mutex", scope: !2165, file: !36, line: 455, baseType: !476, size: 160, offset: 896)
!2196 = !DIDerivedType(tag: DW_TAG_member, name: "s_bdi", scope: !758, file: !36, line: 1368, baseType: !1682, size: 32, offset: 992)
!2197 = !DIDerivedType(tag: DW_TAG_member, name: "s_mtd", scope: !758, file: !36, line: 1369, baseType: !2198, size: 32, offset: 1024)
!2198 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2199, size: 32)
!2199 = !DICompositeType(tag: DW_TAG_structure_type, name: "mtd_info", file: !36, line: 1369, flags: DIFlagFwdDecl)
!2200 = !DIDerivedType(tag: DW_TAG_member, name: "s_instances", scope: !758, file: !36, line: 1370, baseType: !786, size: 64, offset: 1056)
!2201 = !DIDerivedType(tag: DW_TAG_member, name: "s_quota_types", scope: !758, file: !36, line: 1371, baseType: !7, size: 32, offset: 1120)
!2202 = !DIDerivedType(tag: DW_TAG_member, name: "s_dquot", scope: !758, file: !36, line: 1372, baseType: !2203, size: 1792, offset: 1152)
!2203 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "quota_info", file: !20, line: 525, size: 1792, elements: !2204)
!2204 = !{!2205, !2206, !2207, !2209, !2241}
!2205 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2203, file: !20, line: 526, baseType: !7, size: 32)
!2206 = !DIDerivedType(tag: DW_TAG_member, name: "dqio_sem", scope: !2203, file: !20, line: 527, baseType: !944, size: 192, offset: 32)
!2207 = !DIDerivedType(tag: DW_TAG_member, name: "files", scope: !2203, file: !20, line: 528, baseType: !2208, size: 96, offset: 224)
!2208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !571, size: 96, elements: !272)
!2209 = !DIDerivedType(tag: DW_TAG_member, name: "info", scope: !2203, file: !20, line: 529, baseType: !2210, size: 1344, offset: 320)
!2210 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2211, size: 1344, elements: !272)
!2211 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mem_dqinfo", file: !20, line: 222, size: 448, elements: !2212)
!2212 = !{!2213, !2233, !2234, !2235, !2236, !2237, !2238, !2239, !2240}
!2213 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_format", scope: !2211, file: !20, line: 223, baseType: !2214, size: 32)
!2214 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2215, size: 32)
!2215 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "quota_format_type", file: !20, line: 450, size: 128, elements: !2216)
!2216 = !{!2217, !2218, !2231, !2232}
!2217 = !DIDerivedType(tag: DW_TAG_member, name: "qf_fmt_id", scope: !2215, file: !20, line: 451, baseType: !181, size: 32)
!2218 = !DIDerivedType(tag: DW_TAG_member, name: "qf_ops", scope: !2215, file: !20, line: 452, baseType: !2219, size: 32, offset: 32)
!2219 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2220, size: 32)
!2220 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2221)
!2221 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "quota_format_ops", file: !20, line: 311, size: 256, elements: !2222)
!2222 = !{!2223, !2224, !2225, !2226, !2227, !2228, !2229, !2230}
!2223 = !DIDerivedType(tag: DW_TAG_member, name: "check_quota_file", scope: !2221, file: !20, line: 312, baseType: !832, size: 32)
!2224 = !DIDerivedType(tag: DW_TAG_member, name: "read_file_info", scope: !2221, file: !20, line: 313, baseType: !832, size: 32, offset: 32)
!2225 = !DIDerivedType(tag: DW_TAG_member, name: "write_file_info", scope: !2221, file: !20, line: 314, baseType: !832, size: 32, offset: 64)
!2226 = !DIDerivedType(tag: DW_TAG_member, name: "free_file_info", scope: !2221, file: !20, line: 315, baseType: !832, size: 32, offset: 96)
!2227 = !DIDerivedType(tag: DW_TAG_member, name: "read_dqblk", scope: !2221, file: !20, line: 316, baseType: !2021, size: 32, offset: 128)
!2228 = !DIDerivedType(tag: DW_TAG_member, name: "commit_dqblk", scope: !2221, file: !20, line: 317, baseType: !2021, size: 32, offset: 160)
!2229 = !DIDerivedType(tag: DW_TAG_member, name: "release_dqblk", scope: !2221, file: !20, line: 318, baseType: !2021, size: 32, offset: 192)
!2230 = !DIDerivedType(tag: DW_TAG_member, name: "get_next_id", scope: !2221, file: !20, line: 319, baseType: !2051, size: 32, offset: 224)
!2231 = !DIDerivedType(tag: DW_TAG_member, name: "qf_owner", scope: !2215, file: !20, line: 453, baseType: !182, size: 32, offset: 64)
!2232 = !DIDerivedType(tag: DW_TAG_member, name: "qf_next", scope: !2215, file: !20, line: 454, baseType: !2214, size: 32, offset: 96)
!2233 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_fmt_id", scope: !2211, file: !20, line: 224, baseType: !181, size: 32, offset: 32)
!2234 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_dirty_list", scope: !2211, file: !20, line: 226, baseType: !187, size: 64, offset: 64)
!2235 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_flags", scope: !2211, file: !20, line: 227, baseType: !377, size: 32, offset: 128)
!2236 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_bgrace", scope: !2211, file: !20, line: 228, baseType: !7, size: 32, offset: 160)
!2237 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_igrace", scope: !2211, file: !20, line: 229, baseType: !7, size: 32, offset: 192)
!2238 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_max_spc_limit", scope: !2211, file: !20, line: 230, baseType: !906, size: 64, offset: 256)
!2239 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_max_ino_limit", scope: !2211, file: !20, line: 231, baseType: !906, size: 64, offset: 320)
!2240 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_priv", scope: !2211, file: !20, line: 232, baseType: !338, size: 32, offset: 384)
!2241 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !2203, file: !20, line: 530, baseType: !2242, size: 96, offset: 1664)
!2242 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2219, size: 96, elements: !272)
!2243 = !DIDerivedType(tag: DW_TAG_member, name: "s_writers", scope: !758, file: !36, line: 1374, baseType: !2244, size: 1856, offset: 2944)
!2244 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sb_writers", file: !36, line: 1334, size: 1856, elements: !2245)
!2245 = !{!2246, !2247, !2248}
!2246 = !DIDerivedType(tag: DW_TAG_member, name: "frozen", scope: !2244, file: !36, line: 1335, baseType: !181, size: 32)
!2247 = !DIDerivedType(tag: DW_TAG_member, name: "wait_unfrozen", scope: !2244, file: !36, line: 1336, baseType: !1270, size: 96, offset: 32)
!2248 = !DIDerivedType(tag: DW_TAG_member, name: "rw_sem", scope: !2244, file: !36, line: 1337, baseType: !2249, size: 1728, offset: 128)
!2249 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2250, size: 1728, elements: !272)
!2250 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "percpu_rw_semaphore", file: !2251, line: 12, size: 576, elements: !2252)
!2251 = !DIFile(filename: "./include/linux/percpu-rwsem.h", directory: "/home/swb/ldr-linux")
!2252 = !{!2253, !2262, !2264, !2265, !2270}
!2253 = !DIDerivedType(tag: DW_TAG_member, name: "rss", scope: !2250, file: !2251, line: 13, baseType: !2254, size: 288)
!2254 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rcu_sync", file: !52, line: 32, size: 288, elements: !2255)
!2255 = !{!2256, !2257, !2258, !2259, !2260, !2261}
!2256 = !DIDerivedType(tag: DW_TAG_member, name: "gp_state", scope: !2254, file: !52, line: 33, baseType: !181, size: 32)
!2257 = !DIDerivedType(tag: DW_TAG_member, name: "gp_count", scope: !2254, file: !52, line: 34, baseType: !181, size: 32, offset: 32)
!2258 = !DIDerivedType(tag: DW_TAG_member, name: "gp_wait", scope: !2254, file: !52, line: 35, baseType: !1270, size: 96, offset: 64)
!2259 = !DIDerivedType(tag: DW_TAG_member, name: "cb_state", scope: !2254, file: !52, line: 37, baseType: !181, size: 32, offset: 160)
!2260 = !DIDerivedType(tag: DW_TAG_member, name: "cb_head", scope: !2254, file: !52, line: 38, baseType: !427, size: 64, align: 32, offset: 192)
!2261 = !DIDerivedType(tag: DW_TAG_member, name: "gp_type", scope: !2254, file: !52, line: 40, baseType: !51, size: 32, offset: 256)
!2262 = !DIDerivedType(tag: DW_TAG_member, name: "read_count", scope: !2250, file: !2251, line: 14, baseType: !2263, size: 32, offset: 288)
!2263 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!2264 = !DIDerivedType(tag: DW_TAG_member, name: "rw_sem", scope: !2250, file: !2251, line: 15, baseType: !944, size: 192, offset: 320)
!2265 = !DIDerivedType(tag: DW_TAG_member, name: "writer", scope: !2250, file: !2251, line: 16, baseType: !2266, size: 32, offset: 512)
!2266 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rcuwait", file: !2267, line: 20, size: 32, elements: !2268)
!2267 = !DIFile(filename: "./include/linux/rcuwait.h", directory: "/home/swb/ldr-linux")
!2268 = !{!2269}
!2269 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !2266, file: !2267, line: 21, baseType: !953, size: 32)
!2270 = !DIDerivedType(tag: DW_TAG_member, name: "readers_block", scope: !2250, file: !2251, line: 17, baseType: !181, size: 32, offset: 544)
!2271 = !DIDerivedType(tag: DW_TAG_member, name: "s_id", scope: !758, file: !36, line: 1376, baseType: !2272, size: 256, offset: 4800)
!2272 = !DICompositeType(tag: DW_TAG_array_type, baseType: !195, size: 256, elements: !276)
!2273 = !DIDerivedType(tag: DW_TAG_member, name: "s_uuid", scope: !758, file: !36, line: 1377, baseType: !2274, size: 128, offset: 5056)
!2274 = !DIDerivedType(tag: DW_TAG_typedef, name: "uuid_t", file: !2275, line: 25, baseType: !2276)
!2275 = !DIFile(filename: "./include/linux/uuid.h", directory: "/home/swb/ldr-linux")
!2276 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !2275, line: 23, size: 128, elements: !2277)
!2277 = !{!2278}
!2278 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !2276, file: !2275, line: 24, baseType: !2279, size: 128)
!2279 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2280, size: 128, elements: !1593)
!2280 = !DIDerivedType(tag: DW_TAG_typedef, name: "__u8", file: !655, line: 21, baseType: !415)
!2281 = !DIDerivedType(tag: DW_TAG_member, name: "s_fs_info", scope: !758, file: !36, line: 1379, baseType: !338, size: 32, offset: 5184)
!2282 = !DIDerivedType(tag: DW_TAG_member, name: "s_max_links", scope: !758, file: !36, line: 1380, baseType: !7, size: 32, offset: 5216)
!2283 = !DIDerivedType(tag: DW_TAG_member, name: "s_mode", scope: !758, file: !36, line: 1381, baseType: !2284, size: 32, offset: 5248)
!2284 = !DIDerivedType(tag: DW_TAG_typedef, name: "fmode_t", file: !188, line: 159, baseType: !7)
!2285 = !DIDerivedType(tag: DW_TAG_member, name: "s_time_gran", scope: !758, file: !36, line: 1385, baseType: !236, size: 32, offset: 5280)
!2286 = !DIDerivedType(tag: DW_TAG_member, name: "s_vfs_rename_mutex", scope: !758, file: !36, line: 1391, baseType: !476, size: 160, offset: 5312)
!2287 = !DIDerivedType(tag: DW_TAG_member, name: "s_subtype", scope: !758, file: !36, line: 1397, baseType: !271, size: 32, offset: 5472)
!2288 = !DIDerivedType(tag: DW_TAG_member, name: "s_d_op", scope: !758, file: !36, line: 1399, baseType: !2289, size: 32, offset: 5504)
!2289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2290, size: 32)
!2290 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2291)
!2291 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dentry_operations", file: !534, line: 136, size: 512, align: 512, elements: !2292)
!2292 = !{!2293, !2297, !2298, !2305, !2311, !2315, !2319, !2323, !2324, !2328, !2332, !2337, !2341}
!2293 = !DIDerivedType(tag: DW_TAG_member, name: "d_revalidate", scope: !2291, file: !534, line: 137, baseType: !2294, size: 32)
!2294 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2295, size: 32)
!2295 = !DISubroutineType(types: !2296)
!2296 = !{!181, !536, !7}
!2297 = !DIDerivedType(tag: DW_TAG_member, name: "d_weak_revalidate", scope: !2291, file: !534, line: 138, baseType: !2294, size: 32, offset: 32)
!2298 = !DIDerivedType(tag: DW_TAG_member, name: "d_hash", scope: !2291, file: !534, line: 139, baseType: !2299, size: 32, offset: 64)
!2299 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2300, size: 32)
!2300 = !DISubroutineType(types: !2301)
!2301 = !{!181, !2302, !2304}
!2302 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2303, size: 32)
!2303 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !537)
!2304 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !556, size: 32)
!2305 = !DIDerivedType(tag: DW_TAG_member, name: "d_compare", scope: !2291, file: !534, line: 140, baseType: !2306, size: 32, offset: 96)
!2306 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2307, size: 32)
!2307 = !DISubroutineType(types: !2308)
!2308 = !{!181, !2302, !7, !206, !2309}
!2309 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2310, size: 32)
!2310 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !556)
!2311 = !DIDerivedType(tag: DW_TAG_member, name: "d_delete", scope: !2291, file: !534, line: 142, baseType: !2312, size: 32, offset: 128)
!2312 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2313, size: 32)
!2313 = !DISubroutineType(types: !2314)
!2314 = !{!181, !2302}
!2315 = !DIDerivedType(tag: DW_TAG_member, name: "d_init", scope: !2291, file: !534, line: 143, baseType: !2316, size: 32, offset: 160)
!2316 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2317, size: 32)
!2317 = !DISubroutineType(types: !2318)
!2318 = !{!181, !536}
!2319 = !DIDerivedType(tag: DW_TAG_member, name: "d_release", scope: !2291, file: !534, line: 144, baseType: !2320, size: 32, offset: 192)
!2320 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2321, size: 32)
!2321 = !DISubroutineType(types: !2322)
!2322 = !{null, !536}
!2323 = !DIDerivedType(tag: DW_TAG_member, name: "d_prune", scope: !2291, file: !534, line: 145, baseType: !2320, size: 32, offset: 224)
!2324 = !DIDerivedType(tag: DW_TAG_member, name: "d_iput", scope: !2291, file: !534, line: 146, baseType: !2325, size: 32, offset: 256)
!2325 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2326, size: 32)
!2326 = !DISubroutineType(types: !2327)
!2327 = !{null, !536, !571}
!2328 = !DIDerivedType(tag: DW_TAG_member, name: "d_dname", scope: !2291, file: !534, line: 147, baseType: !2329, size: 32, offset: 288)
!2329 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2330, size: 32)
!2330 = !DISubroutineType(types: !2331)
!2331 = !{!271, !536, !271, !181}
!2332 = !DIDerivedType(tag: DW_TAG_member, name: "d_automount", scope: !2291, file: !534, line: 148, baseType: !2333, size: 32, offset: 320)
!2333 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2334, size: 32)
!2334 = !DISubroutineType(types: !2335)
!2335 = !{!532, !2336}
!2336 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !528, size: 32)
!2337 = !DIDerivedType(tag: DW_TAG_member, name: "d_manage", scope: !2291, file: !534, line: 149, baseType: !2338, size: 32, offset: 352)
!2338 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2339, size: 32)
!2339 = !DISubroutineType(types: !2340)
!2340 = !{!181, !689, !332}
!2341 = !DIDerivedType(tag: DW_TAG_member, name: "d_real", scope: !2291, file: !534, line: 150, baseType: !2342, size: 32, offset: 384)
!2342 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2343, size: 32)
!2343 = !DISubroutineType(types: !2344)
!2344 = !{!536, !536, !2345, !7, !7}
!2345 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2346, size: 32)
!2346 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !572)
!2347 = !DIDerivedType(tag: DW_TAG_member, name: "cleancache_poolid", scope: !758, file: !36, line: 1404, baseType: !181, size: 32, offset: 5536)
!2348 = !DIDerivedType(tag: DW_TAG_member, name: "s_shrink", scope: !758, file: !36, line: 1406, baseType: !2349, size: 256, offset: 5568)
!2349 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "shrinker", file: !2007, line: 57, size: 256, elements: !2350)
!2350 = !{!2351, !2356, !2357, !2358, !2359, !2360, !2361}
!2351 = !DIDerivedType(tag: DW_TAG_member, name: "count_objects", scope: !2349, file: !2007, line: 58, baseType: !2352, size: 32)
!2352 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2353, size: 32)
!2353 = !DISubroutineType(types: !2354)
!2354 = !{!377, !2355, !2005}
!2355 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2349, size: 32)
!2356 = !DIDerivedType(tag: DW_TAG_member, name: "scan_objects", scope: !2349, file: !2007, line: 60, baseType: !2352, size: 32, offset: 32)
!2357 = !DIDerivedType(tag: DW_TAG_member, name: "seeks", scope: !2349, file: !2007, line: 63, baseType: !181, size: 32, offset: 64)
!2358 = !DIDerivedType(tag: DW_TAG_member, name: "batch", scope: !2349, file: !2007, line: 64, baseType: !679, size: 32, offset: 96)
!2359 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2349, file: !2007, line: 65, baseType: !377, size: 32, offset: 128)
!2360 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2349, file: !2007, line: 68, baseType: !187, size: 64, offset: 160)
!2361 = !DIDerivedType(tag: DW_TAG_member, name: "nr_deferred", scope: !2349, file: !2007, line: 70, baseType: !2362, size: 32, offset: 224)
!2362 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !480, size: 32)
!2363 = !DIDerivedType(tag: DW_TAG_member, name: "s_remove_count", scope: !758, file: !36, line: 1409, baseType: !480, size: 32, offset: 5824)
!2364 = !DIDerivedType(tag: DW_TAG_member, name: "s_readonly_remount", scope: !758, file: !36, line: 1412, baseType: !181, size: 32, offset: 5856)
!2365 = !DIDerivedType(tag: DW_TAG_member, name: "s_dio_done_wq", scope: !758, file: !36, line: 1415, baseType: !2366, size: 32, offset: 5888)
!2366 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2367, size: 32)
!2367 = !DICompositeType(tag: DW_TAG_structure_type, name: "workqueue_struct", file: !1292, line: 17, flags: DIFlagFwdDecl)
!2368 = !DIDerivedType(tag: DW_TAG_member, name: "s_pins", scope: !758, file: !36, line: 1416, baseType: !782, size: 32, offset: 5920)
!2369 = !DIDerivedType(tag: DW_TAG_member, name: "s_user_ns", scope: !758, file: !36, line: 1423, baseType: !1283, size: 32, offset: 5952)
!2370 = !DIDerivedType(tag: DW_TAG_member, name: "s_dentry_lru", scope: !758, file: !36, line: 1429, baseType: !2371, size: 96, align: 512, offset: 6144)
!2371 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_lru", file: !2372, line: 51, size: 96, elements: !2373)
!2372 = !DIFile(filename: "./include/linux/list_lru.h", directory: "/home/swb/ldr-linux")
!2373 = !{!2374, !2392}
!2374 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !2371, file: !2372, line: 52, baseType: !2375, size: 32)
!2375 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2376, size: 32)
!2376 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_lru_node", file: !2372, line: 39, size: 512, align: 512, elements: !2377)
!2377 = !{!2378, !2379, !2384, !2391}
!2378 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !2376, file: !2372, line: 41, baseType: !217, size: 32)
!2379 = !DIDerivedType(tag: DW_TAG_member, name: "lru", scope: !2376, file: !2372, line: 43, baseType: !2380, size: 96, offset: 32)
!2380 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_lru_one", file: !2372, line: 28, size: 96, elements: !2381)
!2381 = !{!2382, !2383}
!2382 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2380, file: !2372, line: 29, baseType: !187, size: 64)
!2383 = !DIDerivedType(tag: DW_TAG_member, name: "nr_items", scope: !2380, file: !2372, line: 31, baseType: !679, size: 32, offset: 64)
!2384 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_lrus", scope: !2376, file: !2372, line: 46, baseType: !2385, size: 32, offset: 128)
!2385 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2386, size: 32)
!2386 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_lru_memcg", file: !2372, line: 34, elements: !2387)
!2387 = !{!2388}
!2388 = !DIDerivedType(tag: DW_TAG_member, name: "lru", scope: !2386, file: !2372, line: 36, baseType: !2389)
!2389 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2390, elements: !1586)
!2390 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2380, size: 32)
!2391 = !DIDerivedType(tag: DW_TAG_member, name: "nr_items", scope: !2376, file: !2372, line: 48, baseType: !679, size: 32, offset: 160)
!2392 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2371, file: !2372, line: 54, baseType: !187, size: 64, offset: 32)
!2393 = !DIDerivedType(tag: DW_TAG_member, name: "s_inode_lru", scope: !758, file: !36, line: 1430, baseType: !2371, size: 96, align: 512, offset: 6656)
!2394 = !DIDerivedType(tag: DW_TAG_member, name: "rcu", scope: !758, file: !36, line: 1431, baseType: !427, size: 64, align: 32, offset: 6752)
!2395 = !DIDerivedType(tag: DW_TAG_member, name: "destroy_work", scope: !758, file: !36, line: 1432, baseType: !1291, size: 128, offset: 6816)
!2396 = !DIDerivedType(tag: DW_TAG_member, name: "s_sync_lock", scope: !758, file: !36, line: 1434, baseType: !476, size: 160, offset: 6944)
!2397 = !DIDerivedType(tag: DW_TAG_member, name: "s_stack_depth", scope: !758, file: !36, line: 1439, baseType: !181, size: 32, offset: 7104)
!2398 = !DIDerivedType(tag: DW_TAG_member, name: "s_inode_list_lock", scope: !758, file: !36, line: 1442, baseType: !217, size: 32, align: 512, offset: 7168)
!2399 = !DIDerivedType(tag: DW_TAG_member, name: "s_inodes", scope: !758, file: !36, line: 1443, baseType: !187, size: 64, offset: 7200)
!2400 = !DIDerivedType(tag: DW_TAG_member, name: "s_inode_wblist_lock", scope: !758, file: !36, line: 1445, baseType: !217, size: 32, offset: 7264)
!2401 = !DIDerivedType(tag: DW_TAG_member, name: "s_inodes_wb", scope: !758, file: !36, line: 1446, baseType: !187, size: 64, offset: 7296)
!2402 = !DIDerivedType(tag: DW_TAG_member, name: "i_mapping", scope: !572, file: !36, line: 586, baseType: !931, size: 32, offset: 256)
!2403 = !DIDerivedType(tag: DW_TAG_member, name: "i_ino", scope: !572, file: !36, line: 593, baseType: !377, size: 32, offset: 288)
!2404 = !DIDerivedType(tag: DW_TAG_member, scope: !572, file: !36, line: 601, baseType: !2405, size: 32, offset: 320)
!2405 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !572, file: !36, line: 601, size: 32, elements: !2406)
!2406 = !{!2407, !2409}
!2407 = !DIDerivedType(tag: DW_TAG_member, name: "i_nlink", scope: !2405, file: !36, line: 602, baseType: !2408, size: 32)
!2408 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!2409 = !DIDerivedType(tag: DW_TAG_member, name: "__i_nlink", scope: !2405, file: !36, line: 603, baseType: !7, size: 32)
!2410 = !DIDerivedType(tag: DW_TAG_member, name: "i_rdev", scope: !572, file: !36, line: 605, baseType: !652, size: 32, offset: 352)
!2411 = !DIDerivedType(tag: DW_TAG_member, name: "i_size", scope: !572, file: !36, line: 606, baseType: !468, size: 64, offset: 384)
!2412 = !DIDerivedType(tag: DW_TAG_member, name: "i_atime", scope: !572, file: !36, line: 607, baseType: !673, size: 64, offset: 448)
!2413 = !DIDerivedType(tag: DW_TAG_member, name: "i_mtime", scope: !572, file: !36, line: 608, baseType: !673, size: 64, offset: 512)
!2414 = !DIDerivedType(tag: DW_TAG_member, name: "i_ctime", scope: !572, file: !36, line: 609, baseType: !673, size: 64, offset: 576)
!2415 = !DIDerivedType(tag: DW_TAG_member, name: "i_lock", scope: !572, file: !36, line: 610, baseType: !217, size: 32, offset: 640)
!2416 = !DIDerivedType(tag: DW_TAG_member, name: "i_bytes", scope: !572, file: !36, line: 611, baseType: !243, size: 16, offset: 672)
!2417 = !DIDerivedType(tag: DW_TAG_member, name: "i_blkbits", scope: !572, file: !36, line: 612, baseType: !7, size: 32, offset: 704)
!2418 = !DIDerivedType(tag: DW_TAG_member, name: "i_write_hint", scope: !572, file: !36, line: 613, baseType: !35, size: 32, offset: 736)
!2419 = !DIDerivedType(tag: DW_TAG_member, name: "i_blocks", scope: !572, file: !36, line: 614, baseType: !2135, size: 64, offset: 768)
!2420 = !DIDerivedType(tag: DW_TAG_member, name: "i_size_seqcount", scope: !572, file: !36, line: 617, baseType: !541, size: 32, offset: 832)
!2421 = !DIDerivedType(tag: DW_TAG_member, name: "i_state", scope: !572, file: !36, line: 621, baseType: !377, size: 32, offset: 864)
!2422 = !DIDerivedType(tag: DW_TAG_member, name: "i_rwsem", scope: !572, file: !36, line: 622, baseType: !944, size: 192, offset: 896)
!2423 = !DIDerivedType(tag: DW_TAG_member, name: "dirtied_when", scope: !572, file: !36, line: 624, baseType: !377, size: 32, offset: 1088)
!2424 = !DIDerivedType(tag: DW_TAG_member, name: "dirtied_time_when", scope: !572, file: !36, line: 625, baseType: !377, size: 32, offset: 1120)
!2425 = !DIDerivedType(tag: DW_TAG_member, name: "i_hash", scope: !572, file: !36, line: 627, baseType: !786, size: 64, offset: 1152)
!2426 = !DIDerivedType(tag: DW_TAG_member, name: "i_io_list", scope: !572, file: !36, line: 628, baseType: !187, size: 64, offset: 1216)
!2427 = !DIDerivedType(tag: DW_TAG_member, name: "i_lru", scope: !572, file: !36, line: 637, baseType: !187, size: 64, offset: 1280)
!2428 = !DIDerivedType(tag: DW_TAG_member, name: "i_sb_list", scope: !572, file: !36, line: 638, baseType: !187, size: 64, offset: 1344)
!2429 = !DIDerivedType(tag: DW_TAG_member, name: "i_wb_list", scope: !572, file: !36, line: 639, baseType: !187, size: 64, offset: 1408)
!2430 = !DIDerivedType(tag: DW_TAG_member, scope: !572, file: !36, line: 640, baseType: !2431, size: 64, offset: 1472)
!2431 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !572, file: !36, line: 640, size: 64, elements: !2432)
!2432 = !{!2433, !2434}
!2433 = !DIDerivedType(tag: DW_TAG_member, name: "i_dentry", scope: !2431, file: !36, line: 641, baseType: !782, size: 32)
!2434 = !DIDerivedType(tag: DW_TAG_member, name: "i_rcu", scope: !2431, file: !36, line: 642, baseType: !427, size: 64, align: 32)
!2435 = !DIDerivedType(tag: DW_TAG_member, name: "i_version", scope: !572, file: !36, line: 644, baseType: !473, size: 64, offset: 1536)
!2436 = !DIDerivedType(tag: DW_TAG_member, name: "i_count", scope: !572, file: !36, line: 645, baseType: !365, size: 32, offset: 1600)
!2437 = !DIDerivedType(tag: DW_TAG_member, name: "i_dio_count", scope: !572, file: !36, line: 646, baseType: !365, size: 32, offset: 1632)
!2438 = !DIDerivedType(tag: DW_TAG_member, name: "i_writecount", scope: !572, file: !36, line: 647, baseType: !365, size: 32, offset: 1664)
!2439 = !DIDerivedType(tag: DW_TAG_member, name: "i_fop", scope: !572, file: !36, line: 651, baseType: !2440, size: 32, offset: 1696)
!2440 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2441, size: 32)
!2441 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2442)
!2442 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_operations", file: !36, line: 1695, size: 960, elements: !2443)
!2443 = !{!2444, !2445, !2449, !2453, !2457, !2458, !2459, !2473, !2474, !2480, !2484, !2485, !2489, !2493, !2498, !2499, !2503, !2507, !2613, !2617, !2618, !2622, !2623, !2627, !2631, !2636, !2640, !2644, !2648, !2652}
!2444 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !2442, file: !36, line: 1696, baseType: !182, size: 32)
!2445 = !DIDerivedType(tag: DW_TAG_member, name: "llseek", scope: !2442, file: !36, line: 1697, baseType: !2446, size: 32, offset: 32)
!2446 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2447, size: 32)
!2447 = !DISubroutineType(types: !2448)
!2448 = !{!468, !684, !468, !181}
!2449 = !DIDerivedType(tag: DW_TAG_member, name: "read", scope: !2442, file: !36, line: 1698, baseType: !2450, size: 32, offset: 64)
!2450 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2451, size: 32)
!2451 = !DISubroutineType(types: !2452)
!2452 = !{!302, !684, !271, !315, !498}
!2453 = !DIDerivedType(tag: DW_TAG_member, name: "write", scope: !2442, file: !36, line: 1699, baseType: !2454, size: 32, offset: 96)
!2454 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2455, size: 32)
!2455 = !DISubroutineType(types: !2456)
!2456 = !{!302, !684, !206, !315, !498}
!2457 = !DIDerivedType(tag: DW_TAG_member, name: "read_iter", scope: !2442, file: !36, line: 1700, baseType: !1883, size: 32, offset: 128)
!2458 = !DIDerivedType(tag: DW_TAG_member, name: "write_iter", scope: !2442, file: !36, line: 1701, baseType: !1883, size: 32, offset: 160)
!2459 = !DIDerivedType(tag: DW_TAG_member, name: "iterate", scope: !2442, file: !36, line: 1702, baseType: !2460, size: 32, offset: 192)
!2460 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2461, size: 32)
!2461 = !DISubroutineType(types: !2462)
!2462 = !{!181, !684, !2463}
!2463 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2464, size: 32)
!2464 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dir_context", file: !36, line: 1660, size: 128, elements: !2465)
!2465 = !{!2466, !2472}
!2466 = !DIDerivedType(tag: DW_TAG_member, name: "actor", scope: !2464, file: !36, line: 1661, baseType: !2467, size: 32)
!2467 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2468)
!2468 = !DIDerivedType(tag: DW_TAG_typedef, name: "filldir_t", file: !36, line: 1657, baseType: !2469)
!2469 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2470, size: 32)
!2470 = !DISubroutineType(types: !2471)
!2471 = !{!181, !2463, !206, !181, !468, !473, !7}
!2472 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2464, file: !36, line: 1662, baseType: !468, size: 64, offset: 64)
!2473 = !DIDerivedType(tag: DW_TAG_member, name: "iterate_shared", scope: !2442, file: !36, line: 1703, baseType: !2460, size: 32, offset: 224)
!2474 = !DIDerivedType(tag: DW_TAG_member, name: "poll", scope: !2442, file: !36, line: 1704, baseType: !2475, size: 32, offset: 256)
!2475 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2476, size: 32)
!2476 = !DISubroutineType(types: !2477)
!2477 = !{!7, !684, !2478}
!2478 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2479, size: 32)
!2479 = !DICompositeType(tag: DW_TAG_structure_type, name: "poll_table_struct", file: !36, line: 51, flags: DIFlagFwdDecl)
!2480 = !DIDerivedType(tag: DW_TAG_member, name: "unlocked_ioctl", scope: !2442, file: !36, line: 1705, baseType: !2481, size: 32, offset: 288)
!2481 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2482, size: 32)
!2482 = !DISubroutineType(types: !2483)
!2483 = !{!679, !684, !7, !377}
!2484 = !DIDerivedType(tag: DW_TAG_member, name: "compat_ioctl", scope: !2442, file: !36, line: 1706, baseType: !2481, size: 32, offset: 320)
!2485 = !DIDerivedType(tag: DW_TAG_member, name: "mmap", scope: !2442, file: !36, line: 1707, baseType: !2486, size: 32, offset: 352)
!2486 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2487, size: 32)
!2487 = !DISubroutineType(types: !2488)
!2488 = !{!181, !684, !1146}
!2489 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !2442, file: !36, line: 1708, baseType: !2490, size: 32, offset: 384)
!2490 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2491, size: 32)
!2491 = !DISubroutineType(types: !2492)
!2492 = !{!181, !571, !684}
!2493 = !DIDerivedType(tag: DW_TAG_member, name: "flush", scope: !2442, file: !36, line: 1709, baseType: !2494, size: 32, offset: 416)
!2494 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2495, size: 32)
!2495 = !DISubroutineType(types: !2496)
!2496 = !{!181, !684, !2497}
!2497 = !DIDerivedType(tag: DW_TAG_typedef, name: "fl_owner_t", file: !36, line: 943, baseType: !338)
!2498 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !2442, file: !36, line: 1710, baseType: !2490, size: 32, offset: 448)
!2499 = !DIDerivedType(tag: DW_TAG_member, name: "fsync", scope: !2442, file: !36, line: 1711, baseType: !2500, size: 32, offset: 480)
!2500 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2501, size: 32)
!2501 = !DISubroutineType(types: !2502)
!2502 = !{!181, !684, !468, !468, !181}
!2503 = !DIDerivedType(tag: DW_TAG_member, name: "fasync", scope: !2442, file: !36, line: 1712, baseType: !2504, size: 32, offset: 512)
!2504 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2505, size: 32)
!2505 = !DISubroutineType(types: !2506)
!2506 = !{!181, !181, !684, !181}
!2507 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !2442, file: !36, line: 1713, baseType: !2508, size: 32, offset: 544)
!2508 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2509, size: 32)
!2509 = !DISubroutineType(types: !2510)
!2510 = !{!181, !684, !181, !2511}
!2511 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2512, size: 32)
!2512 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_lock", file: !36, line: 999, size: 960, elements: !2513)
!2513 = !{!2514, !2515, !2516, !2517, !2518, !2519, !2520, !2521, !2522, !2523, !2524, !2525, !2526, !2527, !2537, !2538, !2539, !2552, !2590}
!2514 = !DIDerivedType(tag: DW_TAG_member, name: "fl_next", scope: !2512, file: !36, line: 1000, baseType: !2511, size: 32)
!2515 = !DIDerivedType(tag: DW_TAG_member, name: "fl_list", scope: !2512, file: !36, line: 1001, baseType: !187, size: 64, offset: 32)
!2516 = !DIDerivedType(tag: DW_TAG_member, name: "fl_link", scope: !2512, file: !36, line: 1002, baseType: !786, size: 64, offset: 96)
!2517 = !DIDerivedType(tag: DW_TAG_member, name: "fl_block", scope: !2512, file: !36, line: 1003, baseType: !187, size: 64, offset: 160)
!2518 = !DIDerivedType(tag: DW_TAG_member, name: "fl_owner", scope: !2512, file: !36, line: 1004, baseType: !2497, size: 32, offset: 224)
!2519 = !DIDerivedType(tag: DW_TAG_member, name: "fl_flags", scope: !2512, file: !36, line: 1005, baseType: !7, size: 32, offset: 256)
!2520 = !DIDerivedType(tag: DW_TAG_member, name: "fl_type", scope: !2512, file: !36, line: 1006, baseType: !415, size: 8, offset: 288)
!2521 = !DIDerivedType(tag: DW_TAG_member, name: "fl_pid", scope: !2512, file: !36, line: 1007, baseType: !7, size: 32, offset: 320)
!2522 = !DIDerivedType(tag: DW_TAG_member, name: "fl_link_cpu", scope: !2512, file: !36, line: 1008, baseType: !181, size: 32, offset: 352)
!2523 = !DIDerivedType(tag: DW_TAG_member, name: "fl_wait", scope: !2512, file: !36, line: 1009, baseType: !1270, size: 96, offset: 384)
!2524 = !DIDerivedType(tag: DW_TAG_member, name: "fl_file", scope: !2512, file: !36, line: 1010, baseType: !684, size: 32, offset: 480)
!2525 = !DIDerivedType(tag: DW_TAG_member, name: "fl_start", scope: !2512, file: !36, line: 1011, baseType: !468, size: 64, offset: 512)
!2526 = !DIDerivedType(tag: DW_TAG_member, name: "fl_end", scope: !2512, file: !36, line: 1012, baseType: !468, size: 64, offset: 576)
!2527 = !DIDerivedType(tag: DW_TAG_member, name: "fl_fasync", scope: !2512, file: !36, line: 1014, baseType: !2528, size: 32, offset: 640)
!2528 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2529, size: 32)
!2529 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fasync_struct", file: !36, line: 1249, size: 224, elements: !2530)
!2530 = !{!2531, !2532, !2533, !2534, !2535, !2536}
!2531 = !DIDerivedType(tag: DW_TAG_member, name: "fa_lock", scope: !2529, file: !36, line: 1250, baseType: !217, size: 32)
!2532 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !2529, file: !36, line: 1251, baseType: !181, size: 32, offset: 32)
!2533 = !DIDerivedType(tag: DW_TAG_member, name: "fa_fd", scope: !2529, file: !36, line: 1252, baseType: !181, size: 32, offset: 64)
!2534 = !DIDerivedType(tag: DW_TAG_member, name: "fa_next", scope: !2529, file: !36, line: 1253, baseType: !2528, size: 32, offset: 96)
!2535 = !DIDerivedType(tag: DW_TAG_member, name: "fa_file", scope: !2529, file: !36, line: 1254, baseType: !684, size: 32, offset: 128)
!2536 = !DIDerivedType(tag: DW_TAG_member, name: "fa_rcu", scope: !2529, file: !36, line: 1255, baseType: !427, size: 64, align: 32, offset: 160)
!2537 = !DIDerivedType(tag: DW_TAG_member, name: "fl_break_time", scope: !2512, file: !36, line: 1016, baseType: !377, size: 32, offset: 672)
!2538 = !DIDerivedType(tag: DW_TAG_member, name: "fl_downgrade_time", scope: !2512, file: !36, line: 1017, baseType: !377, size: 32, offset: 704)
!2539 = !DIDerivedType(tag: DW_TAG_member, name: "fl_ops", scope: !2512, file: !36, line: 1019, baseType: !2540, size: 32, offset: 736)
!2540 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2541, size: 32)
!2541 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2542)
!2542 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_lock_operations", file: !36, line: 947, size: 64, elements: !2543)
!2543 = !{!2544, !2548}
!2544 = !DIDerivedType(tag: DW_TAG_member, name: "fl_copy_lock", scope: !2542, file: !36, line: 948, baseType: !2545, size: 32)
!2545 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2546, size: 32)
!2546 = !DISubroutineType(types: !2547)
!2547 = !{null, !2511, !2511}
!2548 = !DIDerivedType(tag: DW_TAG_member, name: "fl_release_private", scope: !2542, file: !36, line: 949, baseType: !2549, size: 32, offset: 32)
!2549 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2550, size: 32)
!2550 = !DISubroutineType(types: !2551)
!2551 = !{null, !2511}
!2552 = !DIDerivedType(tag: DW_TAG_member, name: "fl_lmops", scope: !2512, file: !36, line: 1020, baseType: !2553, size: 32, offset: 768)
!2553 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2554, size: 32)
!2554 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2555)
!2555 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "lock_manager_operations", file: !36, line: 952, size: 288, elements: !2556)
!2556 = !{!2557, !2561, !2565, !2569, !2573, !2574, !2578, !2582, !2586}
!2557 = !DIDerivedType(tag: DW_TAG_member, name: "lm_compare_owner", scope: !2555, file: !36, line: 953, baseType: !2558, size: 32)
!2558 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2559, size: 32)
!2559 = !DISubroutineType(types: !2560)
!2560 = !{!181, !2511, !2511}
!2561 = !DIDerivedType(tag: DW_TAG_member, name: "lm_owner_key", scope: !2555, file: !36, line: 954, baseType: !2562, size: 32, offset: 32)
!2562 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2563, size: 32)
!2563 = !DISubroutineType(types: !2564)
!2564 = !{!377, !2511}
!2565 = !DIDerivedType(tag: DW_TAG_member, name: "lm_get_owner", scope: !2555, file: !36, line: 955, baseType: !2566, size: 32, offset: 64)
!2566 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2567, size: 32)
!2567 = !DISubroutineType(types: !2568)
!2568 = !{!2497, !2497}
!2569 = !DIDerivedType(tag: DW_TAG_member, name: "lm_put_owner", scope: !2555, file: !36, line: 956, baseType: !2570, size: 32, offset: 96)
!2570 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2571, size: 32)
!2571 = !DISubroutineType(types: !2572)
!2572 = !{null, !2497}
!2573 = !DIDerivedType(tag: DW_TAG_member, name: "lm_notify", scope: !2555, file: !36, line: 957, baseType: !2549, size: 32, offset: 128)
!2574 = !DIDerivedType(tag: DW_TAG_member, name: "lm_grant", scope: !2555, file: !36, line: 958, baseType: !2575, size: 32, offset: 160)
!2575 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2576, size: 32)
!2576 = !DISubroutineType(types: !2577)
!2577 = !{!181, !2511, !181}
!2578 = !DIDerivedType(tag: DW_TAG_member, name: "lm_break", scope: !2555, file: !36, line: 959, baseType: !2579, size: 32, offset: 192)
!2579 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2580, size: 32)
!2580 = !DISubroutineType(types: !2581)
!2581 = !{!332, !2511}
!2582 = !DIDerivedType(tag: DW_TAG_member, name: "lm_change", scope: !2555, file: !36, line: 960, baseType: !2583, size: 32, offset: 224)
!2583 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2584, size: 32)
!2584 = !DISubroutineType(types: !2585)
!2585 = !{!181, !2511, !181, !191}
!2586 = !DIDerivedType(tag: DW_TAG_member, name: "lm_setup", scope: !2555, file: !36, line: 961, baseType: !2587, size: 32, offset: 256)
!2587 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2588, size: 32)
!2588 = !DISubroutineType(types: !2589)
!2589 = !{null, !2511, !1860}
!2590 = !DIDerivedType(tag: DW_TAG_member, name: "fl_u", scope: !2512, file: !36, line: 1028, baseType: !2591, size: 128, offset: 800)
!2591 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !2512, file: !36, line: 1021, size: 128, elements: !2592)
!2592 = !{!2593, !2602, !2608}
!2593 = !DIDerivedType(tag: DW_TAG_member, name: "nfs_fl", scope: !2591, file: !36, line: 1022, baseType: !2594, size: 128)
!2594 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "nfs_lock_info", file: !2595, line: 10, size: 128, elements: !2596)
!2595 = !DIFile(filename: "./include/linux/nfs_fs_i.h", directory: "/home/swb/ldr-linux")
!2596 = !{!2597, !2598, !2601}
!2597 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !2594, file: !2595, line: 11, baseType: !236, size: 32)
!2598 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !2594, file: !2595, line: 12, baseType: !2599, size: 32, offset: 32)
!2599 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2600, size: 32)
!2600 = !DICompositeType(tag: DW_TAG_structure_type, name: "nlm_lockowner", file: !2595, line: 5, flags: DIFlagFwdDecl)
!2601 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2594, file: !2595, line: 13, baseType: !187, size: 64, offset: 64)
!2602 = !DIDerivedType(tag: DW_TAG_member, name: "nfs4_fl", scope: !2591, file: !36, line: 1023, baseType: !2603, size: 32)
!2603 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "nfs4_lock_info", file: !2595, line: 17, size: 32, elements: !2604)
!2604 = !{!2605}
!2605 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !2603, file: !2595, line: 18, baseType: !2606, size: 32)
!2606 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2607, size: 32)
!2607 = !DICompositeType(tag: DW_TAG_structure_type, name: "nfs4_lock_state", file: !2595, line: 16, flags: DIFlagFwdDecl)
!2608 = !DIDerivedType(tag: DW_TAG_member, name: "afs", scope: !2591, file: !36, line: 1027, baseType: !2609, size: 96)
!2609 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !2591, file: !36, line: 1024, size: 96, elements: !2610)
!2610 = !{!2611, !2612}
!2611 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !2609, file: !36, line: 1025, baseType: !187, size: 64)
!2612 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !2609, file: !36, line: 1026, baseType: !181, size: 32, offset: 64)
!2613 = !DIDerivedType(tag: DW_TAG_member, name: "sendpage", scope: !2442, file: !36, line: 1714, baseType: !2614, size: 32, offset: 576)
!2614 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2615, size: 32)
!2615 = !DISubroutineType(types: !2616)
!2616 = !{!302, !684, !922, !181, !315, !498, !181}
!2617 = !DIDerivedType(tag: DW_TAG_member, name: "get_unmapped_area", scope: !2442, file: !36, line: 1715, baseType: !1183, size: 32, offset: 608)
!2618 = !DIDerivedType(tag: DW_TAG_member, name: "check_flags", scope: !2442, file: !36, line: 1716, baseType: !2619, size: 32, offset: 640)
!2619 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2620, size: 32)
!2620 = !DISubroutineType(types: !2621)
!2621 = !{!181, !181}
!2622 = !DIDerivedType(tag: DW_TAG_member, name: "flock", scope: !2442, file: !36, line: 1717, baseType: !2508, size: 32, offset: 672)
!2623 = !DIDerivedType(tag: DW_TAG_member, name: "splice_write", scope: !2442, file: !36, line: 1718, baseType: !2624, size: 32, offset: 704)
!2624 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2625, size: 32)
!2625 = !DISubroutineType(types: !2626)
!2626 = !{!302, !1789, !684, !498, !315, !7}
!2627 = !DIDerivedType(tag: DW_TAG_member, name: "splice_read", scope: !2442, file: !36, line: 1719, baseType: !2628, size: 32, offset: 736)
!2628 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2629, size: 32)
!2629 = !DISubroutineType(types: !2630)
!2630 = !{!302, !684, !498, !1789, !315, !7}
!2631 = !DIDerivedType(tag: DW_TAG_member, name: "setlease", scope: !2442, file: !36, line: 1720, baseType: !2632, size: 32, offset: 768)
!2632 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2633, size: 32)
!2633 = !DISubroutineType(types: !2634)
!2634 = !{!181, !684, !679, !2635, !1860}
!2635 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2511, size: 32)
!2636 = !DIDerivedType(tag: DW_TAG_member, name: "fallocate", scope: !2442, file: !36, line: 1721, baseType: !2637, size: 32, offset: 800)
!2637 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2638, size: 32)
!2638 = !DISubroutineType(types: !2639)
!2639 = !{!679, !684, !181, !468, !468}
!2640 = !DIDerivedType(tag: DW_TAG_member, name: "show_fdinfo", scope: !2442, file: !36, line: 1723, baseType: !2641, size: 32, offset: 832)
!2641 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2642, size: 32)
!2642 = !DISubroutineType(types: !2643)
!2643 = !{null, !458, !684}
!2644 = !DIDerivedType(tag: DW_TAG_member, name: "copy_file_range", scope: !2442, file: !36, line: 1727, baseType: !2645, size: 32, offset: 864)
!2645 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2646, size: 32)
!2646 = !DISubroutineType(types: !2647)
!2647 = !{!302, !684, !468, !684, !468, !315, !7}
!2648 = !DIDerivedType(tag: DW_TAG_member, name: "clone_file_range", scope: !2442, file: !36, line: 1729, baseType: !2649, size: 32, offset: 896)
!2649 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2650, size: 32)
!2650 = !DISubroutineType(types: !2651)
!2651 = !{!181, !684, !468, !684, !468, !473}
!2652 = !DIDerivedType(tag: DW_TAG_member, name: "dedupe_file_range", scope: !2442, file: !36, line: 1731, baseType: !2653, size: 32, offset: 928)
!2653 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2654, size: 32)
!2654 = !DISubroutineType(types: !2655)
!2655 = !{!302, !684, !473, !473, !684, !473}
!2656 = !DIDerivedType(tag: DW_TAG_member, name: "i_flctx", scope: !572, file: !36, line: 652, baseType: !2657, size: 32, offset: 1728)
!2657 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2658, size: 32)
!2658 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_lock_context", file: !36, line: 1031, size: 224, elements: !2659)
!2659 = !{!2660, !2661, !2662, !2663}
!2660 = !DIDerivedType(tag: DW_TAG_member, name: "flc_lock", scope: !2658, file: !36, line: 1032, baseType: !217, size: 32)
!2661 = !DIDerivedType(tag: DW_TAG_member, name: "flc_flock", scope: !2658, file: !36, line: 1033, baseType: !187, size: 64, offset: 32)
!2662 = !DIDerivedType(tag: DW_TAG_member, name: "flc_posix", scope: !2658, file: !36, line: 1034, baseType: !187, size: 64, offset: 96)
!2663 = !DIDerivedType(tag: DW_TAG_member, name: "flc_lease", scope: !2658, file: !36, line: 1035, baseType: !187, size: 64, offset: 160)
!2664 = !DIDerivedType(tag: DW_TAG_member, name: "i_data", scope: !572, file: !36, line: 653, baseType: !932, size: 768, align: 32, offset: 1760)
!2665 = !DIDerivedType(tag: DW_TAG_member, name: "i_devices", scope: !572, file: !36, line: 654, baseType: !187, size: 64, offset: 2528)
!2666 = !DIDerivedType(tag: DW_TAG_member, scope: !572, file: !36, line: 655, baseType: !2667, size: 32, offset: 2592)
!2667 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !572, file: !36, line: 655, size: 32, elements: !2668)
!2668 = !{!2669, !2670, !2671, !2674, !2675}
!2669 = !DIDerivedType(tag: DW_TAG_member, name: "i_pipe", scope: !2667, file: !36, line: 656, baseType: !1789, size: 32)
!2670 = !DIDerivedType(tag: DW_TAG_member, name: "i_bdev", scope: !2667, file: !36, line: 657, baseType: !2164, size: 32)
!2671 = !DIDerivedType(tag: DW_TAG_member, name: "i_cdev", scope: !2667, file: !36, line: 658, baseType: !2672, size: 32)
!2672 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2673, size: 32)
!2673 = !DICompositeType(tag: DW_TAG_structure_type, name: "cdev", file: !36, line: 658, flags: DIFlagFwdDecl)
!2674 = !DIDerivedType(tag: DW_TAG_member, name: "i_link", scope: !2667, file: !36, line: 659, baseType: !271, size: 32)
!2675 = !DIDerivedType(tag: DW_TAG_member, name: "i_dir_seq", scope: !2667, file: !36, line: 660, baseType: !7, size: 32)
!2676 = !DIDerivedType(tag: DW_TAG_member, name: "i_generation", scope: !572, file: !36, line: 663, baseType: !654, size: 32, offset: 2624)
!2677 = !DIDerivedType(tag: DW_TAG_member, name: "i_fsnotify_mask", scope: !572, file: !36, line: 666, baseType: !654, size: 32, offset: 2656)
!2678 = !DIDerivedType(tag: DW_TAG_member, name: "i_fsnotify_marks", scope: !572, file: !36, line: 667, baseType: !2679, size: 32, offset: 2688)
!2679 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2680, size: 32)
!2680 = !DICompositeType(tag: DW_TAG_structure_type, name: "fsnotify_mark_connector", file: !36, line: 565, flags: DIFlagFwdDecl)
!2681 = !DIDerivedType(tag: DW_TAG_member, name: "i_private", scope: !572, file: !36, line: 674, baseType: !338, size: 32, offset: 2720)
!2682 = !DIDerivedType(tag: DW_TAG_member, name: "d_iname", scope: !537, file: !534, line: 99, baseType: !2683, size: 288, offset: 352)
!2683 = !DICompositeType(tag: DW_TAG_array_type, baseType: !415, size: 288, elements: !2684)
!2684 = !{!2685}
!2685 = !DISubrange(count: 36)
!2686 = !DIDerivedType(tag: DW_TAG_member, name: "d_lockref", scope: !537, file: !534, line: 102, baseType: !2687, size: 64, offset: 640)
!2687 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "lockref", file: !2688, line: 25, size: 64, elements: !2689)
!2688 = !DIFile(filename: "./include/linux/lockref.h", directory: "/home/swb/ldr-linux")
!2689 = !{!2690}
!2690 = !DIDerivedType(tag: DW_TAG_member, scope: !2687, file: !2688, line: 26, baseType: !2691, size: 64)
!2691 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !2687, file: !2688, line: 26, size: 64, elements: !2692)
!2692 = !{!2693, !2694}
!2693 = !DIDerivedType(tag: DW_TAG_member, name: "lock_count", scope: !2691, file: !2688, line: 28, baseType: !733, size: 64, align: 64)
!2694 = !DIDerivedType(tag: DW_TAG_member, scope: !2691, file: !2688, line: 30, baseType: !2695, size: 64)
!2695 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !2691, file: !2688, line: 30, size: 64, elements: !2696)
!2696 = !{!2697, !2698}
!2697 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !2695, file: !2688, line: 31, baseType: !217, size: 32)
!2698 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !2695, file: !2688, line: 32, baseType: !181, size: 32, offset: 32)
!2699 = !DIDerivedType(tag: DW_TAG_member, name: "d_op", scope: !537, file: !534, line: 103, baseType: !2289, size: 32, offset: 704)
!2700 = !DIDerivedType(tag: DW_TAG_member, name: "d_sb", scope: !537, file: !534, line: 104, baseType: !757, size: 32, offset: 736)
!2701 = !DIDerivedType(tag: DW_TAG_member, name: "d_time", scope: !537, file: !534, line: 105, baseType: !377, size: 32, offset: 768)
!2702 = !DIDerivedType(tag: DW_TAG_member, name: "d_fsdata", scope: !537, file: !534, line: 106, baseType: !338, size: 32, offset: 800)
!2703 = !DIDerivedType(tag: DW_TAG_member, scope: !537, file: !534, line: 108, baseType: !2704, size: 64, offset: 832)
!2704 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !537, file: !534, line: 108, size: 64, elements: !2705)
!2705 = !{!2706, !2707}
!2706 = !DIDerivedType(tag: DW_TAG_member, name: "d_lru", scope: !2704, file: !534, line: 109, baseType: !187, size: 64)
!2707 = !DIDerivedType(tag: DW_TAG_member, name: "d_wait", scope: !2704, file: !534, line: 110, baseType: !2708, size: 32)
!2708 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1270, size: 32)
!2709 = !DIDerivedType(tag: DW_TAG_member, name: "d_child", scope: !537, file: !534, line: 112, baseType: !187, size: 64, offset: 896)
!2710 = !DIDerivedType(tag: DW_TAG_member, name: "d_subdirs", scope: !537, file: !534, line: 113, baseType: !187, size: 64, offset: 960)
!2711 = !DIDerivedType(tag: DW_TAG_member, name: "d_u", scope: !537, file: !534, line: 121, baseType: !2712, size: 64, offset: 1024)
!2712 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !537, file: !534, line: 117, size: 64, elements: !2713)
!2713 = !{!2714, !2715, !2716}
!2714 = !DIDerivedType(tag: DW_TAG_member, name: "d_alias", scope: !2712, file: !534, line: 118, baseType: !786, size: 64)
!2715 = !DIDerivedType(tag: DW_TAG_member, name: "d_in_lookup_hash", scope: !2712, file: !534, line: 119, baseType: !547, size: 64)
!2716 = !DIDerivedType(tag: DW_TAG_member, name: "d_rcu", scope: !2712, file: !534, line: 120, baseType: !427, size: 64, align: 32)
!2717 = !DIDerivedType(tag: DW_TAG_member, name: "f_inode", scope: !515, file: !36, line: 860, baseType: !571, size: 32, offset: 128)
!2718 = !DIDerivedType(tag: DW_TAG_member, name: "f_op", scope: !515, file: !36, line: 861, baseType: !2440, size: 32, offset: 160)
!2719 = !DIDerivedType(tag: DW_TAG_member, name: "f_lock", scope: !515, file: !36, line: 867, baseType: !217, size: 32, offset: 192)
!2720 = !DIDerivedType(tag: DW_TAG_member, name: "f_write_hint", scope: !515, file: !36, line: 868, baseType: !35, size: 32, offset: 224)
!2721 = !DIDerivedType(tag: DW_TAG_member, name: "f_count", scope: !515, file: !36, line: 869, baseType: !480, size: 32, offset: 256)
!2722 = !DIDerivedType(tag: DW_TAG_member, name: "f_flags", scope: !515, file: !36, line: 870, baseType: !7, size: 32, offset: 288)
!2723 = !DIDerivedType(tag: DW_TAG_member, name: "f_mode", scope: !515, file: !36, line: 871, baseType: !2284, size: 32, offset: 320)
!2724 = !DIDerivedType(tag: DW_TAG_member, name: "f_pos_lock", scope: !515, file: !36, line: 872, baseType: !476, size: 160, offset: 352)
!2725 = !DIDerivedType(tag: DW_TAG_member, name: "f_pos", scope: !515, file: !36, line: 873, baseType: !468, size: 64, offset: 512)
!2726 = !DIDerivedType(tag: DW_TAG_member, name: "f_owner", scope: !515, file: !36, line: 874, baseType: !2727, size: 192, offset: 576)
!2727 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fown_struct", file: !36, line: 823, size: 192, elements: !2728)
!2728 = !{!2729, !2739, !2740, !2741, !2742, !2743}
!2729 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !2727, file: !36, line: 824, baseType: !2730, size: 32)
!2730 = !DIDerivedType(tag: DW_TAG_typedef, name: "rwlock_t", file: !2731, line: 23, baseType: !2732)
!2731 = !DIFile(filename: "./include/linux/rwlock_types.h", directory: "/home/swb/ldr-linux")
!2732 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !2731, line: 11, size: 32, elements: !2733)
!2733 = !{!2734}
!2734 = !DIDerivedType(tag: DW_TAG_member, name: "raw_lock", scope: !2732, file: !2731, line: 12, baseType: !2735, size: 32)
!2735 = !DIDerivedType(tag: DW_TAG_typedef, name: "arch_rwlock_t", file: !229, line: 30, baseType: !2736)
!2736 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !229, line: 28, size: 32, elements: !2737)
!2737 = !{!2738}
!2738 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !2736, file: !229, line: 29, baseType: !236, size: 32)
!2739 = !DIDerivedType(tag: DW_TAG_member, name: "pid", scope: !2727, file: !36, line: 825, baseType: !1389, size: 32, offset: 32)
!2740 = !DIDerivedType(tag: DW_TAG_member, name: "pid_type", scope: !2727, file: !36, line: 826, baseType: !57, size: 32, offset: 64)
!2741 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !2727, file: !36, line: 827, baseType: !577, size: 32, offset: 96)
!2742 = !DIDerivedType(tag: DW_TAG_member, name: "euid", scope: !2727, file: !36, line: 827, baseType: !577, size: 32, offset: 128)
!2743 = !DIDerivedType(tag: DW_TAG_member, name: "signum", scope: !2727, file: !36, line: 828, baseType: !181, size: 32, offset: 160)
!2744 = !DIDerivedType(tag: DW_TAG_member, name: "f_cred", scope: !515, file: !36, line: 875, baseType: !1436, size: 32, offset: 768)
!2745 = !DIDerivedType(tag: DW_TAG_member, name: "f_ra", scope: !515, file: !36, line: 876, baseType: !2746, size: 256, offset: 832)
!2746 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_ra_state", file: !36, line: 834, size: 256, elements: !2747)
!2747 = !{!2748, !2749, !2750, !2751, !2752, !2753}
!2748 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !2746, file: !36, line: 835, baseType: !377, size: 32)
!2749 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !2746, file: !36, line: 836, baseType: !7, size: 32, offset: 32)
!2750 = !DIDerivedType(tag: DW_TAG_member, name: "async_size", scope: !2746, file: !36, line: 837, baseType: !7, size: 32, offset: 64)
!2751 = !DIDerivedType(tag: DW_TAG_member, name: "ra_pages", scope: !2746, file: !36, line: 840, baseType: !7, size: 32, offset: 96)
!2752 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_miss", scope: !2746, file: !36, line: 841, baseType: !7, size: 32, offset: 128)
!2753 = !DIDerivedType(tag: DW_TAG_member, name: "prev_pos", scope: !2746, file: !36, line: 842, baseType: !468, size: 64, offset: 192)
!2754 = !DIDerivedType(tag: DW_TAG_member, name: "f_version", scope: !515, file: !36, line: 878, baseType: !473, size: 64, offset: 1088)
!2755 = !DIDerivedType(tag: DW_TAG_member, name: "private_data", scope: !515, file: !36, line: 883, baseType: !338, size: 32, offset: 1152)
!2756 = !DIDerivedType(tag: DW_TAG_member, name: "f_ep_links", scope: !515, file: !36, line: 887, baseType: !187, size: 64, offset: 1184)
!2757 = !DIDerivedType(tag: DW_TAG_member, name: "f_tfile_llink", scope: !515, file: !36, line: 888, baseType: !187, size: 64, offset: 1248)
!2758 = !DIDerivedType(tag: DW_TAG_member, name: "f_mapping", scope: !515, file: !36, line: 890, baseType: !931, size: 32, offset: 1312)
!2759 = !DIDerivedType(tag: DW_TAG_member, name: "f_wb_err", scope: !515, file: !36, line: 891, baseType: !1942, size: 32, offset: 1344)
!2760 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !459, file: !460, line: 29, baseType: !338, size: 32, offset: 640)
!2761 = !DIDerivedType(tag: DW_TAG_member, name: "mkdir", scope: !447, file: !362, line: 172, baseType: !2762, size: 32, offset: 64)
!2762 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2763, size: 32)
!2763 = !DISubroutineType(types: !2764)
!2764 = !{!181, !360, !206, !310}
!2765 = !DIDerivedType(tag: DW_TAG_member, name: "rmdir", scope: !447, file: !362, line: 174, baseType: !2766, size: 32, offset: 96)
!2766 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2767, size: 32)
!2767 = !DISubroutineType(types: !2768)
!2768 = !{!181, !360}
!2769 = !DIDerivedType(tag: DW_TAG_member, name: "rename", scope: !447, file: !362, line: 175, baseType: !2770, size: 32, offset: 128)
!2770 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2771, size: 32)
!2771 = !DISubroutineType(types: !2772)
!2772 = !{!181, !360, !360, !206}
!2773 = !DIDerivedType(tag: DW_TAG_member, name: "show_path", scope: !447, file: !362, line: 177, baseType: !2774, size: 32, offset: 160)
!2774 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2775, size: 32)
!2775 = !DISubroutineType(types: !2776)
!2776 = !{!181, !458, !360, !395}
!2777 = !DIDerivedType(tag: DW_TAG_member, name: "supers", scope: !396, file: !362, line: 192, baseType: !187, size: 64, offset: 224)
!2778 = !DIDerivedType(tag: DW_TAG_member, name: "deactivate_waitq", scope: !396, file: !362, line: 194, baseType: !1270, size: 96, offset: 288)
!2779 = !DIDerivedType(tag: DW_TAG_member, name: "symlink", scope: !384, file: !362, line: 149, baseType: !2780, size: 32)
!2780 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_symlink", file: !362, line: 93, size: 32, elements: !2781)
!2781 = !{!2782}
!2782 = !DIDerivedType(tag: DW_TAG_member, name: "target_kn", scope: !2780, file: !362, line: 94, baseType: !360, size: 32)
!2783 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !384, file: !362, line: 150, baseType: !2784, size: 192)
!2784 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_attr", file: !362, line: 97, size: 192, elements: !2785)
!2785 = !{!2786, !2830, !2833, !2834}
!2786 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !2784, file: !362, line: 98, baseType: !2787, size: 32)
!2787 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2788, size: 32)
!2788 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2789)
!2789 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_ops", file: !362, line: 217, size: 352, elements: !2790)
!2790 = !{!2791, !2811, !2815, !2816, !2817, !2818, !2819, !2823, !2824, !2825, !2826}
!2791 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !2789, file: !362, line: 222, baseType: !2792, size: 32)
!2792 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2793, size: 32)
!2793 = !DISubroutineType(types: !2794)
!2794 = !{!181, !2795}
!2795 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2796, size: 32)
!2796 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_open_file", file: !362, line: 197, size: 672, elements: !2797)
!2797 = !{!2798, !2799, !2800, !2801, !2802, !2803, !2804, !2805, !2806, !2807, !2808, !2809, !2810}
!2798 = !DIDerivedType(tag: DW_TAG_member, name: "kn", scope: !2796, file: !362, line: 199, baseType: !360, size: 32)
!2799 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !2796, file: !362, line: 200, baseType: !684, size: 32, offset: 32)
!2800 = !DIDerivedType(tag: DW_TAG_member, name: "seq_file", scope: !2796, file: !362, line: 201, baseType: !458, size: 32, offset: 64)
!2801 = !DIDerivedType(tag: DW_TAG_member, name: "priv", scope: !2796, file: !362, line: 202, baseType: !338, size: 32, offset: 96)
!2802 = !DIDerivedType(tag: DW_TAG_member, name: "mutex", scope: !2796, file: !362, line: 205, baseType: !476, size: 160, offset: 128)
!2803 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc_mutex", scope: !2796, file: !362, line: 206, baseType: !476, size: 160, offset: 288)
!2804 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !2796, file: !362, line: 207, baseType: !181, size: 32, offset: 448)
!2805 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2796, file: !362, line: 208, baseType: !187, size: 64, offset: 480)
!2806 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc_buf", scope: !2796, file: !362, line: 209, baseType: !271, size: 32, offset: 544)
!2807 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_write_len", scope: !2796, file: !362, line: 211, baseType: !315, size: 32, offset: 576)
!2808 = !DIDerivedType(tag: DW_TAG_member, name: "mmapped", scope: !2796, file: !362, line: 212, baseType: !332, size: 1, offset: 608, flags: DIFlagBitField, extraData: i64 608)
!2809 = !DIDerivedType(tag: DW_TAG_member, name: "released", scope: !2796, file: !362, line: 213, baseType: !332, size: 1, offset: 609, flags: DIFlagBitField, extraData: i64 608)
!2810 = !DIDerivedType(tag: DW_TAG_member, name: "vm_ops", scope: !2796, file: !362, line: 214, baseType: !1171, size: 32, offset: 640)
!2811 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !2789, file: !362, line: 223, baseType: !2812, size: 32, offset: 32)
!2812 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2813, size: 32)
!2813 = !DISubroutineType(types: !2814)
!2814 = !{null, !2795}
!2815 = !DIDerivedType(tag: DW_TAG_member, name: "seq_show", scope: !2789, file: !362, line: 236, baseType: !508, size: 32, offset: 64)
!2816 = !DIDerivedType(tag: DW_TAG_member, name: "seq_start", scope: !2789, file: !362, line: 238, baseType: !495, size: 32, offset: 96)
!2817 = !DIDerivedType(tag: DW_TAG_member, name: "seq_next", scope: !2789, file: !362, line: 239, baseType: !504, size: 32, offset: 128)
!2818 = !DIDerivedType(tag: DW_TAG_member, name: "seq_stop", scope: !2789, file: !362, line: 240, baseType: !500, size: 32, offset: 160)
!2819 = !DIDerivedType(tag: DW_TAG_member, name: "read", scope: !2789, file: !362, line: 242, baseType: !2820, size: 32, offset: 192)
!2820 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2821, size: 32)
!2821 = !DISubroutineType(types: !2822)
!2822 = !{!302, !2795, !271, !315, !468}
!2823 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_write_len", scope: !2789, file: !362, line: 252, baseType: !315, size: 32, offset: 224)
!2824 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc", scope: !2789, file: !362, line: 259, baseType: !332, size: 8, offset: 256)
!2825 = !DIDerivedType(tag: DW_TAG_member, name: "write", scope: !2789, file: !362, line: 260, baseType: !2820, size: 32, offset: 288)
!2826 = !DIDerivedType(tag: DW_TAG_member, name: "mmap", scope: !2789, file: !362, line: 263, baseType: !2827, size: 32, offset: 320)
!2827 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2828, size: 32)
!2828 = !DISubroutineType(types: !2829)
!2829 = !{!181, !2795, !1146}
!2830 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !2784, file: !362, line: 99, baseType: !2831, size: 32, offset: 32)
!2831 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2832, size: 32)
!2832 = !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_open_node", file: !362, line: 28, flags: DIFlagFwdDecl)
!2833 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !2784, file: !362, line: 100, baseType: !468, size: 64, offset: 64)
!2834 = !DIDerivedType(tag: DW_TAG_member, name: "notify_next", scope: !2784, file: !362, line: 101, baseType: !360, size: 32, offset: 128)
!2835 = !DIDerivedType(tag: DW_TAG_member, name: "priv", scope: !361, file: !362, line: 153, baseType: !338, size: 32, offset: 512)
!2836 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !361, file: !362, line: 155, baseType: !2837, size: 64, offset: 576)
!2837 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "kernfs_node_id", file: !362, line: 105, size: 64, elements: !2838)
!2838 = !{!2839, !2844}
!2839 = !DIDerivedType(tag: DW_TAG_member, scope: !2837, file: !362, line: 106, baseType: !2840, size: 64)
!2840 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !2837, file: !362, line: 106, size: 64, elements: !2841)
!2841 = !{!2842, !2843}
!2842 = !DIDerivedType(tag: DW_TAG_member, name: "ino", scope: !2840, file: !362, line: 113, baseType: !236, size: 32)
!2843 = !DIDerivedType(tag: DW_TAG_member, name: "generation", scope: !2840, file: !362, line: 114, baseType: !236, size: 32, offset: 32)
!2844 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !2837, file: !362, line: 116, baseType: !473, size: 64)
!2845 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !361, file: !362, line: 156, baseType: !243, size: 16, offset: 640)
!2846 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !361, file: !362, line: 157, baseType: !310, size: 16, offset: 656)
!2847 = !DIDerivedType(tag: DW_TAG_member, name: "iattr", scope: !361, file: !362, line: 158, baseType: !2848, size: 32, offset: 672)
!2848 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2849, size: 32)
!2849 = !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_iattrs", file: !362, line: 29, flags: DIFlagFwdDecl)
!2850 = !DIDerivedType(tag: DW_TAG_member, name: "kref", scope: !202, file: !203, line: 72, baseType: !2851, size: 32, offset: 224)
!2851 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kref", file: !2852, line: 21, size: 32, elements: !2853)
!2852 = !DIFile(filename: "./include/linux/kref.h", directory: "/home/swb/ldr-linux")
!2853 = !{!2854}
!2854 = !DIDerivedType(tag: DW_TAG_member, name: "refcount", scope: !2851, file: !2852, line: 22, baseType: !1469, size: 32)
!2855 = !DIDerivedType(tag: DW_TAG_member, name: "state_initialized", scope: !202, file: !203, line: 76, baseType: !7, size: 1, offset: 256, flags: DIFlagBitField, extraData: i64 256)
!2856 = !DIDerivedType(tag: DW_TAG_member, name: "state_in_sysfs", scope: !202, file: !203, line: 77, baseType: !7, size: 1, offset: 257, flags: DIFlagBitField, extraData: i64 256)
!2857 = !DIDerivedType(tag: DW_TAG_member, name: "state_add_uevent_sent", scope: !202, file: !203, line: 78, baseType: !7, size: 1, offset: 258, flags: DIFlagBitField, extraData: i64 256)
!2858 = !DIDerivedType(tag: DW_TAG_member, name: "state_remove_uevent_sent", scope: !202, file: !203, line: 79, baseType: !7, size: 1, offset: 259, flags: DIFlagBitField, extraData: i64 256)
!2859 = !DIDerivedType(tag: DW_TAG_member, name: "uevent_suppress", scope: !202, file: !203, line: 80, baseType: !7, size: 1, offset: 260, flags: DIFlagBitField, extraData: i64 256)
!2860 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !199, file: !6, line: 44, baseType: !182, size: 32, offset: 288)
!2861 = !DIDerivedType(tag: DW_TAG_member, name: "drivers_dir", scope: !199, file: !6, line: 45, baseType: !210, size: 32, offset: 320)
!2862 = !DIDerivedType(tag: DW_TAG_member, name: "mp", scope: !199, file: !6, line: 46, baseType: !2863, size: 32, offset: 352)
!2863 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2864, size: 32)
!2864 = !DICompositeType(tag: DW_TAG_structure_type, name: "module_param_attrs", file: !6, line: 46, flags: DIFlagFwdDecl)
!2865 = !DIDerivedType(tag: DW_TAG_member, name: "kobj_completion", scope: !199, file: !6, line: 47, baseType: !1409, size: 32, offset: 384)
!2866 = !DIDerivedType(tag: DW_TAG_member, name: "modinfo_attrs", scope: !183, file: !6, line: 339, baseType: !2867, size: 32, offset: 992)
!2867 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2868, size: 32)
!2868 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_attribute", file: !6, line: 50, size: 224, elements: !2869)
!2869 = !{!2870, !2871, !2876, !2880, !2884, !2888}
!2870 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !2868, file: !6, line: 51, baseType: !306, size: 64)
!2871 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !2868, file: !6, line: 52, baseType: !2872, size: 32, offset: 64)
!2872 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2873, size: 32)
!2873 = !DISubroutineType(types: !2874)
!2874 = !{!302, !2867, !2875, !271}
!2875 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !199, size: 32)
!2876 = !DIDerivedType(tag: DW_TAG_member, name: "store", scope: !2868, file: !6, line: 54, baseType: !2877, size: 32, offset: 96)
!2877 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2878, size: 32)
!2878 = !DISubroutineType(types: !2879)
!2879 = !{!302, !2867, !2875, !206, !315}
!2880 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !2868, file: !6, line: 56, baseType: !2881, size: 32, offset: 128)
!2881 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2882, size: 32)
!2882 = !DISubroutineType(types: !2883)
!2883 = !{null, !182, !206}
!2884 = !DIDerivedType(tag: DW_TAG_member, name: "test", scope: !2868, file: !6, line: 57, baseType: !2885, size: 32, offset: 160)
!2885 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2886, size: 32)
!2886 = !DISubroutineType(types: !2887)
!2887 = !{!181, !182}
!2888 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !2868, file: !6, line: 58, baseType: !2889, size: 32, offset: 192)
!2889 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2890, size: 32)
!2890 = !DISubroutineType(types: !2891)
!2891 = !{null, !182}
!2892 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !183, file: !6, line: 340, baseType: !206, size: 32, offset: 1024)
!2893 = !DIDerivedType(tag: DW_TAG_member, name: "srcversion", scope: !183, file: !6, line: 341, baseType: !206, size: 32, offset: 1056)
!2894 = !DIDerivedType(tag: DW_TAG_member, name: "holders_dir", scope: !183, file: !6, line: 342, baseType: !210, size: 32, offset: 1088)
!2895 = !DIDerivedType(tag: DW_TAG_member, name: "syms", scope: !183, file: !6, line: 345, baseType: !2896, size: 32, offset: 1120)
!2896 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2897, size: 32)
!2897 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2898)
!2898 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_symbol", file: !2899, line: 27, size: 64, elements: !2900)
!2899 = !DIFile(filename: "./include/linux/export.h", directory: "/home/swb/ldr-linux")
!2900 = !{!2901, !2902}
!2901 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !2898, file: !2899, line: 29, baseType: !377, size: 32)
!2902 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !2898, file: !2899, line: 30, baseType: !206, size: 32, offset: 32)
!2903 = !DIDerivedType(tag: DW_TAG_member, name: "crcs", scope: !183, file: !6, line: 346, baseType: !2904, size: 32, offset: 1152)
!2904 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2905, size: 32)
!2905 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2906)
!2906 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !237, line: 22, baseType: !181)
!2907 = !DIDerivedType(tag: DW_TAG_member, name: "num_syms", scope: !183, file: !6, line: 347, baseType: !7, size: 32, offset: 1184)
!2908 = !DIDerivedType(tag: DW_TAG_member, name: "param_lock", scope: !183, file: !6, line: 351, baseType: !476, size: 160, offset: 1216)
!2909 = !DIDerivedType(tag: DW_TAG_member, name: "kp", scope: !183, file: !6, line: 353, baseType: !2910, size: 32, offset: 1376)
!2910 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2911, size: 32)
!2911 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_param", file: !2912, line: 71, size: 160, elements: !2913)
!2912 = !DIFile(filename: "./include/linux/moduleparam.h", directory: "/home/swb/ldr-linux")
!2913 = !{!2914, !2915, !2916, !2933, !2935, !2938, !2939}
!2914 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !2911, file: !2912, line: 72, baseType: !206, size: 32)
!2915 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !2911, file: !2912, line: 73, baseType: !182, size: 32, offset: 32)
!2916 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !2911, file: !2912, line: 74, baseType: !2917, size: 32, offset: 64)
!2917 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2918, size: 32)
!2918 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2919)
!2919 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_param_ops", file: !2912, line: 49, size: 128, elements: !2920)
!2920 = !{!2921, !2922, !2928, !2932}
!2921 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2919, file: !2912, line: 51, baseType: !7, size: 32)
!2922 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !2919, file: !2912, line: 53, baseType: !2923, size: 32, offset: 32)
!2923 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2924, size: 32)
!2924 = !DISubroutineType(types: !2925)
!2925 = !{!181, !206, !2926}
!2926 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2927, size: 32)
!2927 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2911)
!2928 = !DIDerivedType(tag: DW_TAG_member, name: "get", scope: !2919, file: !2912, line: 55, baseType: !2929, size: 32, offset: 64)
!2929 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2930, size: 32)
!2930 = !DISubroutineType(types: !2931)
!2931 = !{!181, !271, !2926}
!2932 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !2919, file: !2912, line: 57, baseType: !352, size: 32, offset: 96)
!2933 = !DIDerivedType(tag: DW_TAG_member, name: "perm", scope: !2911, file: !2912, line: 75, baseType: !2934, size: 16, offset: 96)
!2934 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !242)
!2935 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !2911, file: !2912, line: 76, baseType: !2936, size: 8, offset: 112)
!2936 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !237, line: 16, baseType: !2937)
!2937 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!2938 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2911, file: !2912, line: 77, baseType: !1095, size: 8, offset: 120)
!2939 = !DIDerivedType(tag: DW_TAG_member, scope: !2911, file: !2912, line: 78, baseType: !2940, size: 32, offset: 128)
!2940 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !2911, file: !2912, line: 78, size: 32, elements: !2941)
!2941 = !{!2942, !2943, !2950}
!2942 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !2940, file: !2912, line: 79, baseType: !338, size: 32)
!2943 = !DIDerivedType(tag: DW_TAG_member, name: "str", scope: !2940, file: !2912, line: 80, baseType: !2944, size: 32)
!2944 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2945, size: 32)
!2945 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2946)
!2946 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kparam_string", file: !2912, line: 88, size: 64, elements: !2947)
!2947 = !{!2948, !2949}
!2948 = !DIDerivedType(tag: DW_TAG_member, name: "maxlen", scope: !2946, file: !2912, line: 89, baseType: !7, size: 32)
!2949 = !DIDerivedType(tag: DW_TAG_member, name: "string", scope: !2946, file: !2912, line: 90, baseType: !271, size: 32, offset: 32)
!2950 = !DIDerivedType(tag: DW_TAG_member, name: "arr", scope: !2940, file: !2912, line: 81, baseType: !2951, size: 32)
!2951 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2952, size: 32)
!2952 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2953)
!2953 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kparam_array", file: !2912, line: 94, size: 160, elements: !2954)
!2954 = !{!2955, !2956, !2957, !2958, !2959}
!2955 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !2953, file: !2912, line: 96, baseType: !7, size: 32)
!2956 = !DIDerivedType(tag: DW_TAG_member, name: "elemsize", scope: !2953, file: !2912, line: 97, baseType: !7, size: 32, offset: 32)
!2957 = !DIDerivedType(tag: DW_TAG_member, name: "num", scope: !2953, file: !2912, line: 98, baseType: !2263, size: 32, offset: 64)
!2958 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !2953, file: !2912, line: 99, baseType: !2917, size: 32, offset: 96)
!2959 = !DIDerivedType(tag: DW_TAG_member, name: "elem", scope: !2953, file: !2912, line: 100, baseType: !338, size: 32, offset: 128)
!2960 = !DIDerivedType(tag: DW_TAG_member, name: "num_kp", scope: !183, file: !6, line: 354, baseType: !7, size: 32, offset: 1408)
!2961 = !DIDerivedType(tag: DW_TAG_member, name: "num_gpl_syms", scope: !183, file: !6, line: 357, baseType: !7, size: 32, offset: 1440)
!2962 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_syms", scope: !183, file: !6, line: 358, baseType: !2896, size: 32, offset: 1472)
!2963 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_crcs", scope: !183, file: !6, line: 359, baseType: !2904, size: 32, offset: 1504)
!2964 = !DIDerivedType(tag: DW_TAG_member, name: "async_probe_requested", scope: !183, file: !6, line: 378, baseType: !332, size: 8, offset: 1536)
!2965 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_future_syms", scope: !183, file: !6, line: 381, baseType: !2896, size: 32, offset: 1568)
!2966 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_future_crcs", scope: !183, file: !6, line: 382, baseType: !2904, size: 32, offset: 1600)
!2967 = !DIDerivedType(tag: DW_TAG_member, name: "num_gpl_future_syms", scope: !183, file: !6, line: 383, baseType: !7, size: 32, offset: 1632)
!2968 = !DIDerivedType(tag: DW_TAG_member, name: "num_exentries", scope: !183, file: !6, line: 386, baseType: !7, size: 32, offset: 1664)
!2969 = !DIDerivedType(tag: DW_TAG_member, name: "extable", scope: !183, file: !6, line: 387, baseType: !2970, size: 32, offset: 1696)
!2970 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2971, size: 32)
!2971 = !DICompositeType(tag: DW_TAG_structure_type, name: "exception_table_entry", file: !6, line: 40, flags: DIFlagFwdDecl)
!2972 = !DIDerivedType(tag: DW_TAG_member, name: "init", scope: !183, file: !6, line: 390, baseType: !2973, size: 32, offset: 1728)
!2973 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2974, size: 32)
!2974 = !DISubroutineType(types: !2975)
!2975 = !{!181}
!2976 = !DIDerivedType(tag: DW_TAG_member, name: "core_layout", scope: !183, file: !6, line: 393, baseType: !2977, size: 384, align: 512, offset: 2048)
!2977 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_layout", file: !6, line: 289, size: 384, elements: !2978)
!2978 = !{!2979, !2980, !2981, !2982, !2983, !2984}
!2979 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !2977, file: !6, line: 291, baseType: !338, size: 32)
!2980 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !2977, file: !6, line: 293, baseType: !7, size: 32, offset: 32)
!2981 = !DIDerivedType(tag: DW_TAG_member, name: "text_size", scope: !2977, file: !6, line: 295, baseType: !7, size: 32, offset: 64)
!2982 = !DIDerivedType(tag: DW_TAG_member, name: "ro_size", scope: !2977, file: !6, line: 297, baseType: !7, size: 32, offset: 96)
!2983 = !DIDerivedType(tag: DW_TAG_member, name: "ro_after_init_size", scope: !2977, file: !6, line: 299, baseType: !7, size: 32, offset: 128)
!2984 = !DIDerivedType(tag: DW_TAG_member, name: "mtn", scope: !2977, file: !6, line: 302, baseType: !2985, size: 224, offset: 160)
!2985 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_tree_node", file: !6, line: 284, size: 224, elements: !2986)
!2986 = !{!2987, !2988}
!2987 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !2985, file: !6, line: 285, baseType: !182, size: 32)
!2988 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !2985, file: !6, line: 286, baseType: !2989, size: 192, offset: 32)
!2989 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "latch_tree_node", file: !2990, line: 39, size: 192, elements: !2991)
!2990 = !DIFile(filename: "./include/linux/rbtree_latch.h", directory: "/home/swb/ldr-linux")
!2991 = !{!2992}
!2992 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !2989, file: !2990, line: 40, baseType: !2993, size: 192)
!2993 = !DICompositeType(tag: DW_TAG_array_type, baseType: !373, size: 192, elements: !738)
!2994 = !DIDerivedType(tag: DW_TAG_member, name: "init_layout", scope: !183, file: !6, line: 394, baseType: !2977, size: 384, offset: 2432)
!2995 = !DIDerivedType(tag: DW_TAG_member, name: "arch", scope: !183, file: !6, line: 397, baseType: !2996, size: 224, offset: 2816)
!2996 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_arch_specific", file: !2997, line: 27, size: 224, elements: !2998)
!2997 = !DIFile(filename: "./arch/arm/include/asm/module.h", directory: "/home/swb/ldr-linux")
!2998 = !{!2999}
!2999 = !DIDerivedType(tag: DW_TAG_member, name: "unwind", scope: !2996, file: !2997, line: 29, baseType: !3000, size: 224)
!3000 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3001, size: 224, elements: !3003)
!3001 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3002, size: 32)
!3002 = !DICompositeType(tag: DW_TAG_structure_type, name: "unwind_table", file: !2997, line: 7, flags: DIFlagFwdDecl)
!3003 = !{!3004}
!3004 = !DISubrange(count: 7)
!3005 = !DIDerivedType(tag: DW_TAG_member, name: "taints", scope: !183, file: !6, line: 399, baseType: !377, size: 32, offset: 3040)
!3006 = !DIDerivedType(tag: DW_TAG_member, name: "num_bugs", scope: !183, file: !6, line: 403, baseType: !7, size: 32, offset: 3072)
!3007 = !DIDerivedType(tag: DW_TAG_member, name: "bug_list", scope: !183, file: !6, line: 404, baseType: !187, size: 64, offset: 3104)
!3008 = !DIDerivedType(tag: DW_TAG_member, name: "bug_table", scope: !183, file: !6, line: 405, baseType: !3009, size: 32, offset: 3168)
!3009 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3010, size: 32)
!3010 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bug_entry", file: !3011, line: 21, size: 64, elements: !3012)
!3011 = !DIFile(filename: "./include/asm-generic/bug.h", directory: "/home/swb/ldr-linux")
!3012 = !{!3013, !3014}
!3013 = !DIDerivedType(tag: DW_TAG_member, name: "bug_addr", scope: !3010, file: !3011, line: 23, baseType: !377, size: 32)
!3014 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3010, file: !3011, line: 35, baseType: !243, size: 16, offset: 32)
!3015 = !DIDerivedType(tag: DW_TAG_member, name: "kallsyms", scope: !183, file: !6, line: 410, baseType: !3016, size: 32, offset: 3200)
!3016 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3017, size: 32)
!3017 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_kallsyms", file: !6, line: 313, size: 96, elements: !3018)
!3018 = !{!3019, !3034, !3035}
!3019 = !DIDerivedType(tag: DW_TAG_member, name: "symtab", scope: !3017, file: !6, line: 314, baseType: !3020, size: 32)
!3020 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3021, size: 32)
!3021 = !DIDerivedType(tag: DW_TAG_typedef, name: "Elf32_Sym", file: !3022, line: 190, baseType: !3023)
!3022 = !DIFile(filename: "./include/uapi/linux/elf.h", directory: "/home/swb/ldr-linux")
!3023 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "elf32_sym", file: !3022, line: 183, size: 128, elements: !3024)
!3024 = !{!3025, !3027, !3029, !3030, !3031, !3032}
!3025 = !DIDerivedType(tag: DW_TAG_member, name: "st_name", scope: !3023, file: !3022, line: 184, baseType: !3026, size: 32)
!3026 = !DIDerivedType(tag: DW_TAG_typedef, name: "Elf32_Word", file: !3022, line: 13, baseType: !654)
!3027 = !DIDerivedType(tag: DW_TAG_member, name: "st_value", scope: !3023, file: !3022, line: 185, baseType: !3028, size: 32, offset: 32)
!3028 = !DIDerivedType(tag: DW_TAG_typedef, name: "Elf32_Addr", file: !3022, line: 9, baseType: !654)
!3029 = !DIDerivedType(tag: DW_TAG_member, name: "st_size", scope: !3023, file: !3022, line: 186, baseType: !3026, size: 32, offset: 64)
!3030 = !DIDerivedType(tag: DW_TAG_member, name: "st_info", scope: !3023, file: !3022, line: 187, baseType: !415, size: 8, offset: 96)
!3031 = !DIDerivedType(tag: DW_TAG_member, name: "st_other", scope: !3023, file: !3022, line: 188, baseType: !415, size: 8, offset: 104)
!3032 = !DIDerivedType(tag: DW_TAG_member, name: "st_shndx", scope: !3023, file: !3022, line: 189, baseType: !3033, size: 16, offset: 112)
!3033 = !DIDerivedType(tag: DW_TAG_typedef, name: "Elf32_Half", file: !3022, line: 10, baseType: !1796)
!3034 = !DIDerivedType(tag: DW_TAG_member, name: "num_symtab", scope: !3017, file: !6, line: 315, baseType: !7, size: 32, offset: 32)
!3035 = !DIDerivedType(tag: DW_TAG_member, name: "strtab", scope: !3017, file: !6, line: 316, baseType: !271, size: 32, offset: 64)
!3036 = !DIDerivedType(tag: DW_TAG_member, name: "core_kallsyms", scope: !183, file: !6, line: 411, baseType: !3017, size: 96, offset: 3232)
!3037 = !DIDerivedType(tag: DW_TAG_member, name: "sect_attrs", scope: !183, file: !6, line: 414, baseType: !3038, size: 32, offset: 3328)
!3038 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3039, size: 32)
!3039 = !DICompositeType(tag: DW_TAG_structure_type, name: "module_sect_attrs", file: !6, line: 414, flags: DIFlagFwdDecl)
!3040 = !DIDerivedType(tag: DW_TAG_member, name: "notes_attrs", scope: !183, file: !6, line: 417, baseType: !3041, size: 32, offset: 3360)
!3041 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3042, size: 32)
!3042 = !DICompositeType(tag: DW_TAG_structure_type, name: "module_notes_attrs", file: !6, line: 417, flags: DIFlagFwdDecl)
!3043 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !183, file: !6, line: 422, baseType: !271, size: 32, offset: 3392)
!3044 = !DIDerivedType(tag: DW_TAG_member, name: "percpu", scope: !183, file: !6, line: 426, baseType: !338, size: 32, offset: 3424)
!3045 = !DIDerivedType(tag: DW_TAG_member, name: "percpu_size", scope: !183, file: !6, line: 427, baseType: !7, size: 32, offset: 3456)
!3046 = !DIDerivedType(tag: DW_TAG_member, name: "source_list", scope: !183, file: !6, line: 463, baseType: !187, size: 64, offset: 3488)
!3047 = !DIDerivedType(tag: DW_TAG_member, name: "target_list", scope: !183, file: !6, line: 465, baseType: !187, size: 64, offset: 3552)
!3048 = !DIDerivedType(tag: DW_TAG_member, name: "exit", scope: !183, file: !6, line: 468, baseType: !3049, size: 32, offset: 3616)
!3049 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3050, size: 32)
!3050 = !DISubroutineType(types: !3051)
!3051 = !{null}
!3052 = !DIDerivedType(tag: DW_TAG_member, name: "refcnt", scope: !183, file: !6, line: 470, baseType: !365, size: 32, offset: 3648)
!3053 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3054, size: 32)
!3054 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_driver", file: !123, line: 175, size: 960, elements: !3055)
!3055 = !{!3056, !3057, !3976, !3999, !4003, !4004, !4008, !4012, !4016, !4017, !4018, !4090, !4093, !4094}
!3056 = !DIDerivedType(tag: DW_TAG_member, name: "class", scope: !3054, file: !123, line: 176, baseType: !7, size: 32)
!3057 = !DIDerivedType(tag: DW_TAG_member, name: "attach_adapter", scope: !3054, file: !123, line: 181, baseType: !3058, size: 32, offset: 32)
!3058 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3059, size: 32)
!3059 = !DISubroutineType(types: !3060)
!3060 = !{!181, !3061}
!3061 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3062, size: 32)
!3062 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_adapter", file: !123, line: 570, size: 4544, elements: !3063)
!3063 = !{!3064, !3065, !3066, !3101, !3102, !3116, !3123, !3124, !3125, !3126, !3624, !3625, !3629, !3630, !3631, !3632, !3650, !3661}
!3064 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3062, file: !123, line: 571, baseType: !182, size: 32)
!3065 = !DIDerivedType(tag: DW_TAG_member, name: "class", scope: !3062, file: !123, line: 572, baseType: !7, size: 32, offset: 32)
!3066 = !DIDerivedType(tag: DW_TAG_member, name: "algo", scope: !3062, file: !123, line: 573, baseType: !3067, size: 32, offset: 64)
!3067 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3068, size: 32)
!3068 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3069)
!3069 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_algorithm", file: !123, line: 431, size: 96, elements: !3070)
!3070 = !{!3071, !3084, !3097}
!3071 = !DIDerivedType(tag: DW_TAG_member, name: "master_xfer", scope: !3069, file: !123, line: 438, baseType: !3072, size: 32)
!3072 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3073, size: 32)
!3073 = !DISubroutineType(types: !3074)
!3074 = !{!181, !3061, !3075, !181}
!3075 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3076, size: 32)
!3076 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_msg", file: !3077, line: 69, size: 96, elements: !3078)
!3077 = !DIFile(filename: "./include/uapi/linux/i2c.h", directory: "/home/swb/ldr-linux")
!3078 = !{!3079, !3080, !3081, !3082}
!3079 = !DIDerivedType(tag: DW_TAG_member, name: "addr", scope: !3076, file: !3077, line: 70, baseType: !1796, size: 16)
!3080 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3076, file: !3077, line: 71, baseType: !1796, size: 16, offset: 16)
!3081 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !3076, file: !3077, line: 81, baseType: !1796, size: 16, offset: 32)
!3082 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !3076, file: !3077, line: 82, baseType: !3083, size: 32, offset: 64)
!3083 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2280, size: 32)
!3084 = !DIDerivedType(tag: DW_TAG_member, name: "smbus_xfer", scope: !3069, file: !123, line: 440, baseType: !3085, size: 32, offset: 32)
!3085 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3086, size: 32)
!3086 = !DISubroutineType(types: !3087)
!3087 = !{!181, !3061, !242, !243, !195, !1095, !181, !3088}
!3088 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3089, size: 32)
!3089 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "i2c_smbus_data", file: !3077, line: 132, size: 272, elements: !3090)
!3090 = !{!3091, !3092, !3093}
!3091 = !DIDerivedType(tag: DW_TAG_member, name: "byte", scope: !3089, file: !3077, line: 133, baseType: !2280, size: 8)
!3092 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !3089, file: !3077, line: 134, baseType: !1796, size: 16)
!3093 = !DIDerivedType(tag: DW_TAG_member, name: "block", scope: !3089, file: !3077, line: 135, baseType: !3094, size: 272)
!3094 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2280, size: 272, elements: !3095)
!3095 = !{!3096}
!3096 = !DISubrange(count: 34)
!3097 = !DIDerivedType(tag: DW_TAG_member, name: "functionality", scope: !3069, file: !123, line: 445, baseType: !3098, size: 32, offset: 64)
!3098 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3099, size: 32)
!3099 = !DISubroutineType(types: !3100)
!3100 = !{!236, !3061}
!3101 = !DIDerivedType(tag: DW_TAG_member, name: "algo_data", scope: !3062, file: !123, line: 574, baseType: !338, size: 32, offset: 96)
!3102 = !DIDerivedType(tag: DW_TAG_member, name: "lock_ops", scope: !3062, file: !123, line: 577, baseType: !3103, size: 32, offset: 128)
!3103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3104, size: 32)
!3104 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3105)
!3105 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_lock_operations", file: !123, line: 461, size: 96, elements: !3106)
!3106 = !{!3107, !3111, !3115}
!3107 = !DIDerivedType(tag: DW_TAG_member, name: "lock_bus", scope: !3105, file: !123, line: 462, baseType: !3108, size: 32)
!3108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3109, size: 32)
!3109 = !DISubroutineType(types: !3110)
!3110 = !{null, !3061, !7}
!3111 = !DIDerivedType(tag: DW_TAG_member, name: "trylock_bus", scope: !3105, file: !123, line: 463, baseType: !3112, size: 32, offset: 32)
!3112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3113, size: 32)
!3113 = !DISubroutineType(types: !3114)
!3114 = !{!181, !3061, !7}
!3115 = !DIDerivedType(tag: DW_TAG_member, name: "unlock_bus", scope: !3105, file: !123, line: 464, baseType: !3108, size: 32, offset: 64)
!3116 = !DIDerivedType(tag: DW_TAG_member, name: "bus_lock", scope: !3062, file: !123, line: 578, baseType: !3117, size: 128, offset: 160)
!3117 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rt_mutex", file: !3118, line: 30, size: 128, elements: !3119)
!3118 = !DIFile(filename: "./include/linux/rtmutex.h", directory: "/home/swb/ldr-linux")
!3119 = !{!3120, !3121, !3122}
!3120 = !DIDerivedType(tag: DW_TAG_member, name: "wait_lock", scope: !3117, file: !3118, line: 31, baseType: !950, size: 32)
!3121 = !DIDerivedType(tag: DW_TAG_member, name: "waiters", scope: !3117, file: !3118, line: 32, baseType: !939, size: 64, offset: 32)
!3122 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3117, file: !3118, line: 33, baseType: !953, size: 32, offset: 96)
!3123 = !DIDerivedType(tag: DW_TAG_member, name: "mux_lock", scope: !3062, file: !123, line: 579, baseType: !3117, size: 128, offset: 288)
!3124 = !DIDerivedType(tag: DW_TAG_member, name: "timeout", scope: !3062, file: !123, line: 581, baseType: !181, size: 32, offset: 416)
!3125 = !DIDerivedType(tag: DW_TAG_member, name: "retries", scope: !3062, file: !123, line: 582, baseType: !181, size: 32, offset: 448)
!3126 = !DIDerivedType(tag: DW_TAG_member, name: "dev", scope: !3062, file: !123, line: 583, baseType: !3127, size: 3136, offset: 512)
!3127 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device", file: !66, line: 888, size: 3136, elements: !3128)
!3128 = !{!3129, !3131, !3134, !3135, !3136, !3221, !3222, !3306, !3307, !3308, !3309, !3315, !3414, !3426, !3441, !3445, !3447, !3448, !3449, !3455, !3456, !3459, !3462, !3468, !3572, !3573, !3574, !3575, !3576, !3577, !3584, !3613, !3614, !3615, !3618, !3621, !3622, !3623}
!3129 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !3127, file: !66, line: 889, baseType: !3130, size: 32)
!3130 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3127, size: 32)
!3131 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !3127, file: !66, line: 891, baseType: !3132, size: 32, offset: 32)
!3132 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3133, size: 32)
!3133 = !DICompositeType(tag: DW_TAG_structure_type, name: "device_private", file: !66, line: 33, flags: DIFlagFwdDecl)
!3134 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !3127, file: !66, line: 893, baseType: !202, size: 288, offset: 64)
!3135 = !DIDerivedType(tag: DW_TAG_member, name: "init_name", scope: !3127, file: !66, line: 894, baseType: !206, size: 32, offset: 352)
!3136 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3127, file: !66, line: 895, baseType: !3137, size: 32, offset: 384)
!3137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3138, size: 32)
!3138 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3139)
!3139 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_type", file: !66, line: 539, size: 192, elements: !3140)
!3140 = !{!3141, !3142, !3175, !3179, !3186, !3190}
!3141 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3139, file: !66, line: 540, baseType: !206, size: 32)
!3142 = !DIDerivedType(tag: DW_TAG_member, name: "groups", scope: !3139, file: !66, line: 541, baseType: !3143, size: 32, offset: 32)
!3143 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3144, size: 32)
!3144 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3145, size: 32)
!3145 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3146)
!3146 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "attribute_group", file: !296, line: 84, size: 160, elements: !3147)
!3147 = !{!3148, !3149, !3153, !3172, !3173}
!3148 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3146, file: !296, line: 85, baseType: !206, size: 32)
!3149 = !DIDerivedType(tag: DW_TAG_member, name: "is_visible", scope: !3146, file: !296, line: 86, baseType: !3150, size: 32, offset: 32)
!3150 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3151, size: 32)
!3151 = !DISubroutineType(types: !3152)
!3152 = !{!310, !210, !305, !181}
!3153 = !DIDerivedType(tag: DW_TAG_member, name: "is_bin_visible", scope: !3146, file: !296, line: 88, baseType: !3154, size: 32, offset: 64)
!3154 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3155, size: 32)
!3155 = !DISubroutineType(types: !3156)
!3156 = !{!310, !210, !3157, !181}
!3157 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3158, size: 32)
!3158 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bin_attribute", file: !296, line: 162, size: 224, elements: !3159)
!3159 = !{!3160, !3161, !3162, !3163, !3167, !3168}
!3160 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !3158, file: !296, line: 163, baseType: !306, size: 64)
!3161 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !3158, file: !296, line: 164, baseType: !315, size: 32, offset: 64)
!3162 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !3158, file: !296, line: 165, baseType: !338, size: 32, offset: 96)
!3163 = !DIDerivedType(tag: DW_TAG_member, name: "read", scope: !3158, file: !296, line: 166, baseType: !3164, size: 32, offset: 128)
!3164 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3165, size: 32)
!3165 = !DISubroutineType(types: !3166)
!3166 = !{!302, !684, !210, !3157, !271, !468, !315}
!3167 = !DIDerivedType(tag: DW_TAG_member, name: "write", scope: !3158, file: !296, line: 168, baseType: !3164, size: 32, offset: 160)
!3168 = !DIDerivedType(tag: DW_TAG_member, name: "mmap", scope: !3158, file: !296, line: 170, baseType: !3169, size: 32, offset: 192)
!3169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3170, size: 32)
!3170 = !DISubroutineType(types: !3171)
!3171 = !{!181, !684, !210, !3157, !1146}
!3172 = !DIDerivedType(tag: DW_TAG_member, name: "attrs", scope: !3146, file: !296, line: 90, baseType: !318, size: 32, offset: 96)
!3173 = !DIDerivedType(tag: DW_TAG_member, name: "bin_attrs", scope: !3146, file: !296, line: 91, baseType: !3174, size: 32, offset: 128)
!3174 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3157, size: 32)
!3175 = !DIDerivedType(tag: DW_TAG_member, name: "uevent", scope: !3139, file: !66, line: 542, baseType: !3176, size: 32, offset: 64)
!3176 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3177, size: 32)
!3177 = !DISubroutineType(types: !3178)
!3178 = !{!181, !3130, !266}
!3179 = !DIDerivedType(tag: DW_TAG_member, name: "devnode", scope: !3139, file: !66, line: 543, baseType: !3180, size: 32, offset: 96)
!3180 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3181, size: 32)
!3181 = !DISubroutineType(types: !3182)
!3182 = !{!271, !3130, !3183, !3184, !3185}
!3183 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !310, size: 32)
!3184 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !577, size: 32)
!3185 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !585, size: 32)
!3186 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !3139, file: !66, line: 545, baseType: !3187, size: 32, offset: 128)
!3187 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3188, size: 32)
!3188 = !DISubroutineType(types: !3189)
!3189 = !{null, !3130}
!3190 = !DIDerivedType(tag: DW_TAG_member, name: "pm", scope: !3139, file: !66, line: 547, baseType: !3191, size: 32, offset: 160)
!3191 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3192, size: 32)
!3192 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3193)
!3193 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pm_ops", file: !78, line: 290, size: 736, elements: !3194)
!3194 = !{!3195, !3199, !3200, !3201, !3202, !3203, !3204, !3205, !3206, !3207, !3208, !3209, !3210, !3211, !3212, !3213, !3214, !3215, !3216, !3217, !3218, !3219, !3220}
!3195 = !DIDerivedType(tag: DW_TAG_member, name: "prepare", scope: !3193, file: !78, line: 291, baseType: !3196, size: 32)
!3196 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3197, size: 32)
!3197 = !DISubroutineType(types: !3198)
!3198 = !{!181, !3130}
!3199 = !DIDerivedType(tag: DW_TAG_member, name: "complete", scope: !3193, file: !78, line: 292, baseType: !3187, size: 32, offset: 32)
!3200 = !DIDerivedType(tag: DW_TAG_member, name: "suspend", scope: !3193, file: !78, line: 293, baseType: !3196, size: 32, offset: 64)
!3201 = !DIDerivedType(tag: DW_TAG_member, name: "resume", scope: !3193, file: !78, line: 294, baseType: !3196, size: 32, offset: 96)
!3202 = !DIDerivedType(tag: DW_TAG_member, name: "freeze", scope: !3193, file: !78, line: 295, baseType: !3196, size: 32, offset: 128)
!3203 = !DIDerivedType(tag: DW_TAG_member, name: "thaw", scope: !3193, file: !78, line: 296, baseType: !3196, size: 32, offset: 160)
!3204 = !DIDerivedType(tag: DW_TAG_member, name: "poweroff", scope: !3193, file: !78, line: 297, baseType: !3196, size: 32, offset: 192)
!3205 = !DIDerivedType(tag: DW_TAG_member, name: "restore", scope: !3193, file: !78, line: 298, baseType: !3196, size: 32, offset: 224)
!3206 = !DIDerivedType(tag: DW_TAG_member, name: "suspend_late", scope: !3193, file: !78, line: 299, baseType: !3196, size: 32, offset: 256)
!3207 = !DIDerivedType(tag: DW_TAG_member, name: "resume_early", scope: !3193, file: !78, line: 300, baseType: !3196, size: 32, offset: 288)
!3208 = !DIDerivedType(tag: DW_TAG_member, name: "freeze_late", scope: !3193, file: !78, line: 301, baseType: !3196, size: 32, offset: 320)
!3209 = !DIDerivedType(tag: DW_TAG_member, name: "thaw_early", scope: !3193, file: !78, line: 302, baseType: !3196, size: 32, offset: 352)
!3210 = !DIDerivedType(tag: DW_TAG_member, name: "poweroff_late", scope: !3193, file: !78, line: 303, baseType: !3196, size: 32, offset: 384)
!3211 = !DIDerivedType(tag: DW_TAG_member, name: "restore_early", scope: !3193, file: !78, line: 304, baseType: !3196, size: 32, offset: 416)
!3212 = !DIDerivedType(tag: DW_TAG_member, name: "suspend_noirq", scope: !3193, file: !78, line: 305, baseType: !3196, size: 32, offset: 448)
!3213 = !DIDerivedType(tag: DW_TAG_member, name: "resume_noirq", scope: !3193, file: !78, line: 306, baseType: !3196, size: 32, offset: 480)
!3214 = !DIDerivedType(tag: DW_TAG_member, name: "freeze_noirq", scope: !3193, file: !78, line: 307, baseType: !3196, size: 32, offset: 512)
!3215 = !DIDerivedType(tag: DW_TAG_member, name: "thaw_noirq", scope: !3193, file: !78, line: 308, baseType: !3196, size: 32, offset: 544)
!3216 = !DIDerivedType(tag: DW_TAG_member, name: "poweroff_noirq", scope: !3193, file: !78, line: 309, baseType: !3196, size: 32, offset: 576)
!3217 = !DIDerivedType(tag: DW_TAG_member, name: "restore_noirq", scope: !3193, file: !78, line: 310, baseType: !3196, size: 32, offset: 608)
!3218 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_suspend", scope: !3193, file: !78, line: 311, baseType: !3196, size: 32, offset: 640)
!3219 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_resume", scope: !3193, file: !78, line: 312, baseType: !3196, size: 32, offset: 672)
!3220 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_idle", scope: !3193, file: !78, line: 313, baseType: !3196, size: 32, offset: 704)
!3221 = !DIDerivedType(tag: DW_TAG_member, name: "mutex", scope: !3127, file: !66, line: 897, baseType: !476, size: 160, offset: 416)
!3222 = !DIDerivedType(tag: DW_TAG_member, name: "bus", scope: !3127, file: !66, line: 901, baseType: !3223, size: 32, offset: 576)
!3223 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3224, size: 32)
!3224 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bus_type", file: !66, line: 110, size: 608, elements: !3225)
!3225 = !{!3226, !3227, !3228, !3229, !3230, !3231, !3232, !3288, !3289, !3290, !3291, !3292, !3293, !3294, !3295, !3296, !3297, !3298, !3302, !3305}
!3226 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3224, file: !66, line: 111, baseType: !206, size: 32)
!3227 = !DIDerivedType(tag: DW_TAG_member, name: "dev_name", scope: !3224, file: !66, line: 112, baseType: !206, size: 32, offset: 32)
!3228 = !DIDerivedType(tag: DW_TAG_member, name: "dev_root", scope: !3224, file: !66, line: 113, baseType: !3130, size: 32, offset: 64)
!3229 = !DIDerivedType(tag: DW_TAG_member, name: "bus_groups", scope: !3224, file: !66, line: 114, baseType: !3143, size: 32, offset: 96)
!3230 = !DIDerivedType(tag: DW_TAG_member, name: "dev_groups", scope: !3224, file: !66, line: 115, baseType: !3143, size: 32, offset: 128)
!3231 = !DIDerivedType(tag: DW_TAG_member, name: "drv_groups", scope: !3224, file: !66, line: 116, baseType: !3143, size: 32, offset: 160)
!3232 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !3224, file: !66, line: 118, baseType: !3233, size: 32, offset: 192)
!3233 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3234, size: 32)
!3234 = !DISubroutineType(types: !3235)
!3235 = !{!181, !3130, !3236}
!3236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3237, size: 32)
!3237 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_driver", file: !66, line: 266, size: 512, elements: !3238)
!3238 = !{!3239, !3240, !3241, !3242, !3243, !3244, !3245, !3258, !3271, !3272, !3273, !3274, !3282, !3283, !3284, !3285}
!3239 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3237, file: !66, line: 267, baseType: !206, size: 32)
!3240 = !DIDerivedType(tag: DW_TAG_member, name: "bus", scope: !3237, file: !66, line: 268, baseType: !3223, size: 32, offset: 32)
!3241 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3237, file: !66, line: 270, baseType: !182, size: 32, offset: 64)
!3242 = !DIDerivedType(tag: DW_TAG_member, name: "mod_name", scope: !3237, file: !66, line: 271, baseType: !206, size: 32, offset: 96)
!3243 = !DIDerivedType(tag: DW_TAG_member, name: "suppress_bind_attrs", scope: !3237, file: !66, line: 273, baseType: !332, size: 8, offset: 128)
!3244 = !DIDerivedType(tag: DW_TAG_member, name: "probe_type", scope: !3237, file: !66, line: 274, baseType: !65, size: 32, offset: 160)
!3245 = !DIDerivedType(tag: DW_TAG_member, name: "of_match_table", scope: !3237, file: !66, line: 276, baseType: !3246, size: 32, offset: 192)
!3246 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3247, size: 32)
!3247 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3248)
!3248 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "of_device_id", file: !3249, line: 235, size: 1568, elements: !3250)
!3249 = !DIFile(filename: "./include/linux/mod_devicetable.h", directory: "/home/swb/ldr-linux")
!3250 = !{!3251, !3252, !3253, !3257}
!3251 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3248, file: !3249, line: 236, baseType: !2272, size: 256)
!3252 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3248, file: !3249, line: 237, baseType: !2272, size: 256, offset: 256)
!3253 = !DIDerivedType(tag: DW_TAG_member, name: "compatible", scope: !3248, file: !3249, line: 238, baseType: !3254, size: 1024, offset: 512)
!3254 = !DICompositeType(tag: DW_TAG_array_type, baseType: !195, size: 1024, elements: !3255)
!3255 = !{!3256}
!3256 = !DISubrange(count: 128)
!3257 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !3248, file: !3249, line: 239, baseType: !343, size: 32, offset: 1536)
!3258 = !DIDerivedType(tag: DW_TAG_member, name: "acpi_match_table", scope: !3237, file: !66, line: 277, baseType: !3259, size: 32, offset: 224)
!3259 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3260, size: 32)
!3260 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3261)
!3261 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "acpi_device_id", file: !3249, line: 191, size: 192, elements: !3262)
!3262 = !{!3263, !3267, !3269, !3270}
!3263 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !3261, file: !3249, line: 192, baseType: !3264, size: 72)
!3264 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2280, size: 72, elements: !3265)
!3265 = !{!3266}
!3266 = !DISubrange(count: 9)
!3267 = !DIDerivedType(tag: DW_TAG_member, name: "driver_data", scope: !3261, file: !3249, line: 193, baseType: !3268, size: 32, offset: 96)
!3268 = !DIDerivedType(tag: DW_TAG_typedef, name: "kernel_ulong_t", file: !3249, line: 14, baseType: !377)
!3269 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !3261, file: !3249, line: 194, baseType: !654, size: 32, offset: 128)
!3270 = !DIDerivedType(tag: DW_TAG_member, name: "cls_msk", scope: !3261, file: !3249, line: 195, baseType: !654, size: 32, offset: 160)
!3271 = !DIDerivedType(tag: DW_TAG_member, name: "probe", scope: !3237, file: !66, line: 279, baseType: !3196, size: 32, offset: 256)
!3272 = !DIDerivedType(tag: DW_TAG_member, name: "remove", scope: !3237, file: !66, line: 280, baseType: !3196, size: 32, offset: 288)
!3273 = !DIDerivedType(tag: DW_TAG_member, name: "shutdown", scope: !3237, file: !66, line: 281, baseType: !3187, size: 32, offset: 320)
!3274 = !DIDerivedType(tag: DW_TAG_member, name: "suspend", scope: !3237, file: !66, line: 282, baseType: !3275, size: 32, offset: 352)
!3275 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3276, size: 32)
!3276 = !DISubroutineType(types: !3277)
!3277 = !{!181, !3130, !3278}
!3278 = !DIDerivedType(tag: DW_TAG_typedef, name: "pm_message_t", file: !78, line: 64, baseType: !3279)
!3279 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "pm_message", file: !78, line: 62, size: 32, elements: !3280)
!3280 = !{!3281}
!3281 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !3279, file: !78, line: 63, baseType: !181, size: 32)
!3282 = !DIDerivedType(tag: DW_TAG_member, name: "resume", scope: !3237, file: !66, line: 283, baseType: !3196, size: 32, offset: 384)
!3283 = !DIDerivedType(tag: DW_TAG_member, name: "groups", scope: !3237, file: !66, line: 284, baseType: !3143, size: 32, offset: 416)
!3284 = !DIDerivedType(tag: DW_TAG_member, name: "pm", scope: !3237, file: !66, line: 286, baseType: !3191, size: 32, offset: 448)
!3285 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !3237, file: !66, line: 288, baseType: !3286, size: 32, offset: 480)
!3286 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3287, size: 32)
!3287 = !DICompositeType(tag: DW_TAG_structure_type, name: "driver_private", file: !66, line: 35, flags: DIFlagFwdDecl)
!3288 = !DIDerivedType(tag: DW_TAG_member, name: "uevent", scope: !3224, file: !66, line: 119, baseType: !3176, size: 32, offset: 224)
!3289 = !DIDerivedType(tag: DW_TAG_member, name: "probe", scope: !3224, file: !66, line: 120, baseType: !3196, size: 32, offset: 256)
!3290 = !DIDerivedType(tag: DW_TAG_member, name: "remove", scope: !3224, file: !66, line: 121, baseType: !3196, size: 32, offset: 288)
!3291 = !DIDerivedType(tag: DW_TAG_member, name: "shutdown", scope: !3224, file: !66, line: 122, baseType: !3187, size: 32, offset: 320)
!3292 = !DIDerivedType(tag: DW_TAG_member, name: "online", scope: !3224, file: !66, line: 124, baseType: !3196, size: 32, offset: 352)
!3293 = !DIDerivedType(tag: DW_TAG_member, name: "offline", scope: !3224, file: !66, line: 125, baseType: !3196, size: 32, offset: 384)
!3294 = !DIDerivedType(tag: DW_TAG_member, name: "suspend", scope: !3224, file: !66, line: 127, baseType: !3275, size: 32, offset: 416)
!3295 = !DIDerivedType(tag: DW_TAG_member, name: "resume", scope: !3224, file: !66, line: 128, baseType: !3196, size: 32, offset: 448)
!3296 = !DIDerivedType(tag: DW_TAG_member, name: "num_vf", scope: !3224, file: !66, line: 130, baseType: !3196, size: 32, offset: 480)
!3297 = !DIDerivedType(tag: DW_TAG_member, name: "pm", scope: !3224, file: !66, line: 132, baseType: !3191, size: 32, offset: 512)
!3298 = !DIDerivedType(tag: DW_TAG_member, name: "iommu_ops", scope: !3224, file: !66, line: 134, baseType: !3299, size: 32, offset: 544)
!3299 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3300, size: 32)
!3300 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3301)
!3301 = !DICompositeType(tag: DW_TAG_structure_type, name: "iommu_ops", file: !66, line: 42, flags: DIFlagFwdDecl)
!3302 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !3224, file: !66, line: 136, baseType: !3303, size: 32, offset: 576)
!3303 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3304, size: 32)
!3304 = !DICompositeType(tag: DW_TAG_structure_type, name: "subsys_private", file: !66, line: 38, flags: DIFlagFwdDecl)
!3305 = !DIDerivedType(tag: DW_TAG_member, name: "lock_key", scope: !3224, file: !66, line: 137, baseType: !792, offset: 608)
!3306 = !DIDerivedType(tag: DW_TAG_member, name: "driver", scope: !3127, file: !66, line: 902, baseType: !3236, size: 32, offset: 608)
!3307 = !DIDerivedType(tag: DW_TAG_member, name: "platform_data", scope: !3127, file: !66, line: 904, baseType: !338, size: 32, offset: 640)
!3308 = !DIDerivedType(tag: DW_TAG_member, name: "driver_data", scope: !3127, file: !66, line: 906, baseType: !338, size: 32, offset: 672)
!3309 = !DIDerivedType(tag: DW_TAG_member, name: "links", scope: !3127, file: !66, line: 908, baseType: !3310, size: 160, offset: 704)
!3310 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_links_info", file: !66, line: 806, size: 160, elements: !3311)
!3311 = !{!3312, !3313, !3314}
!3312 = !DIDerivedType(tag: DW_TAG_member, name: "suppliers", scope: !3310, file: !66, line: 807, baseType: !187, size: 64)
!3313 = !DIDerivedType(tag: DW_TAG_member, name: "consumers", scope: !3310, file: !66, line: 808, baseType: !187, size: 64, offset: 64)
!3314 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !3310, file: !66, line: 809, baseType: !71, size: 32, offset: 128)
!3315 = !DIDerivedType(tag: DW_TAG_member, name: "power", scope: !3127, file: !66, line: 909, baseType: !3316, size: 1312, offset: 864)
!3316 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pm_info", file: !78, line: 553, size: 1312, elements: !3317)
!3317 = !{!3318, !3319, !3320, !3321, !3322, !3323, !3324, !3325, !3326, !3327, !3328, !3329, !3330, !3331, !3367, !3368, !3369, !3370, !3371, !3372, !3373, !3374, !3375, !3376, !3377, !3378, !3379, !3380, !3381, !3382, !3383, !3384, !3385, !3386, !3387, !3388, !3389, !3390, !3391, !3392, !3393, !3394, !3395, !3396, !3397, !3407, !3411}
!3318 = !DIDerivedType(tag: DW_TAG_member, name: "power_state", scope: !3316, file: !78, line: 554, baseType: !3278, size: 32)
!3319 = !DIDerivedType(tag: DW_TAG_member, name: "can_wakeup", scope: !3316, file: !78, line: 555, baseType: !7, size: 1, offset: 32, flags: DIFlagBitField, extraData: i64 32)
!3320 = !DIDerivedType(tag: DW_TAG_member, name: "async_suspend", scope: !3316, file: !78, line: 556, baseType: !7, size: 1, offset: 33, flags: DIFlagBitField, extraData: i64 32)
!3321 = !DIDerivedType(tag: DW_TAG_member, name: "in_dpm_list", scope: !3316, file: !78, line: 557, baseType: !332, size: 1, offset: 34, flags: DIFlagBitField, extraData: i64 32)
!3322 = !DIDerivedType(tag: DW_TAG_member, name: "is_prepared", scope: !3316, file: !78, line: 558, baseType: !332, size: 1, offset: 35, flags: DIFlagBitField, extraData: i64 32)
!3323 = !DIDerivedType(tag: DW_TAG_member, name: "is_suspended", scope: !3316, file: !78, line: 559, baseType: !332, size: 1, offset: 36, flags: DIFlagBitField, extraData: i64 32)
!3324 = !DIDerivedType(tag: DW_TAG_member, name: "is_noirq_suspended", scope: !3316, file: !78, line: 560, baseType: !332, size: 1, offset: 37, flags: DIFlagBitField, extraData: i64 32)
!3325 = !DIDerivedType(tag: DW_TAG_member, name: "is_late_suspended", scope: !3316, file: !78, line: 561, baseType: !332, size: 1, offset: 38, flags: DIFlagBitField, extraData: i64 32)
!3326 = !DIDerivedType(tag: DW_TAG_member, name: "early_init", scope: !3316, file: !78, line: 562, baseType: !332, size: 1, offset: 39, flags: DIFlagBitField, extraData: i64 32)
!3327 = !DIDerivedType(tag: DW_TAG_member, name: "direct_complete", scope: !3316, file: !78, line: 563, baseType: !332, size: 1, offset: 40, flags: DIFlagBitField, extraData: i64 32)
!3328 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3316, file: !78, line: 564, baseType: !217, size: 32, offset: 64)
!3329 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !3316, file: !78, line: 566, baseType: !187, size: 64, offset: 96)
!3330 = !DIDerivedType(tag: DW_TAG_member, name: "completion", scope: !3316, file: !78, line: 567, baseType: !1265, size: 128, offset: 160)
!3331 = !DIDerivedType(tag: DW_TAG_member, name: "wakeup", scope: !3316, file: !78, line: 568, baseType: !3332, size: 32, offset: 288)
!3332 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3333, size: 32)
!3333 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "wakeup_source", file: !3334, line: 54, size: 896, elements: !3335)
!3334 = !DIFile(filename: "./include/linux/pm_wakeup.h", directory: "/home/swb/ldr-linux")
!3335 = !{!3336, !3337, !3338, !3339, !3342, !3354, !3355, !3356, !3357, !3358, !3359, !3360, !3361, !3362, !3363, !3364, !3365, !3366}
!3336 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3333, file: !3334, line: 55, baseType: !206, size: 32)
!3337 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !3333, file: !3334, line: 56, baseType: !187, size: 64, offset: 32)
!3338 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3333, file: !3334, line: 57, baseType: !217, size: 32, offset: 96)
!3339 = !DIDerivedType(tag: DW_TAG_member, name: "wakeirq", scope: !3333, file: !3334, line: 58, baseType: !3340, size: 32, offset: 128)
!3340 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3341, size: 32)
!3341 = !DICompositeType(tag: DW_TAG_structure_type, name: "wake_irq", file: !78, line: 539, flags: DIFlagFwdDecl)
!3342 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !3333, file: !3334, line: 59, baseType: !3343, size: 192, offset: 160)
!3343 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timer_list", file: !3344, line: 13, size: 192, elements: !3345)
!3344 = !DIFile(filename: "./include/linux/timer.h", directory: "/home/swb/ldr-linux")
!3345 = !{!3346, !3347, !3348, !3352, !3353}
!3346 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !3343, file: !3344, line: 18, baseType: !786, size: 64)
!3347 = !DIDerivedType(tag: DW_TAG_member, name: "expires", scope: !3343, file: !3344, line: 19, baseType: !377, size: 32, offset: 64)
!3348 = !DIDerivedType(tag: DW_TAG_member, name: "function", scope: !3343, file: !3344, line: 20, baseType: !3349, size: 32, offset: 96)
!3349 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3350, size: 32)
!3350 = !DISubroutineType(types: !3351)
!3351 = !{null, !377}
!3352 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !3343, file: !3344, line: 21, baseType: !377, size: 32, offset: 128)
!3353 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3343, file: !3344, line: 22, baseType: !236, size: 32, offset: 160)
!3354 = !DIDerivedType(tag: DW_TAG_member, name: "timer_expires", scope: !3333, file: !3334, line: 60, baseType: !377, size: 32, offset: 352)
!3355 = !DIDerivedType(tag: DW_TAG_member, name: "total_time", scope: !3333, file: !3334, line: 61, baseType: !1042, size: 64, offset: 384)
!3356 = !DIDerivedType(tag: DW_TAG_member, name: "max_time", scope: !3333, file: !3334, line: 62, baseType: !1042, size: 64, offset: 448)
!3357 = !DIDerivedType(tag: DW_TAG_member, name: "last_time", scope: !3333, file: !3334, line: 63, baseType: !1042, size: 64, offset: 512)
!3358 = !DIDerivedType(tag: DW_TAG_member, name: "start_prevent_time", scope: !3333, file: !3334, line: 64, baseType: !1042, size: 64, offset: 576)
!3359 = !DIDerivedType(tag: DW_TAG_member, name: "prevent_sleep_time", scope: !3333, file: !3334, line: 65, baseType: !1042, size: 64, offset: 640)
!3360 = !DIDerivedType(tag: DW_TAG_member, name: "event_count", scope: !3333, file: !3334, line: 66, baseType: !377, size: 32, offset: 704)
!3361 = !DIDerivedType(tag: DW_TAG_member, name: "active_count", scope: !3333, file: !3334, line: 67, baseType: !377, size: 32, offset: 736)
!3362 = !DIDerivedType(tag: DW_TAG_member, name: "relax_count", scope: !3333, file: !3334, line: 68, baseType: !377, size: 32, offset: 768)
!3363 = !DIDerivedType(tag: DW_TAG_member, name: "expire_count", scope: !3333, file: !3334, line: 69, baseType: !377, size: 32, offset: 800)
!3364 = !DIDerivedType(tag: DW_TAG_member, name: "wakeup_count", scope: !3333, file: !3334, line: 70, baseType: !377, size: 32, offset: 832)
!3365 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !3333, file: !3334, line: 71, baseType: !332, size: 1, offset: 864, flags: DIFlagBitField, extraData: i64 864)
!3366 = !DIDerivedType(tag: DW_TAG_member, name: "autosleep_enabled", scope: !3333, file: !3334, line: 72, baseType: !332, size: 1, offset: 865, flags: DIFlagBitField, extraData: i64 864)
!3367 = !DIDerivedType(tag: DW_TAG_member, name: "wakeup_path", scope: !3316, file: !78, line: 569, baseType: !332, size: 1, offset: 320, flags: DIFlagBitField, extraData: i64 320)
!3368 = !DIDerivedType(tag: DW_TAG_member, name: "syscore", scope: !3316, file: !78, line: 570, baseType: !332, size: 1, offset: 321, flags: DIFlagBitField, extraData: i64 320)
!3369 = !DIDerivedType(tag: DW_TAG_member, name: "no_pm_callbacks", scope: !3316, file: !78, line: 571, baseType: !332, size: 1, offset: 322, flags: DIFlagBitField, extraData: i64 320)
!3370 = !DIDerivedType(tag: DW_TAG_member, name: "suspend_timer", scope: !3316, file: !78, line: 576, baseType: !3343, size: 192, offset: 352)
!3371 = !DIDerivedType(tag: DW_TAG_member, name: "timer_expires", scope: !3316, file: !78, line: 577, baseType: !377, size: 32, offset: 544)
!3372 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !3316, file: !78, line: 578, baseType: !1291, size: 128, offset: 576)
!3373 = !DIDerivedType(tag: DW_TAG_member, name: "wait_queue", scope: !3316, file: !78, line: 579, baseType: !1270, size: 96, offset: 704)
!3374 = !DIDerivedType(tag: DW_TAG_member, name: "wakeirq", scope: !3316, file: !78, line: 580, baseType: !3340, size: 32, offset: 800)
!3375 = !DIDerivedType(tag: DW_TAG_member, name: "usage_count", scope: !3316, file: !78, line: 581, baseType: !365, size: 32, offset: 832)
!3376 = !DIDerivedType(tag: DW_TAG_member, name: "child_count", scope: !3316, file: !78, line: 582, baseType: !365, size: 32, offset: 864)
!3377 = !DIDerivedType(tag: DW_TAG_member, name: "disable_depth", scope: !3316, file: !78, line: 583, baseType: !7, size: 3, offset: 896, flags: DIFlagBitField, extraData: i64 896)
!3378 = !DIDerivedType(tag: DW_TAG_member, name: "idle_notification", scope: !3316, file: !78, line: 584, baseType: !7, size: 1, offset: 899, flags: DIFlagBitField, extraData: i64 896)
!3379 = !DIDerivedType(tag: DW_TAG_member, name: "request_pending", scope: !3316, file: !78, line: 585, baseType: !7, size: 1, offset: 900, flags: DIFlagBitField, extraData: i64 896)
!3380 = !DIDerivedType(tag: DW_TAG_member, name: "deferred_resume", scope: !3316, file: !78, line: 586, baseType: !7, size: 1, offset: 901, flags: DIFlagBitField, extraData: i64 896)
!3381 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_auto", scope: !3316, file: !78, line: 587, baseType: !7, size: 1, offset: 902, flags: DIFlagBitField, extraData: i64 896)
!3382 = !DIDerivedType(tag: DW_TAG_member, name: "ignore_children", scope: !3316, file: !78, line: 588, baseType: !332, size: 1, offset: 903, flags: DIFlagBitField, extraData: i64 896)
!3383 = !DIDerivedType(tag: DW_TAG_member, name: "no_callbacks", scope: !3316, file: !78, line: 589, baseType: !7, size: 1, offset: 904, flags: DIFlagBitField, extraData: i64 896)
!3384 = !DIDerivedType(tag: DW_TAG_member, name: "irq_safe", scope: !3316, file: !78, line: 590, baseType: !7, size: 1, offset: 905, flags: DIFlagBitField, extraData: i64 896)
!3385 = !DIDerivedType(tag: DW_TAG_member, name: "use_autosuspend", scope: !3316, file: !78, line: 591, baseType: !7, size: 1, offset: 906, flags: DIFlagBitField, extraData: i64 896)
!3386 = !DIDerivedType(tag: DW_TAG_member, name: "timer_autosuspends", scope: !3316, file: !78, line: 592, baseType: !7, size: 1, offset: 907, flags: DIFlagBitField, extraData: i64 896)
!3387 = !DIDerivedType(tag: DW_TAG_member, name: "memalloc_noio", scope: !3316, file: !78, line: 593, baseType: !7, size: 1, offset: 908, flags: DIFlagBitField, extraData: i64 896)
!3388 = !DIDerivedType(tag: DW_TAG_member, name: "links_count", scope: !3316, file: !78, line: 594, baseType: !7, size: 32, offset: 928)
!3389 = !DIDerivedType(tag: DW_TAG_member, name: "request", scope: !3316, file: !78, line: 595, baseType: !77, size: 32, offset: 960)
!3390 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_status", scope: !3316, file: !78, line: 596, baseType: !85, size: 32, offset: 992)
!3391 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_error", scope: !3316, file: !78, line: 597, baseType: !181, size: 32, offset: 1024)
!3392 = !DIDerivedType(tag: DW_TAG_member, name: "autosuspend_delay", scope: !3316, file: !78, line: 598, baseType: !181, size: 32, offset: 1056)
!3393 = !DIDerivedType(tag: DW_TAG_member, name: "last_busy", scope: !3316, file: !78, line: 599, baseType: !377, size: 32, offset: 1088)
!3394 = !DIDerivedType(tag: DW_TAG_member, name: "active_jiffies", scope: !3316, file: !78, line: 600, baseType: !377, size: 32, offset: 1120)
!3395 = !DIDerivedType(tag: DW_TAG_member, name: "suspended_jiffies", scope: !3316, file: !78, line: 601, baseType: !377, size: 32, offset: 1152)
!3396 = !DIDerivedType(tag: DW_TAG_member, name: "accounting_timestamp", scope: !3316, file: !78, line: 602, baseType: !377, size: 32, offset: 1184)
!3397 = !DIDerivedType(tag: DW_TAG_member, name: "subsys_data", scope: !3316, file: !78, line: 604, baseType: !3398, size: 32, offset: 1216)
!3398 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3399, size: 32)
!3399 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "pm_subsys_data", file: !78, line: 542, size: 160, elements: !3400)
!3400 = !{!3401, !3402, !3403, !3404}
!3401 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3399, file: !78, line: 543, baseType: !217, size: 32)
!3402 = !DIDerivedType(tag: DW_TAG_member, name: "refcount", scope: !3399, file: !78, line: 544, baseType: !7, size: 32, offset: 32)
!3403 = !DIDerivedType(tag: DW_TAG_member, name: "clock_list", scope: !3399, file: !78, line: 546, baseType: !187, size: 64, offset: 64)
!3404 = !DIDerivedType(tag: DW_TAG_member, name: "domain_data", scope: !3399, file: !78, line: 549, baseType: !3405, size: 32, offset: 128)
!3405 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3406, size: 32)
!3406 = !DICompositeType(tag: DW_TAG_structure_type, name: "pm_domain_data", file: !78, line: 540, flags: DIFlagFwdDecl)
!3407 = !DIDerivedType(tag: DW_TAG_member, name: "set_latency_tolerance", scope: !3316, file: !78, line: 605, baseType: !3408, size: 32, offset: 1248)
!3408 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3409, size: 32)
!3409 = !DISubroutineType(types: !3410)
!3410 = !{null, !3130, !2906}
!3411 = !DIDerivedType(tag: DW_TAG_member, name: "qos", scope: !3316, file: !78, line: 606, baseType: !3412, size: 32, offset: 1280)
!3412 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3413, size: 32)
!3413 = !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pm_qos", file: !78, line: 606, flags: DIFlagFwdDecl)
!3414 = !DIDerivedType(tag: DW_TAG_member, name: "pm_domain", scope: !3127, file: !66, line: 910, baseType: !3415, size: 32, offset: 2176)
!3415 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3416, size: 32)
!3416 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pm_domain", file: !78, line: 626, size: 864, elements: !3417)
!3417 = !{!3418, !3419, !3423, !3424, !3425}
!3418 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !3416, file: !78, line: 627, baseType: !3193, size: 736)
!3419 = !DIDerivedType(tag: DW_TAG_member, name: "detach", scope: !3416, file: !78, line: 628, baseType: !3420, size: 32, offset: 736)
!3420 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3421, size: 32)
!3421 = !DISubroutineType(types: !3422)
!3422 = !{null, !3130, !332}
!3423 = !DIDerivedType(tag: DW_TAG_member, name: "activate", scope: !3416, file: !78, line: 629, baseType: !3196, size: 32, offset: 768)
!3424 = !DIDerivedType(tag: DW_TAG_member, name: "sync", scope: !3416, file: !78, line: 630, baseType: !3187, size: 32, offset: 800)
!3425 = !DIDerivedType(tag: DW_TAG_member, name: "dismiss", scope: !3416, file: !78, line: 631, baseType: !3187, size: 32, offset: 832)
!3426 = !DIDerivedType(tag: DW_TAG_member, name: "pins", scope: !3127, file: !66, line: 916, baseType: !3427, size: 32, offset: 2208)
!3427 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3428, size: 32)
!3428 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pin_info", file: !3429, line: 31, size: 160, elements: !3430)
!3429 = !DIFile(filename: "./include/linux/pinctrl/devinfo.h", directory: "/home/swb/ldr-linux")
!3430 = !{!3431, !3435, !3438, !3439, !3440}
!3431 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !3428, file: !3429, line: 32, baseType: !3432, size: 32)
!3432 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3433, size: 32)
!3433 = !DICompositeType(tag: DW_TAG_structure_type, name: "pinctrl", file: !3434, line: 21, flags: DIFlagFwdDecl)
!3434 = !DIFile(filename: "./include/linux/pinctrl/consumer.h", directory: "/home/swb/ldr-linux")
!3435 = !DIDerivedType(tag: DW_TAG_member, name: "default_state", scope: !3428, file: !3429, line: 33, baseType: !3436, size: 32, offset: 32)
!3436 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3437, size: 32)
!3437 = !DICompositeType(tag: DW_TAG_structure_type, name: "pinctrl_state", file: !3434, line: 22, flags: DIFlagFwdDecl)
!3438 = !DIDerivedType(tag: DW_TAG_member, name: "init_state", scope: !3428, file: !3429, line: 34, baseType: !3436, size: 32, offset: 64)
!3439 = !DIDerivedType(tag: DW_TAG_member, name: "sleep_state", scope: !3428, file: !3429, line: 36, baseType: !3436, size: 32, offset: 96)
!3440 = !DIDerivedType(tag: DW_TAG_member, name: "idle_state", scope: !3428, file: !3429, line: 37, baseType: !3436, size: 32, offset: 128)
!3441 = !DIDerivedType(tag: DW_TAG_member, name: "dma_ops", scope: !3127, file: !66, line: 925, baseType: !3442, size: 32, offset: 2240)
!3442 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3443, size: 32)
!3443 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3444)
!3444 = !DICompositeType(tag: DW_TAG_structure_type, name: "dma_map_ops", file: !66, line: 925, flags: DIFlagFwdDecl)
!3445 = !DIDerivedType(tag: DW_TAG_member, name: "dma_mask", scope: !3127, file: !66, line: 926, baseType: !3446, size: 32, offset: 2272)
!3446 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !473, size: 32)
!3447 = !DIDerivedType(tag: DW_TAG_member, name: "coherent_dma_mask", scope: !3127, file: !66, line: 927, baseType: !473, size: 64, offset: 2304)
!3448 = !DIDerivedType(tag: DW_TAG_member, name: "dma_pfn_offset", scope: !3127, file: !66, line: 932, baseType: !377, size: 32, offset: 2368)
!3449 = !DIDerivedType(tag: DW_TAG_member, name: "dma_parms", scope: !3127, file: !66, line: 934, baseType: !3450, size: 32, offset: 2400)
!3450 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3451, size: 32)
!3451 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_dma_parameters", file: !66, line: 722, size: 64, elements: !3452)
!3452 = !{!3453, !3454}
!3453 = !DIDerivedType(tag: DW_TAG_member, name: "max_segment_size", scope: !3451, file: !66, line: 727, baseType: !7, size: 32)
!3454 = !DIDerivedType(tag: DW_TAG_member, name: "segment_boundary_mask", scope: !3451, file: !66, line: 728, baseType: !377, size: 32, offset: 32)
!3455 = !DIDerivedType(tag: DW_TAG_member, name: "dma_pools", scope: !3127, file: !66, line: 936, baseType: !187, size: 64, offset: 2432)
!3456 = !DIDerivedType(tag: DW_TAG_member, name: "dma_mem", scope: !3127, file: !66, line: 938, baseType: !3457, size: 32, offset: 2496)
!3457 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3458, size: 32)
!3458 = !DICompositeType(tag: DW_TAG_structure_type, name: "dma_coherent_mem", file: !66, line: 938, flags: DIFlagFwdDecl)
!3459 = !DIDerivedType(tag: DW_TAG_member, name: "cma_area", scope: !3127, file: !66, line: 941, baseType: !3460, size: 32, offset: 2528)
!3460 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3461, size: 32)
!3461 = !DICompositeType(tag: DW_TAG_structure_type, name: "cma", file: !66, line: 941, flags: DIFlagFwdDecl)
!3462 = !DIDerivedType(tag: DW_TAG_member, name: "archdata", scope: !3127, file: !66, line: 945, baseType: !3463, size: 32, offset: 2560)
!3463 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_archdata", file: !3464, line: 9, size: 32, elements: !3465)
!3464 = !DIFile(filename: "./arch/arm/include/asm/device.h", directory: "/home/swb/ldr-linux")
!3465 = !{!3466, !3467}
!3466 = !DIDerivedType(tag: DW_TAG_member, name: "dma_coherent", scope: !3463, file: !3464, line: 22, baseType: !7, size: 1, flags: DIFlagBitField, extraData: i64 0)
!3467 = !DIDerivedType(tag: DW_TAG_member, name: "dma_ops_setup", scope: !3463, file: !3464, line: 23, baseType: !7, size: 1, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!3468 = !DIDerivedType(tag: DW_TAG_member, name: "of_node", scope: !3127, file: !66, line: 947, baseType: !3469, size: 32, offset: 2592)
!3469 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3470, size: 32)
!3470 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_node", file: !3471, line: 49, size: 704, elements: !3472)
!3471 = !DIFile(filename: "./include/linux/of.h", directory: "/home/swb/ldr-linux")
!3472 = !{!3473, !3474, !3475, !3477, !3478, !3554, !3565, !3566, !3567, !3568, !3569, !3570, !3571}
!3473 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3470, file: !3471, line: 50, baseType: !206, size: 32)
!3474 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3470, file: !3471, line: 51, baseType: !206, size: 32, offset: 32)
!3475 = !DIDerivedType(tag: DW_TAG_member, name: "phandle", scope: !3470, file: !3471, line: 52, baseType: !3476, size: 32, offset: 64)
!3476 = !DIDerivedType(tag: DW_TAG_typedef, name: "phandle", file: !3471, line: 32, baseType: !236)
!3477 = !DIDerivedType(tag: DW_TAG_member, name: "full_name", scope: !3470, file: !3471, line: 53, baseType: !206, size: 32, offset: 96)
!3478 = !DIDerivedType(tag: DW_TAG_member, name: "fwnode", scope: !3470, file: !3471, line: 54, baseType: !3479, size: 64, offset: 128)
!3479 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fwnode_handle", file: !3480, line: 19, size: 64, elements: !3481)
!3480 = !DIFile(filename: "./include/linux/fwnode.h", directory: "/home/swb/ldr-linux")
!3481 = !{!3482, !3484}
!3482 = !DIDerivedType(tag: DW_TAG_member, name: "secondary", scope: !3479, file: !3480, line: 20, baseType: !3483, size: 32)
!3483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3479, size: 32)
!3484 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !3479, file: !3480, line: 21, baseType: !3485, size: 32, offset: 32)
!3485 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3486, size: 32)
!3486 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3487)
!3487 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fwnode_operations", file: !3480, line: 70, size: 448, elements: !3488)
!3488 = !{!3489, !3493, !3494, !3500, !3504, !3508, !3513, !3517, !3521, !3525, !3538, !3539, !3540, !3544}
!3489 = !DIDerivedType(tag: DW_TAG_member, name: "get", scope: !3487, file: !3480, line: 71, baseType: !3490, size: 32)
!3490 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3491, size: 32)
!3491 = !DISubroutineType(types: !3492)
!3492 = !{null, !3483}
!3493 = !DIDerivedType(tag: DW_TAG_member, name: "put", scope: !3487, file: !3480, line: 72, baseType: !3490, size: 32, offset: 32)
!3494 = !DIDerivedType(tag: DW_TAG_member, name: "device_is_available", scope: !3487, file: !3480, line: 73, baseType: !3495, size: 32, offset: 64)
!3495 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3496, size: 32)
!3496 = !DISubroutineType(types: !3497)
!3497 = !{!332, !3498}
!3498 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3499, size: 32)
!3499 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3479)
!3500 = !DIDerivedType(tag: DW_TAG_member, name: "property_present", scope: !3487, file: !3480, line: 74, baseType: !3501, size: 32, offset: 96)
!3501 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3502, size: 32)
!3502 = !DISubroutineType(types: !3503)
!3503 = !{!332, !3498, !206}
!3504 = !DIDerivedType(tag: DW_TAG_member, name: "property_read_int_array", scope: !3487, file: !3480, line: 76, baseType: !3505, size: 32, offset: 128)
!3505 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3506, size: 32)
!3506 = !DISubroutineType(types: !3507)
!3507 = !{!181, !3498, !206, !7, !338, !315}
!3508 = !DIDerivedType(tag: DW_TAG_member, name: "property_read_string_array", scope: !3487, file: !3480, line: 81, baseType: !3509, size: 32, offset: 160)
!3509 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3510, size: 32)
!3510 = !DISubroutineType(types: !3511)
!3511 = !{!181, !3498, !206, !3512, !315}
!3512 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !206, size: 32)
!3513 = !DIDerivedType(tag: DW_TAG_member, name: "get_parent", scope: !3487, file: !3480, line: 84, baseType: !3514, size: 32, offset: 192)
!3514 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3515, size: 32)
!3515 = !DISubroutineType(types: !3516)
!3516 = !{!3483, !3498}
!3517 = !DIDerivedType(tag: DW_TAG_member, name: "get_next_child_node", scope: !3487, file: !3480, line: 86, baseType: !3518, size: 32, offset: 224)
!3518 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3519, size: 32)
!3519 = !DISubroutineType(types: !3520)
!3520 = !{!3483, !3498, !3483}
!3521 = !DIDerivedType(tag: DW_TAG_member, name: "get_named_child_node", scope: !3487, file: !3480, line: 89, baseType: !3522, size: 32, offset: 256)
!3522 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3523, size: 32)
!3523 = !DISubroutineType(types: !3524)
!3524 = !{!3483, !3498, !206}
!3525 = !DIDerivedType(tag: DW_TAG_member, name: "get_reference_args", scope: !3487, file: !3480, line: 91, baseType: !3526, size: 32, offset: 288)
!3526 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3527, size: 32)
!3527 = !DISubroutineType(types: !3528)
!3528 = !{!181, !3498, !206, !206, !7, !7, !3529}
!3529 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3530, size: 32)
!3530 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fwnode_reference_args", file: !3480, line: 44, size: 320, elements: !3531)
!3531 = !{!3532, !3533, !3534}
!3532 = !DIDerivedType(tag: DW_TAG_member, name: "fwnode", scope: !3530, file: !3480, line: 45, baseType: !3483, size: 32)
!3533 = !DIDerivedType(tag: DW_TAG_member, name: "nargs", scope: !3530, file: !3480, line: 46, baseType: !7, size: 32, offset: 32)
!3534 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !3530, file: !3480, line: 47, baseType: !3535, size: 256, offset: 64)
!3535 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 256, elements: !3536)
!3536 = !{!3537}
!3537 = !DISubrange(count: 8)
!3538 = !DIDerivedType(tag: DW_TAG_member, name: "graph_get_next_endpoint", scope: !3487, file: !3480, line: 96, baseType: !3518, size: 32, offset: 320)
!3539 = !DIDerivedType(tag: DW_TAG_member, name: "graph_get_remote_endpoint", scope: !3487, file: !3480, line: 99, baseType: !3514, size: 32, offset: 352)
!3540 = !DIDerivedType(tag: DW_TAG_member, name: "graph_get_port_parent", scope: !3487, file: !3480, line: 101, baseType: !3541, size: 32, offset: 384)
!3541 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3542, size: 32)
!3542 = !DISubroutineType(types: !3543)
!3543 = !{!3483, !3483}
!3544 = !DIDerivedType(tag: DW_TAG_member, name: "graph_parse_endpoint", scope: !3487, file: !3480, line: 102, baseType: !3545, size: 32, offset: 416)
!3545 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3546, size: 32)
!3546 = !DISubroutineType(types: !3547)
!3547 = !{!181, !3498, !3548}
!3548 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3549, size: 32)
!3549 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fwnode_endpoint", file: !3480, line: 30, size: 96, elements: !3550)
!3550 = !{!3551, !3552, !3553}
!3551 = !DIDerivedType(tag: DW_TAG_member, name: "port", scope: !3549, file: !3480, line: 31, baseType: !7, size: 32)
!3552 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !3549, file: !3480, line: 32, baseType: !7, size: 32, offset: 32)
!3553 = !DIDerivedType(tag: DW_TAG_member, name: "local_fwnode", scope: !3549, file: !3480, line: 33, baseType: !3498, size: 32, offset: 64)
!3554 = !DIDerivedType(tag: DW_TAG_member, name: "properties", scope: !3470, file: !3471, line: 56, baseType: !3555, size: 32, offset: 192)
!3555 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3556, size: 32)
!3556 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "property", file: !3471, line: 35, size: 416, elements: !3557)
!3557 = !{!3558, !3559, !3560, !3561, !3562, !3563, !3564}
!3558 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3556, file: !3471, line: 36, baseType: !271, size: 32)
!3559 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !3556, file: !3471, line: 37, baseType: !181, size: 32, offset: 32)
!3560 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !3556, file: !3471, line: 38, baseType: !338, size: 32, offset: 64)
!3561 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !3556, file: !3471, line: 39, baseType: !3555, size: 32, offset: 96)
!3562 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !3556, file: !3471, line: 40, baseType: !377, size: 32, offset: 128)
!3563 = !DIDerivedType(tag: DW_TAG_member, name: "unique_id", scope: !3556, file: !3471, line: 41, baseType: !7, size: 32, offset: 160)
!3564 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !3556, file: !3471, line: 42, baseType: !3158, size: 224, offset: 192)
!3565 = !DIDerivedType(tag: DW_TAG_member, name: "deadprops", scope: !3470, file: !3471, line: 57, baseType: !3555, size: 32, offset: 224)
!3566 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !3470, file: !3471, line: 58, baseType: !3469, size: 32, offset: 256)
!3567 = !DIDerivedType(tag: DW_TAG_member, name: "child", scope: !3470, file: !3471, line: 59, baseType: !3469, size: 32, offset: 288)
!3568 = !DIDerivedType(tag: DW_TAG_member, name: "sibling", scope: !3470, file: !3471, line: 60, baseType: !3469, size: 32, offset: 320)
!3569 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !3470, file: !3471, line: 61, baseType: !202, size: 288, offset: 352)
!3570 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !3470, file: !3471, line: 62, baseType: !377, size: 32, offset: 640)
!3571 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !3470, file: !3471, line: 63, baseType: !338, size: 32, offset: 672)
!3572 = !DIDerivedType(tag: DW_TAG_member, name: "fwnode", scope: !3127, file: !66, line: 948, baseType: !3483, size: 32, offset: 2624)
!3573 = !DIDerivedType(tag: DW_TAG_member, name: "devt", scope: !3127, file: !66, line: 950, baseType: !652, size: 32, offset: 2656)
!3574 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !3127, file: !66, line: 951, baseType: !236, size: 32, offset: 2688)
!3575 = !DIDerivedType(tag: DW_TAG_member, name: "devres_lock", scope: !3127, file: !66, line: 953, baseType: !217, size: 32, offset: 2720)
!3576 = !DIDerivedType(tag: DW_TAG_member, name: "devres_head", scope: !3127, file: !66, line: 954, baseType: !187, size: 64, offset: 2752)
!3577 = !DIDerivedType(tag: DW_TAG_member, name: "knode_class", scope: !3127, file: !66, line: 956, baseType: !3578, size: 128, offset: 2816)
!3578 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "klist_node", file: !3579, line: 39, size: 128, elements: !3580)
!3579 = !DIFile(filename: "./include/linux/klist.h", directory: "/home/swb/ldr-linux")
!3580 = !{!3581, !3582, !3583}
!3581 = !DIDerivedType(tag: DW_TAG_member, name: "n_klist", scope: !3578, file: !3579, line: 40, baseType: !338, size: 32)
!3582 = !DIDerivedType(tag: DW_TAG_member, name: "n_node", scope: !3578, file: !3579, line: 41, baseType: !187, size: 64, offset: 32)
!3583 = !DIDerivedType(tag: DW_TAG_member, name: "n_ref", scope: !3578, file: !3579, line: 42, baseType: !2851, size: 32, offset: 96)
!3584 = !DIDerivedType(tag: DW_TAG_member, name: "class", scope: !3127, file: !66, line: 957, baseType: !3585, size: 32, offset: 2944)
!3585 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3586, size: 32)
!3586 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "class", file: !66, line: 389, size: 512, elements: !3587)
!3587 = !{!3588, !3589, !3590, !3591, !3592, !3593, !3594, !3598, !3602, !3603, !3604, !3605, !3606, !3607, !3611, !3612}
!3588 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3586, file: !66, line: 390, baseType: !206, size: 32)
!3589 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3586, file: !66, line: 391, baseType: !182, size: 32, offset: 32)
!3590 = !DIDerivedType(tag: DW_TAG_member, name: "class_groups", scope: !3586, file: !66, line: 393, baseType: !3143, size: 32, offset: 64)
!3591 = !DIDerivedType(tag: DW_TAG_member, name: "dev_groups", scope: !3586, file: !66, line: 394, baseType: !3143, size: 32, offset: 96)
!3592 = !DIDerivedType(tag: DW_TAG_member, name: "dev_kobj", scope: !3586, file: !66, line: 395, baseType: !210, size: 32, offset: 128)
!3593 = !DIDerivedType(tag: DW_TAG_member, name: "dev_uevent", scope: !3586, file: !66, line: 397, baseType: !3176, size: 32, offset: 160)
!3594 = !DIDerivedType(tag: DW_TAG_member, name: "devnode", scope: !3586, file: !66, line: 398, baseType: !3595, size: 32, offset: 192)
!3595 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3596, size: 32)
!3596 = !DISubroutineType(types: !3597)
!3597 = !{!271, !3130, !3183}
!3598 = !DIDerivedType(tag: DW_TAG_member, name: "class_release", scope: !3586, file: !66, line: 400, baseType: !3599, size: 32, offset: 224)
!3599 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3600, size: 32)
!3600 = !DISubroutineType(types: !3601)
!3601 = !{null, !3585}
!3602 = !DIDerivedType(tag: DW_TAG_member, name: "dev_release", scope: !3586, file: !66, line: 401, baseType: !3187, size: 32, offset: 256)
!3603 = !DIDerivedType(tag: DW_TAG_member, name: "suspend", scope: !3586, file: !66, line: 403, baseType: !3275, size: 32, offset: 288)
!3604 = !DIDerivedType(tag: DW_TAG_member, name: "resume", scope: !3586, file: !66, line: 404, baseType: !3196, size: 32, offset: 320)
!3605 = !DIDerivedType(tag: DW_TAG_member, name: "shutdown_pre", scope: !3586, file: !66, line: 405, baseType: !3196, size: 32, offset: 352)
!3606 = !DIDerivedType(tag: DW_TAG_member, name: "ns_type", scope: !3586, file: !66, line: 407, baseType: !323, size: 32, offset: 384)
!3607 = !DIDerivedType(tag: DW_TAG_member, name: "namespace", scope: !3586, file: !66, line: 408, baseType: !3608, size: 32, offset: 416)
!3608 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3609, size: 32)
!3609 = !DISubroutineType(types: !3610)
!3610 = !{!343, !3130}
!3611 = !DIDerivedType(tag: DW_TAG_member, name: "pm", scope: !3586, file: !66, line: 410, baseType: !3191, size: 32, offset: 448)
!3612 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !3586, file: !66, line: 412, baseType: !3303, size: 32, offset: 480)
!3613 = !DIDerivedType(tag: DW_TAG_member, name: "groups", scope: !3127, file: !66, line: 958, baseType: !3143, size: 32, offset: 2976)
!3614 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !3127, file: !66, line: 960, baseType: !3187, size: 32, offset: 3008)
!3615 = !DIDerivedType(tag: DW_TAG_member, name: "iommu_group", scope: !3127, file: !66, line: 961, baseType: !3616, size: 32, offset: 3040)
!3616 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3617, size: 32)
!3617 = !DICompositeType(tag: DW_TAG_structure_type, name: "iommu_group", file: !66, line: 43, flags: DIFlagFwdDecl)
!3618 = !DIDerivedType(tag: DW_TAG_member, name: "iommu_fwspec", scope: !3127, file: !66, line: 962, baseType: !3619, size: 32, offset: 3072)
!3619 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3620, size: 32)
!3620 = !DICompositeType(tag: DW_TAG_structure_type, name: "iommu_fwspec", file: !66, line: 44, flags: DIFlagFwdDecl)
!3621 = !DIDerivedType(tag: DW_TAG_member, name: "offline_disabled", scope: !3127, file: !66, line: 964, baseType: !332, size: 1, offset: 3104, flags: DIFlagBitField, extraData: i64 3104)
!3622 = !DIDerivedType(tag: DW_TAG_member, name: "offline", scope: !3127, file: !66, line: 965, baseType: !332, size: 1, offset: 3105, flags: DIFlagBitField, extraData: i64 3104)
!3623 = !DIDerivedType(tag: DW_TAG_member, name: "of_node_reused", scope: !3127, file: !66, line: 966, baseType: !332, size: 1, offset: 3106, flags: DIFlagBitField, extraData: i64 3104)
!3624 = !DIDerivedType(tag: DW_TAG_member, name: "nr", scope: !3062, file: !123, line: 585, baseType: !181, size: 32, offset: 3648)
!3625 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3062, file: !123, line: 586, baseType: !3626, size: 384, offset: 3680)
!3626 = !DICompositeType(tag: DW_TAG_array_type, baseType: !195, size: 384, elements: !3627)
!3627 = !{!3628}
!3628 = !DISubrange(count: 48)
!3629 = !DIDerivedType(tag: DW_TAG_member, name: "dev_released", scope: !3062, file: !123, line: 587, baseType: !1265, size: 128, offset: 4064)
!3630 = !DIDerivedType(tag: DW_TAG_member, name: "userspace_clients_lock", scope: !3062, file: !123, line: 589, baseType: !476, size: 160, offset: 4192)
!3631 = !DIDerivedType(tag: DW_TAG_member, name: "userspace_clients", scope: !3062, file: !123, line: 590, baseType: !187, size: 64, offset: 4352)
!3632 = !DIDerivedType(tag: DW_TAG_member, name: "bus_recovery_info", scope: !3062, file: !123, line: 592, baseType: !3633, size: 32, offset: 4416)
!3633 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3634, size: 32)
!3634 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_bus_recovery_info", file: !123, line: 501, size: 256, elements: !3635)
!3635 = !{!3636, !3637, !3638, !3642, !3643, !3647, !3648, !3649}
!3636 = !DIDerivedType(tag: DW_TAG_member, name: "recover_bus", scope: !3634, file: !123, line: 502, baseType: !3058, size: 32)
!3637 = !DIDerivedType(tag: DW_TAG_member, name: "get_scl", scope: !3634, file: !123, line: 504, baseType: !3058, size: 32, offset: 32)
!3638 = !DIDerivedType(tag: DW_TAG_member, name: "set_scl", scope: !3634, file: !123, line: 505, baseType: !3639, size: 32, offset: 64)
!3639 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3640, size: 32)
!3640 = !DISubroutineType(types: !3641)
!3641 = !{null, !3061, !181}
!3642 = !DIDerivedType(tag: DW_TAG_member, name: "get_sda", scope: !3634, file: !123, line: 506, baseType: !3058, size: 32, offset: 96)
!3643 = !DIDerivedType(tag: DW_TAG_member, name: "prepare_recovery", scope: !3634, file: !123, line: 508, baseType: !3644, size: 32, offset: 128)
!3644 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3645, size: 32)
!3645 = !DISubroutineType(types: !3646)
!3646 = !{null, !3061}
!3647 = !DIDerivedType(tag: DW_TAG_member, name: "unprepare_recovery", scope: !3634, file: !123, line: 509, baseType: !3644, size: 32, offset: 160)
!3648 = !DIDerivedType(tag: DW_TAG_member, name: "scl_gpio", scope: !3634, file: !123, line: 512, baseType: !181, size: 32, offset: 192)
!3649 = !DIDerivedType(tag: DW_TAG_member, name: "sda_gpio", scope: !3634, file: !123, line: 513, baseType: !181, size: 32, offset: 224)
!3650 = !DIDerivedType(tag: DW_TAG_member, name: "quirks", scope: !3062, file: !123, line: 593, baseType: !3651, size: 32, offset: 4448)
!3651 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3652, size: 32)
!3652 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3653)
!3653 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_adapter_quirks", file: !123, line: 543, size: 192, elements: !3654)
!3654 = !{!3655, !3656, !3657, !3658, !3659, !3660}
!3655 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3653, file: !123, line: 544, baseType: !473, size: 64)
!3656 = !DIDerivedType(tag: DW_TAG_member, name: "max_num_msgs", scope: !3653, file: !123, line: 545, baseType: !181, size: 32, offset: 64)
!3657 = !DIDerivedType(tag: DW_TAG_member, name: "max_write_len", scope: !3653, file: !123, line: 546, baseType: !242, size: 16, offset: 96)
!3658 = !DIDerivedType(tag: DW_TAG_member, name: "max_read_len", scope: !3653, file: !123, line: 547, baseType: !242, size: 16, offset: 112)
!3659 = !DIDerivedType(tag: DW_TAG_member, name: "max_comb_1st_msg_len", scope: !3653, file: !123, line: 548, baseType: !242, size: 16, offset: 128)
!3660 = !DIDerivedType(tag: DW_TAG_member, name: "max_comb_2nd_msg_len", scope: !3653, file: !123, line: 549, baseType: !242, size: 16, offset: 144)
!3661 = !DIDerivedType(tag: DW_TAG_member, name: "host_notify_domain", scope: !3062, file: !123, line: 595, baseType: !3662, size: 32, offset: 4480)
!3662 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3663, size: 32)
!3663 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_domain", file: !92, line: 152, size: 512, elements: !3664)
!3664 = !{!3665, !3666, !3667, !3818, !3819, !3820, !3821, !3822, !3823, !3967, !3968, !3969, !3970, !3971, !3972}
!3665 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !3663, file: !92, line: 153, baseType: !187, size: 64)
!3666 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3663, file: !92, line: 154, baseType: !206, size: 32, offset: 64)
!3667 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !3663, file: !92, line: 155, baseType: !3668, size: 32, offset: 96)
!3668 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3669, size: 32)
!3669 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3670)
!3670 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_domain_ops", file: !92, line: 98, size: 320, elements: !3671)
!3671 = !{!3672, !3676, !3687, !3692, !3696, !3703, !3707, !3711, !3813, !3814}
!3672 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !3670, file: !92, line: 99, baseType: !3673, size: 32)
!3673 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3674, size: 32)
!3674 = !DISubroutineType(types: !3675)
!3675 = !{!181, !3662, !3469, !91}
!3676 = !DIDerivedType(tag: DW_TAG_member, name: "select", scope: !3670, file: !92, line: 101, baseType: !3677, size: 32, offset: 32)
!3677 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3678, size: 32)
!3678 = !DISubroutineType(types: !3679)
!3679 = !{!181, !3662, !3680, !91}
!3680 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3681, size: 32)
!3681 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_fwspec", file: !92, line: 60, size: 576, elements: !3682)
!3682 = !{!3683, !3684, !3685}
!3683 = !DIDerivedType(tag: DW_TAG_member, name: "fwnode", scope: !3681, file: !92, line: 61, baseType: !3483, size: 32)
!3684 = !DIDerivedType(tag: DW_TAG_member, name: "param_count", scope: !3681, file: !92, line: 62, baseType: !181, size: 32, offset: 32)
!3685 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !3681, file: !92, line: 63, baseType: !3686, size: 512, offset: 64)
!3686 = !DICompositeType(tag: DW_TAG_array_type, baseType: !236, size: 512, elements: !1593)
!3687 = !DIDerivedType(tag: DW_TAG_member, name: "map", scope: !3670, file: !92, line: 103, baseType: !3688, size: 32, offset: 64)
!3688 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3689, size: 32)
!3689 = !DISubroutineType(types: !3690)
!3690 = !{!181, !3662, !7, !3691}
!3691 = !DIDerivedType(tag: DW_TAG_typedef, name: "irq_hw_number_t", file: !188, line: 173, baseType: !377)
!3692 = !DIDerivedType(tag: DW_TAG_member, name: "unmap", scope: !3670, file: !92, line: 104, baseType: !3693, size: 32, offset: 96)
!3693 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3694, size: 32)
!3694 = !DISubroutineType(types: !3695)
!3695 = !{null, !3662, !7}
!3696 = !DIDerivedType(tag: DW_TAG_member, name: "xlate", scope: !3670, file: !92, line: 105, baseType: !3697, size: 32, offset: 128)
!3697 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3698, size: 32)
!3698 = !DISubroutineType(types: !3699)
!3699 = !{!181, !3662, !3469, !3700, !7, !3702, !2263}
!3700 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3701, size: 32)
!3701 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !236)
!3702 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !377, size: 32)
!3703 = !DIDerivedType(tag: DW_TAG_member, name: "alloc", scope: !3670, file: !92, line: 111, baseType: !3704, size: 32, offset: 160)
!3704 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3705, size: 32)
!3705 = !DISubroutineType(types: !3706)
!3706 = !{!181, !3662, !7, !7, !338}
!3707 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !3670, file: !92, line: 113, baseType: !3708, size: 32, offset: 192)
!3708 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3709, size: 32)
!3709 = !DISubroutineType(types: !3710)
!3710 = !{null, !3662, !7, !7}
!3711 = !DIDerivedType(tag: DW_TAG_member, name: "activate", scope: !3670, file: !92, line: 115, baseType: !3712, size: 32, offset: 224)
!3712 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3713, size: 32)
!3713 = !DISubroutineType(types: !3714)
!3714 = !{null, !3662, !3715}
!3715 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3716, size: 32)
!3716 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_data", file: !109, line: 177, size: 256, elements: !3717)
!3717 = !{!3718, !3719, !3720, !3721, !3732, !3810, !3811, !3812}
!3718 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !3716, file: !109, line: 178, baseType: !236, size: 32)
!3719 = !DIDerivedType(tag: DW_TAG_member, name: "irq", scope: !3716, file: !109, line: 179, baseType: !7, size: 32, offset: 32)
!3720 = !DIDerivedType(tag: DW_TAG_member, name: "hwirq", scope: !3716, file: !109, line: 180, baseType: !377, size: 32, offset: 64)
!3721 = !DIDerivedType(tag: DW_TAG_member, name: "common", scope: !3716, file: !109, line: 181, baseType: !3722, size: 32, offset: 96)
!3722 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3723, size: 32)
!3723 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_common_data", file: !109, line: 147, size: 160, elements: !3724)
!3724 = !{!3725, !3726, !3727, !3730, !3731}
!3725 = !DIDerivedType(tag: DW_TAG_member, name: "state_use_accessors", scope: !3723, file: !109, line: 148, baseType: !7, size: 32)
!3726 = !DIDerivedType(tag: DW_TAG_member, name: "handler_data", scope: !3723, file: !109, line: 152, baseType: !338, size: 32, offset: 32)
!3727 = !DIDerivedType(tag: DW_TAG_member, name: "msi_desc", scope: !3723, file: !109, line: 153, baseType: !3728, size: 32, offset: 64)
!3728 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3729, size: 32)
!3729 = !DICompositeType(tag: DW_TAG_structure_type, name: "msi_desc", file: !109, line: 129, flags: DIFlagFwdDecl)
!3730 = !DIDerivedType(tag: DW_TAG_member, name: "affinity", scope: !3723, file: !109, line: 154, baseType: !1236, size: 32, offset: 96)
!3731 = !DIDerivedType(tag: DW_TAG_member, name: "effective_affinity", scope: !3723, file: !109, line: 156, baseType: !1236, size: 32, offset: 128)
!3732 = !DIDerivedType(tag: DW_TAG_member, name: "chip", scope: !3716, file: !109, line: 182, baseType: !3733, size: 32, offset: 128)
!3733 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3734, size: 32)
!3734 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_chip", file: !109, line: 434, size: 1088, elements: !3735)
!3735 = !{!3736, !3737, !3738, !3742, !3746, !3747, !3748, !3749, !3750, !3751, !3752, !3753, !3759, !3763, !3767, !3768, !3769, !3770, !3771, !3772, !3773, !3774, !3775, !3776, !3780, !3781, !3782, !3788, !3789, !3793, !3797, !3801, !3805, !3809}
!3736 = !DIDerivedType(tag: DW_TAG_member, name: "parent_device", scope: !3734, file: !109, line: 435, baseType: !3130, size: 32)
!3737 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3734, file: !109, line: 436, baseType: !206, size: 32, offset: 32)
!3738 = !DIDerivedType(tag: DW_TAG_member, name: "irq_startup", scope: !3734, file: !109, line: 437, baseType: !3739, size: 32, offset: 64)
!3739 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3740, size: 32)
!3740 = !DISubroutineType(types: !3741)
!3741 = !{!7, !3715}
!3742 = !DIDerivedType(tag: DW_TAG_member, name: "irq_shutdown", scope: !3734, file: !109, line: 438, baseType: !3743, size: 32, offset: 96)
!3743 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3744, size: 32)
!3744 = !DISubroutineType(types: !3745)
!3745 = !{null, !3715}
!3746 = !DIDerivedType(tag: DW_TAG_member, name: "irq_enable", scope: !3734, file: !109, line: 439, baseType: !3743, size: 32, offset: 128)
!3747 = !DIDerivedType(tag: DW_TAG_member, name: "irq_disable", scope: !3734, file: !109, line: 440, baseType: !3743, size: 32, offset: 160)
!3748 = !DIDerivedType(tag: DW_TAG_member, name: "irq_ack", scope: !3734, file: !109, line: 442, baseType: !3743, size: 32, offset: 192)
!3749 = !DIDerivedType(tag: DW_TAG_member, name: "irq_mask", scope: !3734, file: !109, line: 443, baseType: !3743, size: 32, offset: 224)
!3750 = !DIDerivedType(tag: DW_TAG_member, name: "irq_mask_ack", scope: !3734, file: !109, line: 444, baseType: !3743, size: 32, offset: 256)
!3751 = !DIDerivedType(tag: DW_TAG_member, name: "irq_unmask", scope: !3734, file: !109, line: 445, baseType: !3743, size: 32, offset: 288)
!3752 = !DIDerivedType(tag: DW_TAG_member, name: "irq_eoi", scope: !3734, file: !109, line: 446, baseType: !3743, size: 32, offset: 320)
!3753 = !DIDerivedType(tag: DW_TAG_member, name: "irq_set_affinity", scope: !3734, file: !109, line: 448, baseType: !3754, size: 32, offset: 352)
!3754 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3755, size: 32)
!3755 = !DISubroutineType(types: !3756)
!3756 = !{!181, !3715, !3757, !332}
!3757 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3758, size: 32)
!3758 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1103)
!3759 = !DIDerivedType(tag: DW_TAG_member, name: "irq_retrigger", scope: !3734, file: !109, line: 449, baseType: !3760, size: 32, offset: 384)
!3760 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3761, size: 32)
!3761 = !DISubroutineType(types: !3762)
!3762 = !{!181, !3715}
!3763 = !DIDerivedType(tag: DW_TAG_member, name: "irq_set_type", scope: !3734, file: !109, line: 450, baseType: !3764, size: 32, offset: 416)
!3764 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3765, size: 32)
!3765 = !DISubroutineType(types: !3766)
!3766 = !{!181, !3715, !7}
!3767 = !DIDerivedType(tag: DW_TAG_member, name: "irq_set_wake", scope: !3734, file: !109, line: 451, baseType: !3764, size: 32, offset: 448)
!3768 = !DIDerivedType(tag: DW_TAG_member, name: "irq_bus_lock", scope: !3734, file: !109, line: 453, baseType: !3743, size: 32, offset: 480)
!3769 = !DIDerivedType(tag: DW_TAG_member, name: "irq_bus_sync_unlock", scope: !3734, file: !109, line: 454, baseType: !3743, size: 32, offset: 512)
!3770 = !DIDerivedType(tag: DW_TAG_member, name: "irq_cpu_online", scope: !3734, file: !109, line: 456, baseType: !3743, size: 32, offset: 544)
!3771 = !DIDerivedType(tag: DW_TAG_member, name: "irq_cpu_offline", scope: !3734, file: !109, line: 457, baseType: !3743, size: 32, offset: 576)
!3772 = !DIDerivedType(tag: DW_TAG_member, name: "irq_suspend", scope: !3734, file: !109, line: 459, baseType: !3743, size: 32, offset: 608)
!3773 = !DIDerivedType(tag: DW_TAG_member, name: "irq_resume", scope: !3734, file: !109, line: 460, baseType: !3743, size: 32, offset: 640)
!3774 = !DIDerivedType(tag: DW_TAG_member, name: "irq_pm_shutdown", scope: !3734, file: !109, line: 461, baseType: !3743, size: 32, offset: 672)
!3775 = !DIDerivedType(tag: DW_TAG_member, name: "irq_calc_mask", scope: !3734, file: !109, line: 463, baseType: !3743, size: 32, offset: 704)
!3776 = !DIDerivedType(tag: DW_TAG_member, name: "irq_print_chip", scope: !3734, file: !109, line: 465, baseType: !3777, size: 32, offset: 736)
!3777 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3778, size: 32)
!3778 = !DISubroutineType(types: !3779)
!3779 = !{null, !3715, !458}
!3780 = !DIDerivedType(tag: DW_TAG_member, name: "irq_request_resources", scope: !3734, file: !109, line: 466, baseType: !3760, size: 32, offset: 768)
!3781 = !DIDerivedType(tag: DW_TAG_member, name: "irq_release_resources", scope: !3734, file: !109, line: 467, baseType: !3743, size: 32, offset: 800)
!3782 = !DIDerivedType(tag: DW_TAG_member, name: "irq_compose_msi_msg", scope: !3734, file: !109, line: 469, baseType: !3783, size: 32, offset: 832)
!3783 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3784, size: 32)
!3784 = !DISubroutineType(types: !3785)
!3785 = !{null, !3715, !3786}
!3786 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3787, size: 32)
!3787 = !DICompositeType(tag: DW_TAG_structure_type, name: "msi_msg", file: !109, line: 34, flags: DIFlagFwdDecl)
!3788 = !DIDerivedType(tag: DW_TAG_member, name: "irq_write_msi_msg", scope: !3734, file: !109, line: 470, baseType: !3783, size: 32, offset: 864)
!3789 = !DIDerivedType(tag: DW_TAG_member, name: "irq_get_irqchip_state", scope: !3734, file: !109, line: 472, baseType: !3790, size: 32, offset: 896)
!3790 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3791, size: 32)
!3791 = !DISubroutineType(types: !3792)
!3792 = !{!181, !3715, !101, !1920}
!3793 = !DIDerivedType(tag: DW_TAG_member, name: "irq_set_irqchip_state", scope: !3734, file: !109, line: 473, baseType: !3794, size: 32, offset: 928)
!3794 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3795, size: 32)
!3795 = !DISubroutineType(types: !3796)
!3796 = !{!181, !3715, !101, !332}
!3797 = !DIDerivedType(tag: DW_TAG_member, name: "irq_set_vcpu_affinity", scope: !3734, file: !109, line: 475, baseType: !3798, size: 32, offset: 960)
!3798 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3799, size: 32)
!3799 = !DISubroutineType(types: !3800)
!3800 = !{!181, !3715, !338}
!3801 = !DIDerivedType(tag: DW_TAG_member, name: "ipi_send_single", scope: !3734, file: !109, line: 477, baseType: !3802, size: 32, offset: 992)
!3802 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3803, size: 32)
!3803 = !DISubroutineType(types: !3804)
!3804 = !{null, !3715, !7}
!3805 = !DIDerivedType(tag: DW_TAG_member, name: "ipi_send_mask", scope: !3734, file: !109, line: 478, baseType: !3806, size: 32, offset: 1024)
!3806 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3807, size: 32)
!3807 = !DISubroutineType(types: !3808)
!3808 = !{null, !3715, !3757}
!3809 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3734, file: !109, line: 480, baseType: !377, size: 32, offset: 1056)
!3810 = !DIDerivedType(tag: DW_TAG_member, name: "domain", scope: !3716, file: !109, line: 183, baseType: !3662, size: 32, offset: 160)
!3811 = !DIDerivedType(tag: DW_TAG_member, name: "parent_data", scope: !3716, file: !109, line: 185, baseType: !3715, size: 32, offset: 192)
!3812 = !DIDerivedType(tag: DW_TAG_member, name: "chip_data", scope: !3716, file: !109, line: 187, baseType: !338, size: 32, offset: 224)
!3813 = !DIDerivedType(tag: DW_TAG_member, name: "deactivate", scope: !3670, file: !92, line: 116, baseType: !3712, size: 32, offset: 256)
!3814 = !DIDerivedType(tag: DW_TAG_member, name: "translate", scope: !3670, file: !92, line: 117, baseType: !3815, size: 32, offset: 288)
!3815 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3816, size: 32)
!3816 = !DISubroutineType(types: !3817)
!3817 = !{!181, !3662, !3680, !3702, !2263}
!3818 = !DIDerivedType(tag: DW_TAG_member, name: "host_data", scope: !3663, file: !92, line: 156, baseType: !338, size: 32, offset: 128)
!3819 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3663, file: !92, line: 157, baseType: !7, size: 32, offset: 160)
!3820 = !DIDerivedType(tag: DW_TAG_member, name: "mapcount", scope: !3663, file: !92, line: 158, baseType: !7, size: 32, offset: 192)
!3821 = !DIDerivedType(tag: DW_TAG_member, name: "fwnode", scope: !3663, file: !92, line: 161, baseType: !3483, size: 32, offset: 224)
!3822 = !DIDerivedType(tag: DW_TAG_member, name: "bus_token", scope: !3663, file: !92, line: 162, baseType: !91, size: 32, offset: 256)
!3823 = !DIDerivedType(tag: DW_TAG_member, name: "gc", scope: !3663, file: !92, line: 163, baseType: !3824, size: 32, offset: 288)
!3824 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3825, size: 32)
!3825 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_domain_chip_generic", file: !109, line: 1005, size: 160, elements: !3826)
!3826 = !{!3827, !3828, !3829, !3830, !3831, !3832}
!3827 = !DIDerivedType(tag: DW_TAG_member, name: "irqs_per_chip", scope: !3825, file: !109, line: 1006, baseType: !7, size: 32)
!3828 = !DIDerivedType(tag: DW_TAG_member, name: "num_chips", scope: !3825, file: !109, line: 1007, baseType: !7, size: 32, offset: 32)
!3829 = !DIDerivedType(tag: DW_TAG_member, name: "irq_flags_to_clear", scope: !3825, file: !109, line: 1008, baseType: !7, size: 32, offset: 64)
!3830 = !DIDerivedType(tag: DW_TAG_member, name: "irq_flags_to_set", scope: !3825, file: !109, line: 1009, baseType: !7, size: 32, offset: 96)
!3831 = !DIDerivedType(tag: DW_TAG_member, name: "gc_flags", scope: !3825, file: !109, line: 1010, baseType: !108, size: 32, offset: 128)
!3832 = !DIDerivedType(tag: DW_TAG_member, name: "gc", scope: !3825, file: !109, line: 1011, baseType: !3833, offset: 160)
!3833 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3834, elements: !1586)
!3834 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3835, size: 32)
!3835 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_chip_generic", file: !109, line: 955, size: 640, elements: !3836)
!3836 = !{!3837, !3838, !3839, !3843, !3847, !3851, !3852, !3853, !3854, !3855, !3856, !3857, !3858, !3859, !3860, !3861, !3862, !3863, !3864, !3865}
!3837 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3835, file: !109, line: 956, baseType: !950, size: 32)
!3838 = !DIDerivedType(tag: DW_TAG_member, name: "reg_base", scope: !3835, file: !109, line: 957, baseType: !338, size: 32, offset: 32)
!3839 = !DIDerivedType(tag: DW_TAG_member, name: "reg_readl", scope: !3835, file: !109, line: 958, baseType: !3840, size: 32, offset: 64)
!3840 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3841, size: 32)
!3841 = !DISubroutineType(types: !3842)
!3842 = !{!236, !338}
!3843 = !DIDerivedType(tag: DW_TAG_member, name: "reg_writel", scope: !3835, file: !109, line: 959, baseType: !3844, size: 32, offset: 96)
!3844 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3845, size: 32)
!3845 = !DISubroutineType(types: !3846)
!3846 = !{null, !236, !338}
!3847 = !DIDerivedType(tag: DW_TAG_member, name: "suspend", scope: !3835, file: !109, line: 960, baseType: !3848, size: 32, offset: 128)
!3848 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3849, size: 32)
!3849 = !DISubroutineType(types: !3850)
!3850 = !{null, !3834}
!3851 = !DIDerivedType(tag: DW_TAG_member, name: "resume", scope: !3835, file: !109, line: 961, baseType: !3848, size: 32, offset: 160)
!3852 = !DIDerivedType(tag: DW_TAG_member, name: "irq_base", scope: !3835, file: !109, line: 962, baseType: !7, size: 32, offset: 192)
!3853 = !DIDerivedType(tag: DW_TAG_member, name: "irq_cnt", scope: !3835, file: !109, line: 963, baseType: !7, size: 32, offset: 224)
!3854 = !DIDerivedType(tag: DW_TAG_member, name: "mask_cache", scope: !3835, file: !109, line: 964, baseType: !236, size: 32, offset: 256)
!3855 = !DIDerivedType(tag: DW_TAG_member, name: "type_cache", scope: !3835, file: !109, line: 965, baseType: !236, size: 32, offset: 288)
!3856 = !DIDerivedType(tag: DW_TAG_member, name: "polarity_cache", scope: !3835, file: !109, line: 966, baseType: !236, size: 32, offset: 320)
!3857 = !DIDerivedType(tag: DW_TAG_member, name: "wake_enabled", scope: !3835, file: !109, line: 967, baseType: !236, size: 32, offset: 352)
!3858 = !DIDerivedType(tag: DW_TAG_member, name: "wake_active", scope: !3835, file: !109, line: 968, baseType: !236, size: 32, offset: 384)
!3859 = !DIDerivedType(tag: DW_TAG_member, name: "num_ct", scope: !3835, file: !109, line: 969, baseType: !7, size: 32, offset: 416)
!3860 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !3835, file: !109, line: 970, baseType: !338, size: 32, offset: 448)
!3861 = !DIDerivedType(tag: DW_TAG_member, name: "installed", scope: !3835, file: !109, line: 971, baseType: !377, size: 32, offset: 480)
!3862 = !DIDerivedType(tag: DW_TAG_member, name: "unused", scope: !3835, file: !109, line: 972, baseType: !377, size: 32, offset: 512)
!3863 = !DIDerivedType(tag: DW_TAG_member, name: "domain", scope: !3835, file: !109, line: 973, baseType: !3662, size: 32, offset: 544)
!3864 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !3835, file: !109, line: 974, baseType: !187, size: 64, offset: 576)
!3865 = !DIDerivedType(tag: DW_TAG_member, name: "chip_types", scope: !3835, file: !109, line: 975, baseType: !3866, offset: 640)
!3866 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3867, elements: !1586)
!3867 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_chip_type", file: !109, line: 913, size: 1440, elements: !3868)
!3868 = !{!3869, !3870, !3880, !3964, !3965, !3966}
!3869 = !DIDerivedType(tag: DW_TAG_member, name: "chip", scope: !3867, file: !109, line: 914, baseType: !3734, size: 1088)
!3870 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !3867, file: !109, line: 915, baseType: !3871, size: 224, offset: 1088)
!3871 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_chip_regs", file: !109, line: 890, size: 224, elements: !3872)
!3872 = !{!3873, !3874, !3875, !3876, !3877, !3878, !3879}
!3873 = !DIDerivedType(tag: DW_TAG_member, name: "enable", scope: !3871, file: !109, line: 891, baseType: !377, size: 32)
!3874 = !DIDerivedType(tag: DW_TAG_member, name: "disable", scope: !3871, file: !109, line: 892, baseType: !377, size: 32, offset: 32)
!3875 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !3871, file: !109, line: 893, baseType: !377, size: 32, offset: 64)
!3876 = !DIDerivedType(tag: DW_TAG_member, name: "ack", scope: !3871, file: !109, line: 894, baseType: !377, size: 32, offset: 96)
!3877 = !DIDerivedType(tag: DW_TAG_member, name: "eoi", scope: !3871, file: !109, line: 895, baseType: !377, size: 32, offset: 128)
!3878 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3871, file: !109, line: 896, baseType: !377, size: 32, offset: 160)
!3879 = !DIDerivedType(tag: DW_TAG_member, name: "polarity", scope: !3871, file: !109, line: 897, baseType: !377, size: 32, offset: 192)
!3880 = !DIDerivedType(tag: DW_TAG_member, name: "handler", scope: !3867, file: !109, line: 916, baseType: !3881, size: 32, offset: 1312)
!3881 = !DIDerivedType(tag: DW_TAG_typedef, name: "irq_flow_handler_t", file: !3882, line: 12, baseType: !3883)
!3882 = !DIFile(filename: "./include/linux/irqhandler.h", directory: "/home/swb/ldr-linux")
!3883 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3884, size: 32)
!3884 = !DISubroutineType(types: !3885)
!3885 = !{null, !3886}
!3886 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3887, size: 32)
!3887 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_desc", file: !3888, line: 55, size: 2048, align: 512, elements: !3889)
!3888 = !DIFile(filename: "./include/linux/irqdesc.h", directory: "/home/swb/ldr-linux")
!3889 = !{!3890, !3891, !3892, !3893, !3894, !3918, !3919, !3920, !3921, !3922, !3923, !3924, !3925, !3926, !3927, !3928, !3930, !3931, !3932, !3950, !3951, !3952, !3953, !3954, !3955, !3956, !3957, !3958, !3959, !3960, !3961, !3962, !3963}
!3890 = !DIDerivedType(tag: DW_TAG_member, name: "irq_common_data", scope: !3887, file: !3888, line: 56, baseType: !3723, size: 160)
!3891 = !DIDerivedType(tag: DW_TAG_member, name: "irq_data", scope: !3887, file: !3888, line: 57, baseType: !3716, size: 256, offset: 160)
!3892 = !DIDerivedType(tag: DW_TAG_member, name: "kstat_irqs", scope: !3887, file: !3888, line: 58, baseType: !2263, size: 32, offset: 416)
!3893 = !DIDerivedType(tag: DW_TAG_member, name: "handle_irq", scope: !3887, file: !3888, line: 59, baseType: !3881, size: 32, offset: 448)
!3894 = !DIDerivedType(tag: DW_TAG_member, name: "action", scope: !3887, file: !3888, line: 63, baseType: !3895, size: 32, offset: 480)
!3895 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3896, size: 32)
!3896 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irqaction", file: !102, line: 112, size: 512, align: 512, elements: !3897)
!3897 = !{!3898, !3904, !3905, !3906, !3907, !3908, !3909, !3910, !3911, !3912, !3913, !3914, !3915}
!3898 = !DIDerivedType(tag: DW_TAG_member, name: "handler", scope: !3896, file: !102, line: 113, baseType: !3899, size: 32)
!3899 = !DIDerivedType(tag: DW_TAG_typedef, name: "irq_handler_t", file: !102, line: 94, baseType: !3900)
!3900 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3901, size: 32)
!3901 = !DISubroutineType(types: !3902)
!3902 = !{!3903, !181, !338}
!3903 = !DIDerivedType(tag: DW_TAG_typedef, name: "irqreturn_t", file: !117, line: 17, baseType: !116)
!3904 = !DIDerivedType(tag: DW_TAG_member, name: "dev_id", scope: !3896, file: !102, line: 114, baseType: !338, size: 32, offset: 32)
!3905 = !DIDerivedType(tag: DW_TAG_member, name: "percpu_dev_id", scope: !3896, file: !102, line: 115, baseType: !338, size: 32, offset: 64)
!3906 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !3896, file: !102, line: 116, baseType: !3895, size: 32, offset: 96)
!3907 = !DIDerivedType(tag: DW_TAG_member, name: "thread_fn", scope: !3896, file: !102, line: 117, baseType: !3899, size: 32, offset: 128)
!3908 = !DIDerivedType(tag: DW_TAG_member, name: "thread", scope: !3896, file: !102, line: 118, baseType: !953, size: 32, offset: 160)
!3909 = !DIDerivedType(tag: DW_TAG_member, name: "secondary", scope: !3896, file: !102, line: 119, baseType: !3895, size: 32, offset: 192)
!3910 = !DIDerivedType(tag: DW_TAG_member, name: "irq", scope: !3896, file: !102, line: 120, baseType: !7, size: 32, offset: 224)
!3911 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3896, file: !102, line: 121, baseType: !7, size: 32, offset: 256)
!3912 = !DIDerivedType(tag: DW_TAG_member, name: "thread_flags", scope: !3896, file: !102, line: 122, baseType: !377, size: 32, offset: 288)
!3913 = !DIDerivedType(tag: DW_TAG_member, name: "thread_mask", scope: !3896, file: !102, line: 123, baseType: !377, size: 32, offset: 320)
!3914 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3896, file: !102, line: 124, baseType: !206, size: 32, offset: 352)
!3915 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !3896, file: !102, line: 125, baseType: !3916, size: 32, offset: 384)
!3916 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3917, size: 32)
!3917 = !DICompositeType(tag: DW_TAG_structure_type, name: "proc_dir_entry", file: !102, line: 125, flags: DIFlagFwdDecl)
!3918 = !DIDerivedType(tag: DW_TAG_member, name: "status_use_accessors", scope: !3887, file: !3888, line: 64, baseType: !7, size: 32, offset: 512)
!3919 = !DIDerivedType(tag: DW_TAG_member, name: "core_internal_state__do_not_mess_with_it", scope: !3887, file: !3888, line: 65, baseType: !7, size: 32, offset: 544)
!3920 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !3887, file: !3888, line: 66, baseType: !7, size: 32, offset: 576)
!3921 = !DIDerivedType(tag: DW_TAG_member, name: "wake_depth", scope: !3887, file: !3888, line: 67, baseType: !7, size: 32, offset: 608)
!3922 = !DIDerivedType(tag: DW_TAG_member, name: "irq_count", scope: !3887, file: !3888, line: 68, baseType: !7, size: 32, offset: 640)
!3923 = !DIDerivedType(tag: DW_TAG_member, name: "last_unhandled", scope: !3887, file: !3888, line: 69, baseType: !377, size: 32, offset: 672)
!3924 = !DIDerivedType(tag: DW_TAG_member, name: "irqs_unhandled", scope: !3887, file: !3888, line: 70, baseType: !7, size: 32, offset: 704)
!3925 = !DIDerivedType(tag: DW_TAG_member, name: "threads_handled", scope: !3887, file: !3888, line: 71, baseType: !365, size: 32, offset: 736)
!3926 = !DIDerivedType(tag: DW_TAG_member, name: "threads_handled_last", scope: !3887, file: !3888, line: 72, baseType: !181, size: 32, offset: 768)
!3927 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3887, file: !3888, line: 73, baseType: !950, size: 32, offset: 800)
!3928 = !DIDerivedType(tag: DW_TAG_member, name: "percpu_enabled", scope: !3887, file: !3888, line: 74, baseType: !3929, size: 32, offset: 832)
!3929 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1103, size: 32)
!3930 = !DIDerivedType(tag: DW_TAG_member, name: "percpu_affinity", scope: !3887, file: !3888, line: 75, baseType: !3757, size: 32, offset: 864)
!3931 = !DIDerivedType(tag: DW_TAG_member, name: "affinity_hint", scope: !3887, file: !3888, line: 77, baseType: !3757, size: 32, offset: 896)
!3932 = !DIDerivedType(tag: DW_TAG_member, name: "affinity_notify", scope: !3887, file: !3888, line: 78, baseType: !3933, size: 32, offset: 928)
!3933 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3934, size: 32)
!3934 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "irq_affinity_notify", file: !102, line: 238, size: 256, elements: !3935)
!3935 = !{!3936, !3937, !3938, !3939, !3945}
!3936 = !DIDerivedType(tag: DW_TAG_member, name: "irq", scope: !3934, file: !102, line: 239, baseType: !7, size: 32)
!3937 = !DIDerivedType(tag: DW_TAG_member, name: "kref", scope: !3934, file: !102, line: 240, baseType: !2851, size: 32, offset: 32)
!3938 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !3934, file: !102, line: 241, baseType: !1291, size: 128, offset: 64)
!3939 = !DIDerivedType(tag: DW_TAG_member, name: "notify", scope: !3934, file: !102, line: 242, baseType: !3940, size: 32, offset: 192)
!3940 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3941, size: 32)
!3941 = !DISubroutineType(types: !3942)
!3942 = !{null, !3933, !3943}
!3943 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3944, size: 32)
!3944 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1101)
!3945 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !3934, file: !102, line: 243, baseType: !3946, size: 32, offset: 224)
!3946 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3947, size: 32)
!3947 = !DISubroutineType(types: !3948)
!3948 = !{null, !3949}
!3949 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2851, size: 32)
!3950 = !DIDerivedType(tag: DW_TAG_member, name: "threads_oneshot", scope: !3887, file: !3888, line: 83, baseType: !377, size: 32, offset: 960)
!3951 = !DIDerivedType(tag: DW_TAG_member, name: "threads_active", scope: !3887, file: !3888, line: 84, baseType: !365, size: 32, offset: 992)
!3952 = !DIDerivedType(tag: DW_TAG_member, name: "wait_for_threads", scope: !3887, file: !3888, line: 85, baseType: !1270, size: 96, offset: 1024)
!3953 = !DIDerivedType(tag: DW_TAG_member, name: "nr_actions", scope: !3887, file: !3888, line: 87, baseType: !7, size: 32, offset: 1120)
!3954 = !DIDerivedType(tag: DW_TAG_member, name: "no_suspend_depth", scope: !3887, file: !3888, line: 88, baseType: !7, size: 32, offset: 1152)
!3955 = !DIDerivedType(tag: DW_TAG_member, name: "cond_suspend_depth", scope: !3887, file: !3888, line: 89, baseType: !7, size: 32, offset: 1184)
!3956 = !DIDerivedType(tag: DW_TAG_member, name: "force_resume_depth", scope: !3887, file: !3888, line: 90, baseType: !7, size: 32, offset: 1216)
!3957 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !3887, file: !3888, line: 93, baseType: !3916, size: 32, offset: 1248)
!3958 = !DIDerivedType(tag: DW_TAG_member, name: "rcu", scope: !3887, file: !3888, line: 99, baseType: !427, size: 64, align: 32, offset: 1280)
!3959 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !3887, file: !3888, line: 100, baseType: !202, size: 288, offset: 1344)
!3960 = !DIDerivedType(tag: DW_TAG_member, name: "request_mutex", scope: !3887, file: !3888, line: 102, baseType: !476, size: 160, offset: 1632)
!3961 = !DIDerivedType(tag: DW_TAG_member, name: "parent_irq", scope: !3887, file: !3888, line: 103, baseType: !181, size: 32, offset: 1792)
!3962 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3887, file: !3888, line: 104, baseType: !182, size: 32, offset: 1824)
!3963 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3887, file: !3888, line: 105, baseType: !206, size: 32, offset: 1856)
!3964 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3867, file: !109, line: 917, baseType: !236, size: 32, offset: 1344)
!3965 = !DIDerivedType(tag: DW_TAG_member, name: "mask_cache_priv", scope: !3867, file: !109, line: 918, baseType: !236, size: 32, offset: 1376)
!3966 = !DIDerivedType(tag: DW_TAG_member, name: "mask_cache", scope: !3867, file: !109, line: 919, baseType: !1346, size: 32, offset: 1408)
!3967 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !3663, file: !92, line: 165, baseType: !3662, size: 32, offset: 320)
!3968 = !DIDerivedType(tag: DW_TAG_member, name: "hwirq_max", scope: !3663, file: !92, line: 172, baseType: !3691, size: 32, offset: 352)
!3969 = !DIDerivedType(tag: DW_TAG_member, name: "revmap_direct_max_irq", scope: !3663, file: !92, line: 173, baseType: !7, size: 32, offset: 384)
!3970 = !DIDerivedType(tag: DW_TAG_member, name: "revmap_size", scope: !3663, file: !92, line: 174, baseType: !7, size: 32, offset: 416)
!3971 = !DIDerivedType(tag: DW_TAG_member, name: "revmap_tree", scope: !3663, file: !92, line: 175, baseType: !405, size: 64, offset: 448)
!3972 = !DIDerivedType(tag: DW_TAG_member, name: "linear_revmap", scope: !3663, file: !92, line: 176, baseType: !3973, offset: 512)
!3973 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, elements: !3974)
!3974 = !{!3975}
!3975 = !DISubrange(count: -1)
!3976 = !DIDerivedType(tag: DW_TAG_member, name: "probe", scope: !3054, file: !123, line: 184, baseType: !3977, size: 32, offset: 64)
!3977 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3978, size: 32)
!3978 = !DISubroutineType(types: !3979)
!3979 = !{!181, !3980, !3993}
!3980 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3981, size: 32)
!3981 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_client", file: !123, line: 241, size: 3520, elements: !3982)
!3982 = !{!3983, !3984, !3985, !3989, !3990, !3991, !3992}
!3983 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3981, file: !123, line: 242, baseType: !243, size: 16)
!3984 = !DIDerivedType(tag: DW_TAG_member, name: "addr", scope: !3981, file: !123, line: 243, baseType: !243, size: 16, offset: 16)
!3985 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3981, file: !123, line: 246, baseType: !3986, size: 160, offset: 32)
!3986 = !DICompositeType(tag: DW_TAG_array_type, baseType: !195, size: 160, elements: !3987)
!3987 = !{!3988}
!3988 = !DISubrange(count: 20)
!3989 = !DIDerivedType(tag: DW_TAG_member, name: "adapter", scope: !3981, file: !123, line: 247, baseType: !3061, size: 32, offset: 192)
!3990 = !DIDerivedType(tag: DW_TAG_member, name: "dev", scope: !3981, file: !123, line: 248, baseType: !3127, size: 3136, offset: 256)
!3991 = !DIDerivedType(tag: DW_TAG_member, name: "irq", scope: !3981, file: !123, line: 249, baseType: !181, size: 32, offset: 3392)
!3992 = !DIDerivedType(tag: DW_TAG_member, name: "detected", scope: !3981, file: !123, line: 250, baseType: !187, size: 64, offset: 3424)
!3993 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3994, size: 32)
!3994 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3995)
!3995 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_device_id", file: !3249, line: 430, size: 192, elements: !3996)
!3996 = !{!3997, !3998}
!3997 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3995, file: !3249, line: 431, baseType: !3986, size: 160)
!3998 = !DIDerivedType(tag: DW_TAG_member, name: "driver_data", scope: !3995, file: !3249, line: 432, baseType: !3268, size: 32, offset: 160)
!3999 = !DIDerivedType(tag: DW_TAG_member, name: "remove", scope: !3054, file: !123, line: 185, baseType: !4000, size: 32, offset: 96)
!4000 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4001, size: 32)
!4001 = !DISubroutineType(types: !4002)
!4002 = !{!181, !3980}
!4003 = !DIDerivedType(tag: DW_TAG_member, name: "probe_new", scope: !3054, file: !123, line: 190, baseType: !4000, size: 32, offset: 128)
!4004 = !DIDerivedType(tag: DW_TAG_member, name: "shutdown", scope: !3054, file: !123, line: 193, baseType: !4005, size: 32, offset: 160)
!4005 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4006, size: 32)
!4006 = !DISubroutineType(types: !4007)
!4007 = !{null, !3980}
!4008 = !DIDerivedType(tag: DW_TAG_member, name: "alert", scope: !3054, file: !123, line: 202, baseType: !4009, size: 32, offset: 192)
!4009 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4010, size: 32)
!4010 = !DISubroutineType(types: !4011)
!4011 = !{null, !3980, !122, !7}
!4012 = !DIDerivedType(tag: DW_TAG_member, name: "command", scope: !3054, file: !123, line: 208, baseType: !4013, size: 32, offset: 224)
!4013 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4014, size: 32)
!4014 = !DISubroutineType(types: !4015)
!4015 = !{!181, !3980, !7, !338}
!4016 = !DIDerivedType(tag: DW_TAG_member, name: "driver", scope: !3054, file: !123, line: 210, baseType: !3237, size: 512, offset: 256)
!4017 = !DIDerivedType(tag: DW_TAG_member, name: "id_table", scope: !3054, file: !123, line: 211, baseType: !3993, size: 32, offset: 768)
!4018 = !DIDerivedType(tag: DW_TAG_member, name: "detect", scope: !3054, file: !123, line: 214, baseType: !4019, size: 32, offset: 800)
!4019 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4020, size: 32)
!4020 = !DISubroutineType(types: !4021)
!4021 = !{!181, !3980, !4022}
!4022 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4023, size: 32)
!4023 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "i2c_board_info", file: !123, line: 327, size: 448, elements: !4024)
!4024 = !{!4025, !4026, !4027, !4028, !4029, !4031, !4032, !4033, !4071, !4088, !4089}
!4025 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !4023, file: !123, line: 328, baseType: !3986, size: 160)
!4026 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4023, file: !123, line: 329, baseType: !243, size: 16, offset: 160)
!4027 = !DIDerivedType(tag: DW_TAG_member, name: "addr", scope: !4023, file: !123, line: 330, baseType: !243, size: 16, offset: 176)
!4028 = !DIDerivedType(tag: DW_TAG_member, name: "platform_data", scope: !4023, file: !123, line: 331, baseType: !338, size: 32, offset: 192)
!4029 = !DIDerivedType(tag: DW_TAG_member, name: "archdata", scope: !4023, file: !123, line: 332, baseType: !4030, size: 32, offset: 224)
!4030 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3463, size: 32)
!4031 = !DIDerivedType(tag: DW_TAG_member, name: "of_node", scope: !4023, file: !123, line: 333, baseType: !3469, size: 32, offset: 256)
!4032 = !DIDerivedType(tag: DW_TAG_member, name: "fwnode", scope: !4023, file: !123, line: 334, baseType: !3483, size: 32, offset: 288)
!4033 = !DIDerivedType(tag: DW_TAG_member, name: "properties", scope: !4023, file: !123, line: 335, baseType: !4034, size: 32, offset: 320)
!4034 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4035, size: 32)
!4035 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4036)
!4036 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "property_entry", file: !4037, line: 177, size: 192, elements: !4038)
!4037 = !DIFile(filename: "./include/linux/property.h", directory: "/home/swb/ldr-linux")
!4038 = !{!4039, !4040, !4041, !4042, !4043}
!4039 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4036, file: !4037, line: 178, baseType: !206, size: 32)
!4040 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !4036, file: !4037, line: 179, baseType: !315, size: 32, offset: 32)
!4041 = !DIDerivedType(tag: DW_TAG_member, name: "is_array", scope: !4036, file: !4037, line: 180, baseType: !332, size: 8, offset: 64)
!4042 = !DIDerivedType(tag: DW_TAG_member, name: "is_string", scope: !4036, file: !4037, line: 181, baseType: !332, size: 8, offset: 72)
!4043 = !DIDerivedType(tag: DW_TAG_member, scope: !4036, file: !4037, line: 182, baseType: !4044, size: 64, offset: 128)
!4044 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4036, file: !4037, line: 182, size: 64, elements: !4045)
!4045 = !{!4046, !4062}
!4046 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !4044, file: !4037, line: 190, baseType: !4047, size: 32)
!4047 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4044, file: !4037, line: 183, size: 32, elements: !4048)
!4048 = !{!4049, !4050, !4053, !4055, !4056, !4059}
!4049 = !DIDerivedType(tag: DW_TAG_member, name: "raw_data", scope: !4047, file: !4037, line: 184, baseType: !343, size: 32)
!4050 = !DIDerivedType(tag: DW_TAG_member, name: "u8_data", scope: !4047, file: !4037, line: 185, baseType: !4051, size: 32)
!4051 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4052, size: 32)
!4052 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1095)
!4053 = !DIDerivedType(tag: DW_TAG_member, name: "u16_data", scope: !4047, file: !4037, line: 186, baseType: !4054, size: 32)
!4054 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2934, size: 32)
!4055 = !DIDerivedType(tag: DW_TAG_member, name: "u32_data", scope: !4047, file: !4037, line: 187, baseType: !3700, size: 32)
!4056 = !DIDerivedType(tag: DW_TAG_member, name: "u64_data", scope: !4047, file: !4037, line: 188, baseType: !4057, size: 32)
!4057 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4058, size: 32)
!4058 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !473)
!4059 = !DIDerivedType(tag: DW_TAG_member, name: "str", scope: !4047, file: !4037, line: 189, baseType: !4060, size: 32)
!4060 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4061, size: 32)
!4061 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !206)
!4062 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !4044, file: !4037, line: 198, baseType: !4063, size: 64)
!4063 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4044, file: !4037, line: 191, size: 64, elements: !4064)
!4064 = !{!4065, !4066, !4067, !4068, !4069, !4070}
!4065 = !DIDerivedType(tag: DW_TAG_member, name: "raw_data", scope: !4063, file: !4037, line: 192, baseType: !474, size: 64)
!4066 = !DIDerivedType(tag: DW_TAG_member, name: "u8_data", scope: !4063, file: !4037, line: 193, baseType: !1095, size: 8)
!4067 = !DIDerivedType(tag: DW_TAG_member, name: "u16_data", scope: !4063, file: !4037, line: 194, baseType: !242, size: 16)
!4068 = !DIDerivedType(tag: DW_TAG_member, name: "u32_data", scope: !4063, file: !4037, line: 195, baseType: !236, size: 32)
!4069 = !DIDerivedType(tag: DW_TAG_member, name: "u64_data", scope: !4063, file: !4037, line: 196, baseType: !473, size: 64)
!4070 = !DIDerivedType(tag: DW_TAG_member, name: "str", scope: !4063, file: !4037, line: 197, baseType: !206, size: 32)
!4071 = !DIDerivedType(tag: DW_TAG_member, name: "resources", scope: !4023, file: !123, line: 336, baseType: !4072, size: 32, offset: 352)
!4072 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4073, size: 32)
!4073 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4074)
!4074 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "resource", file: !4075, line: 19, size: 256, elements: !4076)
!4075 = !DIFile(filename: "./include/linux/ioport.h", directory: "/home/swb/ldr-linux")
!4076 = !{!4077, !4080, !4081, !4082, !4083, !4084, !4086, !4087}
!4077 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !4074, file: !4075, line: 20, baseType: !4078, size: 32)
!4078 = !DIDerivedType(tag: DW_TAG_typedef, name: "resource_size_t", file: !188, line: 167, baseType: !4079)
!4079 = !DIDerivedType(tag: DW_TAG_typedef, name: "phys_addr_t", file: !188, line: 164, baseType: !236)
!4080 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !4074, file: !4075, line: 21, baseType: !4078, size: 32, offset: 32)
!4081 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4074, file: !4075, line: 22, baseType: !206, size: 32, offset: 64)
!4082 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4074, file: !4075, line: 23, baseType: !377, size: 32, offset: 96)
!4083 = !DIDerivedType(tag: DW_TAG_member, name: "desc", scope: !4074, file: !4075, line: 24, baseType: !377, size: 32, offset: 128)
!4084 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !4074, file: !4075, line: 25, baseType: !4085, size: 32, offset: 160)
!4085 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4074, size: 32)
!4086 = !DIDerivedType(tag: DW_TAG_member, name: "sibling", scope: !4074, file: !4075, line: 25, baseType: !4085, size: 32, offset: 192)
!4087 = !DIDerivedType(tag: DW_TAG_member, name: "child", scope: !4074, file: !4075, line: 25, baseType: !4085, size: 32, offset: 224)
!4088 = !DIDerivedType(tag: DW_TAG_member, name: "num_resources", scope: !4023, file: !123, line: 337, baseType: !7, size: 32, offset: 384)
!4089 = !DIDerivedType(tag: DW_TAG_member, name: "irq", scope: !4023, file: !123, line: 338, baseType: !181, size: 32, offset: 416)
!4090 = !DIDerivedType(tag: DW_TAG_member, name: "address_list", scope: !3054, file: !123, line: 215, baseType: !4091, size: 32, offset: 832)
!4091 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4092, size: 32)
!4092 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !243)
!4093 = !DIDerivedType(tag: DW_TAG_member, name: "clients", scope: !3054, file: !123, line: 216, baseType: !187, size: 64, offset: 864)
!4094 = !DIDerivedType(tag: DW_TAG_member, name: "disable_i2c_core_irq_mapping", scope: !3054, file: !123, line: 218, baseType: !332, size: 8, offset: 928)
!4095 = !DISubprogram(name: "devm_regulator_get", scope: !4096, file: !4096, line: 187, type: !4097, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4096 = !DIFile(filename: "./include/linux/regulator/consumer.h", directory: "/home/swb/ldr-linux")
!4097 = !DISubroutineType(types: !4098)
!4098 = !{!4099, !3130, !206}
!4099 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4100, size: 32)
!4100 = !DICompositeType(tag: DW_TAG_structure_type, name: "regulator", file: !4096, line: 160, flags: DIFlagFwdDecl)
!4101 = !DISubprogram(name: "regulator_enable", scope: !4096, file: !4096, line: 229, type: !4102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4102 = !DISubroutineType(types: !4103)
!4103 = !{!181, !4099}
!4104 = !DISubprogram(name: "dev_err", scope: !66, file: !66, line: 1289, type: !4105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4105 = !DISubroutineType(types: !4106)
!4106 = !{null, !4107, !206, null}
!4107 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4108, size: 32)
!4108 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3127)
!4109 = !DISubprogram(name: "_dev_info", scope: !66, file: !66, line: 1295, type: !4105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4110 = !DISubprogram(name: "hwmon_device_register", scope: !4111, file: !4111, line: 367, type: !4112, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4111 = !DIFile(filename: "./include/linux/hwmon.h", directory: "/home/swb/ldr-linux")
!4112 = !DISubroutineType(types: !4113)
!4113 = !{!3130, !3130}
!4114 = !DISubprogram(name: "irq_get_irq_data", scope: !109, file: !109, line: 714, type: !4115, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4115 = !DISubroutineType(types: !4116)
!4116 = !{!3715, !7}
!4117 = !DISubprogram(name: "input_allocate_polled_device", scope: !4118, file: !4118, line: 55, type: !4119, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4118 = !DIFile(filename: "./include/linux/input-polldev.h", directory: "/home/swb/ldr-linux")
!4119 = !DISubroutineType(types: !4120)
!4120 = !{!4121}
!4121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4122, size: 32)
!4122 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_polled_dev", file: !4118, line: 37, size: 672, elements: !4123)
!4123 = !{!4124, !4125, !4129, !4130, !4131, !4132, !4133, !4134, !4409, !4416}
!4124 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !4122, file: !4118, line: 38, baseType: !338, size: 32)
!4125 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !4122, file: !4118, line: 40, baseType: !4126, size: 32, offset: 32)
!4126 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4127, size: 32)
!4127 = !DISubroutineType(types: !4128)
!4128 = !{null, !4121}
!4129 = !DIDerivedType(tag: DW_TAG_member, name: "close", scope: !4122, file: !4118, line: 41, baseType: !4126, size: 32, offset: 64)
!4130 = !DIDerivedType(tag: DW_TAG_member, name: "poll", scope: !4122, file: !4118, line: 42, baseType: !4126, size: 32, offset: 96)
!4131 = !DIDerivedType(tag: DW_TAG_member, name: "poll_interval", scope: !4122, file: !4118, line: 43, baseType: !7, size: 32, offset: 128)
!4132 = !DIDerivedType(tag: DW_TAG_member, name: "poll_interval_max", scope: !4122, file: !4118, line: 44, baseType: !7, size: 32, offset: 160)
!4133 = !DIDerivedType(tag: DW_TAG_member, name: "poll_interval_min", scope: !4122, file: !4118, line: 45, baseType: !7, size: 32, offset: 192)
!4134 = !DIDerivedType(tag: DW_TAG_member, name: "input", scope: !4122, file: !4118, line: 47, baseType: !4135, size: 32, offset: 224)
!4135 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4136, size: 32)
!4136 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_dev", file: !4137, line: 121, size: 6592, elements: !4138)
!4137 = !DIFile(filename: "./include/linux/input.h", directory: "/home/swb/ldr-linux")
!4138 = !{!4139, !4140, !4141, !4142, !4150, !4151, !4152, !4156, !4157, !4158, !4159, !4160, !4161, !4163, !4164, !4165, !4166, !4167, !4168, !4182, !4187, !4283, !4284, !4285, !4287, !4290, !4300, !4301, !4302, !4303, !4304, !4308, !4312, !4316, !4320, !4397, !4398, !4399, !4400, !4401, !4402, !4403, !4404, !4405, !4406, !4408}
!4139 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4136, file: !4137, line: 122, baseType: !206, size: 32)
!4140 = !DIDerivedType(tag: DW_TAG_member, name: "phys", scope: !4136, file: !4137, line: 123, baseType: !206, size: 32, offset: 32)
!4141 = !DIDerivedType(tag: DW_TAG_member, name: "uniq", scope: !4136, file: !4137, line: 124, baseType: !206, size: 32, offset: 64)
!4142 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !4136, file: !4137, line: 125, baseType: !4143, size: 64, offset: 96)
!4143 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_id", file: !4144, line: 43, size: 64, elements: !4145)
!4144 = !DIFile(filename: "./include/uapi/linux/input.h", directory: "/home/swb/ldr-linux")
!4145 = !{!4146, !4147, !4148, !4149}
!4146 = !DIDerivedType(tag: DW_TAG_member, name: "bustype", scope: !4143, file: !4144, line: 44, baseType: !1796, size: 16)
!4147 = !DIDerivedType(tag: DW_TAG_member, name: "vendor", scope: !4143, file: !4144, line: 45, baseType: !1796, size: 16, offset: 16)
!4148 = !DIDerivedType(tag: DW_TAG_member, name: "product", scope: !4143, file: !4144, line: 46, baseType: !1796, size: 16, offset: 32)
!4149 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !4143, file: !4144, line: 47, baseType: !1796, size: 16, offset: 48)
!4150 = !DIDerivedType(tag: DW_TAG_member, name: "propbit", scope: !4136, file: !4137, line: 127, baseType: !1106, size: 32, offset: 160)
!4151 = !DIDerivedType(tag: DW_TAG_member, name: "evbit", scope: !4136, file: !4137, line: 129, baseType: !1106, size: 32, offset: 192)
!4152 = !DIDerivedType(tag: DW_TAG_member, name: "keybit", scope: !4136, file: !4137, line: 130, baseType: !4153, size: 768, offset: 224)
!4153 = !DICompositeType(tag: DW_TAG_array_type, baseType: !377, size: 768, elements: !4154)
!4154 = !{!4155}
!4155 = !DISubrange(count: 24)
!4156 = !DIDerivedType(tag: DW_TAG_member, name: "relbit", scope: !4136, file: !4137, line: 131, baseType: !1106, size: 32, offset: 992)
!4157 = !DIDerivedType(tag: DW_TAG_member, name: "absbit", scope: !4136, file: !4137, line: 132, baseType: !1632, size: 64, offset: 1024)
!4158 = !DIDerivedType(tag: DW_TAG_member, name: "mscbit", scope: !4136, file: !4137, line: 133, baseType: !1106, size: 32, offset: 1088)
!4159 = !DIDerivedType(tag: DW_TAG_member, name: "ledbit", scope: !4136, file: !4137, line: 134, baseType: !1106, size: 32, offset: 1120)
!4160 = !DIDerivedType(tag: DW_TAG_member, name: "sndbit", scope: !4136, file: !4137, line: 135, baseType: !1106, size: 32, offset: 1152)
!4161 = !DIDerivedType(tag: DW_TAG_member, name: "ffbit", scope: !4136, file: !4137, line: 136, baseType: !4162, size: 128, offset: 1184)
!4162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !377, size: 128, elements: !1077)
!4163 = !DIDerivedType(tag: DW_TAG_member, name: "swbit", scope: !4136, file: !4137, line: 137, baseType: !1106, size: 32, offset: 1312)
!4164 = !DIDerivedType(tag: DW_TAG_member, name: "hint_events_per_packet", scope: !4136, file: !4137, line: 139, baseType: !7, size: 32, offset: 1344)
!4165 = !DIDerivedType(tag: DW_TAG_member, name: "keycodemax", scope: !4136, file: !4137, line: 141, baseType: !7, size: 32, offset: 1376)
!4166 = !DIDerivedType(tag: DW_TAG_member, name: "keycodesize", scope: !4136, file: !4137, line: 142, baseType: !7, size: 32, offset: 1408)
!4167 = !DIDerivedType(tag: DW_TAG_member, name: "keycode", scope: !4136, file: !4137, line: 143, baseType: !338, size: 32, offset: 1440)
!4168 = !DIDerivedType(tag: DW_TAG_member, name: "setkeycode", scope: !4136, file: !4137, line: 145, baseType: !4169, size: 32, offset: 1472)
!4169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4170, size: 32)
!4170 = !DISubroutineType(types: !4171)
!4171 = !{!181, !4135, !4172, !2263}
!4172 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4173, size: 32)
!4173 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4174)
!4174 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_keymap_entry", file: !4144, line: 98, size: 320, elements: !4175)
!4175 = !{!4176, !4177, !4178, !4179, !4180}
!4176 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4174, file: !4144, line: 100, baseType: !2280, size: 8)
!4177 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !4174, file: !4144, line: 101, baseType: !2280, size: 8, offset: 8)
!4178 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !4174, file: !4144, line: 102, baseType: !1796, size: 16, offset: 16)
!4179 = !DIDerivedType(tag: DW_TAG_member, name: "keycode", scope: !4174, file: !4144, line: 103, baseType: !654, size: 32, offset: 32)
!4180 = !DIDerivedType(tag: DW_TAG_member, name: "scancode", scope: !4174, file: !4144, line: 104, baseType: !4181, size: 256, offset: 64)
!4181 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2280, size: 256, elements: !276)
!4182 = !DIDerivedType(tag: DW_TAG_member, name: "getkeycode", scope: !4136, file: !4137, line: 148, baseType: !4183, size: 32, offset: 1504)
!4183 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4184, size: 32)
!4184 = !DISubroutineType(types: !4185)
!4185 = !{!181, !4135, !4186}
!4186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4174, size: 32)
!4187 = !DIDerivedType(tag: DW_TAG_member, name: "ff", scope: !4136, file: !4137, line: 151, baseType: !4188, size: 32, offset: 1536)
!4188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4189, size: 32)
!4189 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_device", file: !4137, line: 510, size: 576, elements: !4190)
!4190 = !{!4191, !4259, !4263, !4267, !4271, !4272, !4276, !4277, !4278, !4279, !4280, !4281}
!4191 = !DIDerivedType(tag: DW_TAG_member, name: "upload", scope: !4189, file: !4137, line: 511, baseType: !4192, size: 32)
!4192 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4193, size: 32)
!4193 = !DISubroutineType(types: !4194)
!4194 = !{!181, !4135, !4195, !4195}
!4195 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4196, size: 32)
!4196 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_effect", file: !4144, line: 433, size: 352, elements: !4197)
!4197 = !{!4198, !4199, !4201, !4202, !4207, !4212}
!4198 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !4196, file: !4144, line: 434, baseType: !1796, size: 16)
!4199 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !4196, file: !4144, line: 435, baseType: !4200, size: 16, offset: 16)
!4200 = !DIDerivedType(tag: DW_TAG_typedef, name: "__s16", file: !655, line: 23, baseType: !1502)
!4201 = !DIDerivedType(tag: DW_TAG_member, name: "direction", scope: !4196, file: !4144, line: 436, baseType: !1796, size: 16, offset: 32)
!4202 = !DIDerivedType(tag: DW_TAG_member, name: "trigger", scope: !4196, file: !4144, line: 437, baseType: !4203, size: 32, offset: 48)
!4203 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_trigger", file: !4144, line: 299, size: 32, elements: !4204)
!4204 = !{!4205, !4206}
!4205 = !DIDerivedType(tag: DW_TAG_member, name: "button", scope: !4203, file: !4144, line: 300, baseType: !1796, size: 16)
!4206 = !DIDerivedType(tag: DW_TAG_member, name: "interval", scope: !4203, file: !4144, line: 301, baseType: !1796, size: 16, offset: 16)
!4207 = !DIDerivedType(tag: DW_TAG_member, name: "replay", scope: !4196, file: !4144, line: 438, baseType: !4208, size: 32, offset: 80)
!4208 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_replay", file: !4144, line: 289, size: 32, elements: !4209)
!4209 = !{!4210, !4211}
!4210 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !4208, file: !4144, line: 290, baseType: !1796, size: 16)
!4211 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !4208, file: !4144, line: 291, baseType: !1796, size: 16, offset: 16)
!4212 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !4196, file: !4144, line: 446, baseType: !4213, size: 224, offset: 128)
!4213 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4196, file: !4144, line: 440, size: 224, elements: !4214)
!4214 = !{!4215, !4226, !4232, !4244, !4254}
!4215 = !DIDerivedType(tag: DW_TAG_member, name: "constant", scope: !4213, file: !4144, line: 441, baseType: !4216, size: 80)
!4216 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_constant_effect", file: !4144, line: 328, size: 80, elements: !4217)
!4217 = !{!4218, !4219}
!4218 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !4216, file: !4144, line: 329, baseType: !4200, size: 16)
!4219 = !DIDerivedType(tag: DW_TAG_member, name: "envelope", scope: !4216, file: !4144, line: 330, baseType: !4220, size: 64, offset: 16)
!4220 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_envelope", file: !4144, line: 316, size: 64, elements: !4221)
!4221 = !{!4222, !4223, !4224, !4225}
!4222 = !DIDerivedType(tag: DW_TAG_member, name: "attack_length", scope: !4220, file: !4144, line: 317, baseType: !1796, size: 16)
!4223 = !DIDerivedType(tag: DW_TAG_member, name: "attack_level", scope: !4220, file: !4144, line: 318, baseType: !1796, size: 16, offset: 16)
!4224 = !DIDerivedType(tag: DW_TAG_member, name: "fade_length", scope: !4220, file: !4144, line: 319, baseType: !1796, size: 16, offset: 32)
!4225 = !DIDerivedType(tag: DW_TAG_member, name: "fade_level", scope: !4220, file: !4144, line: 320, baseType: !1796, size: 16, offset: 48)
!4226 = !DIDerivedType(tag: DW_TAG_member, name: "ramp", scope: !4213, file: !4144, line: 442, baseType: !4227, size: 96)
!4227 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_ramp_effect", file: !4144, line: 339, size: 96, elements: !4228)
!4228 = !{!4229, !4230, !4231}
!4229 = !DIDerivedType(tag: DW_TAG_member, name: "start_level", scope: !4227, file: !4144, line: 340, baseType: !4200, size: 16)
!4230 = !DIDerivedType(tag: DW_TAG_member, name: "end_level", scope: !4227, file: !4144, line: 341, baseType: !4200, size: 16, offset: 16)
!4231 = !DIDerivedType(tag: DW_TAG_member, name: "envelope", scope: !4227, file: !4144, line: 342, baseType: !4220, size: 64, offset: 32)
!4232 = !DIDerivedType(tag: DW_TAG_member, name: "periodic", scope: !4213, file: !4144, line: 443, baseType: !4233, size: 224)
!4233 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_periodic_effect", file: !4144, line: 384, size: 224, elements: !4234)
!4234 = !{!4235, !4236, !4237, !4238, !4239, !4240, !4241, !4242}
!4235 = !DIDerivedType(tag: DW_TAG_member, name: "waveform", scope: !4233, file: !4144, line: 385, baseType: !1796, size: 16)
!4236 = !DIDerivedType(tag: DW_TAG_member, name: "period", scope: !4233, file: !4144, line: 386, baseType: !1796, size: 16, offset: 16)
!4237 = !DIDerivedType(tag: DW_TAG_member, name: "magnitude", scope: !4233, file: !4144, line: 387, baseType: !4200, size: 16, offset: 32)
!4238 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !4233, file: !4144, line: 388, baseType: !4200, size: 16, offset: 48)
!4239 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !4233, file: !4144, line: 389, baseType: !1796, size: 16, offset: 64)
!4240 = !DIDerivedType(tag: DW_TAG_member, name: "envelope", scope: !4233, file: !4144, line: 391, baseType: !4220, size: 64, offset: 80)
!4241 = !DIDerivedType(tag: DW_TAG_member, name: "custom_len", scope: !4233, file: !4144, line: 393, baseType: !654, size: 32, offset: 160)
!4242 = !DIDerivedType(tag: DW_TAG_member, name: "custom_data", scope: !4233, file: !4144, line: 394, baseType: !4243, size: 32, offset: 192)
!4243 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4200, size: 32)
!4244 = !DIDerivedType(tag: DW_TAG_member, name: "condition", scope: !4213, file: !4144, line: 444, baseType: !4245, size: 192)
!4245 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4246, size: 192, elements: !738)
!4246 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_condition_effect", file: !4144, line: 355, size: 96, elements: !4247)
!4247 = !{!4248, !4249, !4250, !4251, !4252, !4253}
!4248 = !DIDerivedType(tag: DW_TAG_member, name: "right_saturation", scope: !4246, file: !4144, line: 356, baseType: !1796, size: 16)
!4249 = !DIDerivedType(tag: DW_TAG_member, name: "left_saturation", scope: !4246, file: !4144, line: 357, baseType: !1796, size: 16, offset: 16)
!4250 = !DIDerivedType(tag: DW_TAG_member, name: "right_coeff", scope: !4246, file: !4144, line: 359, baseType: !4200, size: 16, offset: 32)
!4251 = !DIDerivedType(tag: DW_TAG_member, name: "left_coeff", scope: !4246, file: !4144, line: 360, baseType: !4200, size: 16, offset: 48)
!4252 = !DIDerivedType(tag: DW_TAG_member, name: "deadband", scope: !4246, file: !4144, line: 362, baseType: !1796, size: 16, offset: 64)
!4253 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !4246, file: !4144, line: 363, baseType: !4200, size: 16, offset: 80)
!4254 = !DIDerivedType(tag: DW_TAG_member, name: "rumble", scope: !4213, file: !4144, line: 445, baseType: !4255, size: 32)
!4255 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ff_rumble_effect", file: !4144, line: 405, size: 32, elements: !4256)
!4256 = !{!4257, !4258}
!4257 = !DIDerivedType(tag: DW_TAG_member, name: "strong_magnitude", scope: !4255, file: !4144, line: 406, baseType: !1796, size: 16)
!4258 = !DIDerivedType(tag: DW_TAG_member, name: "weak_magnitude", scope: !4255, file: !4144, line: 407, baseType: !1796, size: 16, offset: 16)
!4259 = !DIDerivedType(tag: DW_TAG_member, name: "erase", scope: !4189, file: !4137, line: 513, baseType: !4260, size: 32, offset: 32)
!4260 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4261, size: 32)
!4261 = !DISubroutineType(types: !4262)
!4262 = !{!181, !4135, !181}
!4263 = !DIDerivedType(tag: DW_TAG_member, name: "playback", scope: !4189, file: !4137, line: 515, baseType: !4264, size: 32, offset: 64)
!4264 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4265, size: 32)
!4265 = !DISubroutineType(types: !4266)
!4266 = !{!181, !4135, !181, !181}
!4267 = !DIDerivedType(tag: DW_TAG_member, name: "set_gain", scope: !4189, file: !4137, line: 516, baseType: !4268, size: 32, offset: 96)
!4268 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4269, size: 32)
!4269 = !DISubroutineType(types: !4270)
!4270 = !{null, !4135, !242}
!4271 = !DIDerivedType(tag: DW_TAG_member, name: "set_autocenter", scope: !4189, file: !4137, line: 517, baseType: !4268, size: 32, offset: 128)
!4272 = !DIDerivedType(tag: DW_TAG_member, name: "destroy", scope: !4189, file: !4137, line: 519, baseType: !4273, size: 32, offset: 160)
!4273 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4274, size: 32)
!4274 = !DISubroutineType(types: !4275)
!4275 = !{null, !4188}
!4276 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !4189, file: !4137, line: 521, baseType: !338, size: 32, offset: 192)
!4277 = !DIDerivedType(tag: DW_TAG_member, name: "ffbit", scope: !4189, file: !4137, line: 523, baseType: !4162, size: 128, offset: 224)
!4278 = !DIDerivedType(tag: DW_TAG_member, name: "mutex", scope: !4189, file: !4137, line: 525, baseType: !476, size: 160, offset: 352)
!4279 = !DIDerivedType(tag: DW_TAG_member, name: "max_effects", scope: !4189, file: !4137, line: 527, baseType: !181, size: 32, offset: 512)
!4280 = !DIDerivedType(tag: DW_TAG_member, name: "effects", scope: !4189, file: !4137, line: 528, baseType: !4195, size: 32, offset: 544)
!4281 = !DIDerivedType(tag: DW_TAG_member, name: "effect_owners", scope: !4189, file: !4137, line: 529, baseType: !4282, offset: 576)
!4282 = !DICompositeType(tag: DW_TAG_array_type, baseType: !684, elements: !3974)
!4283 = !DIDerivedType(tag: DW_TAG_member, name: "repeat_key", scope: !4136, file: !4137, line: 153, baseType: !7, size: 32, offset: 1568)
!4284 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !4136, file: !4137, line: 154, baseType: !3343, size: 192, offset: 1600)
!4285 = !DIDerivedType(tag: DW_TAG_member, name: "rep", scope: !4136, file: !4137, line: 156, baseType: !4286, size: 64, offset: 1792)
!4286 = !DICompositeType(tag: DW_TAG_array_type, baseType: !181, size: 64, elements: !738)
!4287 = !DIDerivedType(tag: DW_TAG_member, name: "mt", scope: !4136, file: !4137, line: 158, baseType: !4288, size: 32, offset: 1856)
!4288 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4289, size: 32)
!4289 = !DICompositeType(tag: DW_TAG_structure_type, name: "input_mt", file: !4137, line: 158, flags: DIFlagFwdDecl)
!4290 = !DIDerivedType(tag: DW_TAG_member, name: "absinfo", scope: !4136, file: !4137, line: 160, baseType: !4291, size: 32, offset: 1888)
!4291 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4292, size: 32)
!4292 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_absinfo", file: !4144, line: 74, size: 192, elements: !4293)
!4293 = !{!4294, !4295, !4296, !4297, !4298, !4299}
!4294 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !4292, file: !4144, line: 75, baseType: !1477, size: 32)
!4295 = !DIDerivedType(tag: DW_TAG_member, name: "minimum", scope: !4292, file: !4144, line: 76, baseType: !1477, size: 32, offset: 32)
!4296 = !DIDerivedType(tag: DW_TAG_member, name: "maximum", scope: !4292, file: !4144, line: 77, baseType: !1477, size: 32, offset: 64)
!4297 = !DIDerivedType(tag: DW_TAG_member, name: "fuzz", scope: !4292, file: !4144, line: 78, baseType: !1477, size: 32, offset: 96)
!4298 = !DIDerivedType(tag: DW_TAG_member, name: "flat", scope: !4292, file: !4144, line: 79, baseType: !1477, size: 32, offset: 128)
!4299 = !DIDerivedType(tag: DW_TAG_member, name: "resolution", scope: !4292, file: !4144, line: 80, baseType: !1477, size: 32, offset: 160)
!4300 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !4136, file: !4137, line: 162, baseType: !4153, size: 768, offset: 1920)
!4301 = !DIDerivedType(tag: DW_TAG_member, name: "led", scope: !4136, file: !4137, line: 163, baseType: !1106, size: 32, offset: 2688)
!4302 = !DIDerivedType(tag: DW_TAG_member, name: "snd", scope: !4136, file: !4137, line: 164, baseType: !1106, size: 32, offset: 2720)
!4303 = !DIDerivedType(tag: DW_TAG_member, name: "sw", scope: !4136, file: !4137, line: 165, baseType: !1106, size: 32, offset: 2752)
!4304 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !4136, file: !4137, line: 167, baseType: !4305, size: 32, offset: 2784)
!4305 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4306, size: 32)
!4306 = !DISubroutineType(types: !4307)
!4307 = !{!181, !4135}
!4308 = !DIDerivedType(tag: DW_TAG_member, name: "close", scope: !4136, file: !4137, line: 168, baseType: !4309, size: 32, offset: 2816)
!4309 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4310, size: 32)
!4310 = !DISubroutineType(types: !4311)
!4311 = !{null, !4135}
!4312 = !DIDerivedType(tag: DW_TAG_member, name: "flush", scope: !4136, file: !4137, line: 169, baseType: !4313, size: 32, offset: 2848)
!4313 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4314, size: 32)
!4314 = !DISubroutineType(types: !4315)
!4315 = !{!181, !4135, !684}
!4316 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !4136, file: !4137, line: 170, baseType: !4317, size: 32, offset: 2880)
!4317 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4318, size: 32)
!4318 = !DISubroutineType(types: !4319)
!4319 = !{!181, !4135, !7, !7, !181}
!4320 = !DIDerivedType(tag: DW_TAG_member, name: "grab", scope: !4136, file: !4137, line: 172, baseType: !4321, size: 32, offset: 2912)
!4321 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4322, size: 32)
!4322 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_handle", file: !4137, line: 323, size: 288, elements: !4323)
!4323 = !{!4324, !4325, !4326, !4327, !4328, !4395, !4396}
!4324 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !4322, file: !4137, line: 325, baseType: !338, size: 32)
!4325 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !4322, file: !4137, line: 327, baseType: !181, size: 32, offset: 32)
!4326 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4322, file: !4137, line: 328, baseType: !206, size: 32, offset: 64)
!4327 = !DIDerivedType(tag: DW_TAG_member, name: "dev", scope: !4322, file: !4137, line: 330, baseType: !4135, size: 32, offset: 96)
!4328 = !DIDerivedType(tag: DW_TAG_member, name: "handler", scope: !4322, file: !4137, line: 331, baseType: !4329, size: 32, offset: 128)
!4329 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4330, size: 32)
!4330 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_handler", file: !4137, line: 288, size: 512, elements: !4331)
!4331 = !{!4332, !4333, !4337, !4348, !4352, !4356, !4384, !4388, !4389, !4390, !4391, !4392, !4393, !4394}
!4332 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !4330, file: !4137, line: 290, baseType: !338, size: 32)
!4333 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !4330, file: !4137, line: 292, baseType: !4334, size: 32, offset: 32)
!4334 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4335, size: 32)
!4335 = !DISubroutineType(types: !4336)
!4336 = !{null, !4321, !7, !7, !181}
!4337 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !4330, file: !4137, line: 293, baseType: !4338, size: 32, offset: 64)
!4338 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4339, size: 32)
!4339 = !DISubroutineType(types: !4340)
!4340 = !{null, !4321, !4341, !7}
!4341 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4342, size: 32)
!4342 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4343)
!4343 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_value", file: !4137, line: 33, size: 64, elements: !4344)
!4344 = !{!4345, !4346, !4347}
!4345 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !4343, file: !4137, line: 34, baseType: !1796, size: 16)
!4346 = !DIDerivedType(tag: DW_TAG_member, name: "code", scope: !4343, file: !4137, line: 35, baseType: !1796, size: 16, offset: 16)
!4347 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !4343, file: !4137, line: 36, baseType: !1477, size: 32, offset: 32)
!4348 = !DIDerivedType(tag: DW_TAG_member, name: "filter", scope: !4330, file: !4137, line: 295, baseType: !4349, size: 32, offset: 96)
!4349 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4350, size: 32)
!4350 = !DISubroutineType(types: !4351)
!4351 = !{!332, !4321, !7, !7, !181}
!4352 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !4330, file: !4137, line: 296, baseType: !4353, size: 32, offset: 128)
!4353 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4354, size: 32)
!4354 = !DISubroutineType(types: !4355)
!4355 = !{!332, !4329, !4135}
!4356 = !DIDerivedType(tag: DW_TAG_member, name: "connect", scope: !4330, file: !4137, line: 297, baseType: !4357, size: 32, offset: 160)
!4357 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4358, size: 32)
!4358 = !DISubroutineType(types: !4359)
!4359 = !{!181, !4329, !4135, !4360}
!4360 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4361, size: 32)
!4361 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4362)
!4362 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "input_device_id", file: !3249, line: 315, size: 1312, elements: !4363)
!4363 = !{!4364, !4365, !4366, !4367, !4368, !4369, !4371, !4373, !4374, !4376, !4377, !4378, !4379, !4381, !4382, !4383}
!4364 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4362, file: !3249, line: 317, baseType: !3268, size: 32)
!4365 = !DIDerivedType(tag: DW_TAG_member, name: "bustype", scope: !4362, file: !3249, line: 319, baseType: !1796, size: 16, offset: 32)
!4366 = !DIDerivedType(tag: DW_TAG_member, name: "vendor", scope: !4362, file: !3249, line: 320, baseType: !1796, size: 16, offset: 48)
!4367 = !DIDerivedType(tag: DW_TAG_member, name: "product", scope: !4362, file: !3249, line: 321, baseType: !1796, size: 16, offset: 64)
!4368 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !4362, file: !3249, line: 322, baseType: !1796, size: 16, offset: 80)
!4369 = !DIDerivedType(tag: DW_TAG_member, name: "evbit", scope: !4362, file: !3249, line: 324, baseType: !4370, size: 32, offset: 96)
!4370 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3268, size: 32, elements: !1107)
!4371 = !DIDerivedType(tag: DW_TAG_member, name: "keybit", scope: !4362, file: !3249, line: 325, baseType: !4372, size: 768, offset: 128)
!4372 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3268, size: 768, elements: !4154)
!4373 = !DIDerivedType(tag: DW_TAG_member, name: "relbit", scope: !4362, file: !3249, line: 326, baseType: !4370, size: 32, offset: 896)
!4374 = !DIDerivedType(tag: DW_TAG_member, name: "absbit", scope: !4362, file: !3249, line: 327, baseType: !4375, size: 64, offset: 928)
!4375 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3268, size: 64, elements: !738)
!4376 = !DIDerivedType(tag: DW_TAG_member, name: "mscbit", scope: !4362, file: !3249, line: 328, baseType: !4370, size: 32, offset: 992)
!4377 = !DIDerivedType(tag: DW_TAG_member, name: "ledbit", scope: !4362, file: !3249, line: 329, baseType: !4370, size: 32, offset: 1024)
!4378 = !DIDerivedType(tag: DW_TAG_member, name: "sndbit", scope: !4362, file: !3249, line: 330, baseType: !4370, size: 32, offset: 1056)
!4379 = !DIDerivedType(tag: DW_TAG_member, name: "ffbit", scope: !4362, file: !3249, line: 331, baseType: !4380, size: 128, offset: 1088)
!4380 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3268, size: 128, elements: !1077)
!4381 = !DIDerivedType(tag: DW_TAG_member, name: "swbit", scope: !4362, file: !3249, line: 332, baseType: !4370, size: 32, offset: 1216)
!4382 = !DIDerivedType(tag: DW_TAG_member, name: "propbit", scope: !4362, file: !3249, line: 333, baseType: !4370, size: 32, offset: 1248)
!4383 = !DIDerivedType(tag: DW_TAG_member, name: "driver_info", scope: !4362, file: !3249, line: 335, baseType: !3268, size: 32, offset: 1280)
!4384 = !DIDerivedType(tag: DW_TAG_member, name: "disconnect", scope: !4330, file: !4137, line: 298, baseType: !4385, size: 32, offset: 192)
!4385 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4386, size: 32)
!4386 = !DISubroutineType(types: !4387)
!4387 = !{null, !4321}
!4388 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !4330, file: !4137, line: 299, baseType: !4385, size: 32, offset: 224)
!4389 = !DIDerivedType(tag: DW_TAG_member, name: "legacy_minors", scope: !4330, file: !4137, line: 301, baseType: !332, size: 8, offset: 256)
!4390 = !DIDerivedType(tag: DW_TAG_member, name: "minor", scope: !4330, file: !4137, line: 302, baseType: !181, size: 32, offset: 288)
!4391 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4330, file: !4137, line: 303, baseType: !206, size: 32, offset: 320)
!4392 = !DIDerivedType(tag: DW_TAG_member, name: "id_table", scope: !4330, file: !4137, line: 305, baseType: !4360, size: 32, offset: 352)
!4393 = !DIDerivedType(tag: DW_TAG_member, name: "h_list", scope: !4330, file: !4137, line: 307, baseType: !187, size: 64, offset: 384)
!4394 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !4330, file: !4137, line: 308, baseType: !187, size: 64, offset: 448)
!4395 = !DIDerivedType(tag: DW_TAG_member, name: "d_node", scope: !4322, file: !4137, line: 333, baseType: !187, size: 64, offset: 160)
!4396 = !DIDerivedType(tag: DW_TAG_member, name: "h_node", scope: !4322, file: !4137, line: 334, baseType: !187, size: 64, offset: 224)
!4397 = !DIDerivedType(tag: DW_TAG_member, name: "event_lock", scope: !4136, file: !4137, line: 174, baseType: !217, size: 32, offset: 2944)
!4398 = !DIDerivedType(tag: DW_TAG_member, name: "mutex", scope: !4136, file: !4137, line: 175, baseType: !476, size: 160, offset: 2976)
!4399 = !DIDerivedType(tag: DW_TAG_member, name: "users", scope: !4136, file: !4137, line: 177, baseType: !7, size: 32, offset: 3136)
!4400 = !DIDerivedType(tag: DW_TAG_member, name: "going_away", scope: !4136, file: !4137, line: 178, baseType: !332, size: 8, offset: 3168)
!4401 = !DIDerivedType(tag: DW_TAG_member, name: "dev", scope: !4136, file: !4137, line: 180, baseType: !3127, size: 3136, offset: 3200)
!4402 = !DIDerivedType(tag: DW_TAG_member, name: "h_list", scope: !4136, file: !4137, line: 182, baseType: !187, size: 64, offset: 6336)
!4403 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !4136, file: !4137, line: 183, baseType: !187, size: 64, offset: 6400)
!4404 = !DIDerivedType(tag: DW_TAG_member, name: "num_vals", scope: !4136, file: !4137, line: 185, baseType: !7, size: 32, offset: 6464)
!4405 = !DIDerivedType(tag: DW_TAG_member, name: "max_vals", scope: !4136, file: !4137, line: 186, baseType: !7, size: 32, offset: 6496)
!4406 = !DIDerivedType(tag: DW_TAG_member, name: "vals", scope: !4136, file: !4137, line: 187, baseType: !4407, size: 32, offset: 6528)
!4407 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4343, size: 32)
!4408 = !DIDerivedType(tag: DW_TAG_member, name: "devres_managed", scope: !4136, file: !4137, line: 189, baseType: !332, size: 8, offset: 6560)
!4409 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !4122, file: !4118, line: 50, baseType: !4410, size: 384, offset: 256)
!4410 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "delayed_work", file: !1292, line: 114, size: 384, elements: !4411)
!4411 = !{!4412, !4413, !4414, !4415}
!4412 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !4410, file: !1292, line: 115, baseType: !1291, size: 128)
!4413 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !4410, file: !1292, line: 116, baseType: !3343, size: 192, offset: 128)
!4414 = !DIDerivedType(tag: DW_TAG_member, name: "wq", scope: !4410, file: !1292, line: 119, baseType: !2366, size: 32, offset: 320)
!4415 = !DIDerivedType(tag: DW_TAG_member, name: "cpu", scope: !4410, file: !1292, line: 120, baseType: !181, size: 32, offset: 352)
!4416 = !DIDerivedType(tag: DW_TAG_member, name: "devres_managed", scope: !4122, file: !4118, line: 52, baseType: !332, size: 8, offset: 640)
!4417 = !DISubprogram(name: "input_set_abs_params", scope: !4137, file: !4137, line: 444, type: !4418, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4418 = !DISubroutineType(types: !4419)
!4419 = !{null, !4135, !7, !181, !181, !181, !181}
!4420 = !DISubprogram(name: "input_register_polled_device", scope: !4118, file: !4118, line: 58, type: !4421, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4421 = !DISubroutineType(types: !4422)
!4422 = !{!181, !4121}
!4423 = !DISubprogram(name: "sysfs_create_group", scope: !296, file: !296, line: 269, type: !4424, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4424 = !DISubroutineType(types: !4425)
!4425 = !{!181, !210, !3144}
!4426 = !DISubprogram(name: "request_threaded_irq", scope: !102, file: !102, line: 141, type: !4427, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4427 = !DISubroutineType(types: !4428)
!4428 = !{!181, !7, !4429, !4429, !377, !206, !338}
!4429 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4430, size: 32)
!4430 = !DISubroutineType(types: !4431)
!4431 = !{!116, !181, !338}
!4432 = !DISubprogram(name: "sysfs_remove_group", scope: !296, file: !296, line: 275, type: !4433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4433 = !DISubroutineType(types: !4434)
!4434 = !{null, !210, !3144}
!4435 = !DISubprogram(name: "input_unregister_polled_device", scope: !4118, file: !4118, line: 59, type: !4127, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4436 = !DISubprogram(name: "input_free_polled_device", scope: !4118, file: !4118, line: 57, type: !4127, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4437 = !DISubprogram(name: "hwmon_device_unregister", scope: !4111, file: !4111, line: 388, type: !3188, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4438 = !DISubprogram(name: "kfree", scope: !1806, file: !1806, line: 151, type: !4439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4439 = !DISubroutineType(types: !4440)
!4440 = !{null, !343}
!4441 = !DISubprogram(name: "of_find_property", scope: !3471, file: !3471, line: 302, type: !4442, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4442 = !DISubroutineType(types: !4443)
!4443 = !{!3555, !4444, !206, !453}
!4444 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4445, size: 32)
!4445 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3470)
!4446 = !DISubprogram(name: "i2c_smbus_read_byte_data", scope: !123, file: !123, line: 93, type: !4447, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4447 = !DISubroutineType(types: !4448)
!4448 = !{!181, !4449, !415}
!4449 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4450, size: 32)
!4450 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3981)
!4451 = !DISubprogram(name: "kmalloc_order", scope: !1806, file: !1806, line: 404, type: !4452, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4452 = !DISubroutineType(types: !4453)
!4453 = !{!338, !7, !7, !7}
!4454 = !DISubprogram(name: "kmem_cache_alloc", scope: !1806, file: !1806, line: 328, type: !4455, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4455 = !DISubroutineType(types: !4456)
!4456 = !{!338, !1997, !7}
!4457 = !DISubprogram(name: "mutex_lock", scope: !477, file: !477, line: 177, type: !4458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4458 = !DISubroutineType(types: !4459)
!4459 = !{null, !4460}
!4460 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !476, size: 32)
!4461 = !DISubprogram(name: "mutex_unlock", scope: !477, file: !477, line: 196, type: !4458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4462 = !DISubprogram(name: "init_wait_entry", scope: !1271, file: !1271, line: 230, type: !4463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4463 = !DISubroutineType(types: !4464)
!4464 = !{null, !4465, !181}
!4465 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4466, size: 32)
!4466 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "wait_queue_entry", file: !1271, line: 27, size: 160, elements: !4467)
!4467 = !{!4468, !4469, !4470, !4475}
!4468 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4466, file: !1271, line: 28, baseType: !7, size: 32)
!4469 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !4466, file: !1271, line: 29, baseType: !338, size: 32, offset: 32)
!4470 = !DIDerivedType(tag: DW_TAG_member, name: "func", scope: !4466, file: !1271, line: 30, baseType: !4471, size: 32, offset: 64)
!4471 = !DIDerivedType(tag: DW_TAG_typedef, name: "wait_queue_func_t", file: !1271, line: 16, baseType: !4472)
!4472 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4473, size: 32)
!4473 = !DISubroutineType(types: !4474)
!4474 = !{!181, !4465, !7, !181, !338}
!4475 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !4466, file: !1271, line: 31, baseType: !187, size: 64, offset: 96)
!4476 = !DISubprogram(name: "prepare_to_wait_event", scope: !1271, file: !1271, line: 986, type: !4477, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4477 = !DISubroutineType(types: !4478)
!4478 = !{!679, !4479, !4465, !181}
!4479 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1272, size: 32)
!4480 = !DISubprogram(name: "schedule_timeout", scope: !955, file: !955, line: 215, type: !4481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4481 = !DISubroutineType(types: !4482)
!4482 = !{!679, !679}
!4483 = !DISubprogram(name: "finish_wait", scope: !1271, file: !1271, line: 987, type: !4484, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4484 = !DISubroutineType(types: !4485)
!4485 = !{null, !4479, !4465}
!4486 = !DISubprogram(name: "msleep", scope: !4487, file: !4487, line: 58, type: !4488, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4487 = !DIFile(filename: "./include/linux/delay.h", directory: "/home/swb/ldr-linux")
!4488 = !DISubroutineType(types: !4489)
!4489 = !{null, !7}
!4490 = !DISubprogram(name: "i2c_smbus_read_i2c_block_data", scope: !123, file: !123, line: 123, type: !4491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4491 = !DISubroutineType(types: !4492)
!4492 = !{!181, !4449, !415, !415, !4493}
!4493 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !415, size: 32)
!4494 = !DISubprogram(name: "printk", scope: !4495, file: !4495, line: 177, type: !4496, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4495 = !DIFile(filename: "./include/linux/printk.h", directory: "/home/swb/ldr-linux")
!4496 = !DISubroutineType(types: !4497)
!4497 = !{!181, !206, null}
!4498 = !DISubprogram(name: "input_event", scope: !4137, file: !4137, line: 388, type: !4499, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4499 = !DISubroutineType(types: !4500)
!4500 = !{null, !4135, !7, !7, !181}
!4501 = !DISubprogram(name: "_kstrtol", scope: !4502, file: !4502, line: 311, type: !4503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4502 = !DIFile(filename: "./include/linux/kernel.h", directory: "/home/swb/ldr-linux")
!4503 = !DISubroutineType(types: !4504)
!4504 = !{!181, !206, !7, !4505}
!4505 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !679, size: 32)
!4506 = !DISubprogram(name: "i2c_smbus_write_byte_data", scope: !123, file: !123, line: 95, type: !4507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4507 = !DISubroutineType(types: !4508)
!4508 = !{!181, !4449, !415, !415}
!4509 = !DISubprogram(name: "_kstrtoul", scope: !4502, file: !4502, line: 310, type: !4510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4510 = !DISubroutineType(types: !4511)
!4511 = !{!181, !206, !7, !3702}
!4512 = !DISubprogram(name: "of_property_read_variable_u32_array", scope: !3471, file: !3471, line: 319, type: !4513, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4513 = !DISubroutineType(types: !4514)
!4514 = !{!181, !4444, !206, !2263, !7, !7}
!4515 = !DISubprogram(name: "free_irq", scope: !102, file: !102, line: 169, type: !4516, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4516 = !DISubroutineType(types: !4517)
!4517 = !{!343, !7, !338}
!4518 = !DISubprogram(name: "i2c_del_driver", scope: !123, file: !123, line: 713, type: !4519, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !794)
!4519 = !DISubroutineType(types: !4520)
!4520 = !{null, !3053}
!4521 = !{!0, !4522, !4527, !4532, !4535, !4537, !4574, !4576, !4580, !4582, !4585, !4599, !4601, !4603, !4605}
!4522 = !DIGlobalVariableExpression(var: !4523, expr: !DIExpression())
!4523 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_description9", scope: !2, file: !128, line: 667, type: !4524, isLocal: true, isDefinition: true, align: 8)
!4524 = !DICompositeType(tag: DW_TAG_array_type, baseType: !207, size: 456, elements: !4525)
!4525 = !{!4526}
!4526 = !DISubrange(count: 57)
!4527 = !DIGlobalVariableExpression(var: !4528, expr: !DIExpression())
!4528 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_license10", scope: !2, file: !128, line: 668, type: !4529, isLocal: true, isDefinition: true, align: 8)
!4529 = !DICompositeType(tag: DW_TAG_array_type, baseType: !207, size: 96, elements: !4530)
!4530 = !{!4531}
!4531 = !DISubrange(count: 12)
!4532 = !DIGlobalVariableExpression(var: !4533, expr: !DIExpression())
!4533 = distinct !DIGlobalVariable(name: "mag3110_id", scope: !2, file: !128, line: 637, type: !4534, isLocal: true, isDefinition: true)
!4534 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3994, size: 384, elements: !738)
!4535 = !DIGlobalVariableExpression(var: !4536, expr: !DIExpression())
!4536 = distinct !DIGlobalVariable(name: "mag3110_driver", scope: !2, file: !128, line: 643, type: !3054, isLocal: true, isDefinition: true)
!4537 = !DIGlobalVariableExpression(var: !4538, expr: !DIExpression())
!4538 = distinct !DIGlobalVariable(name: "__key", scope: !4539, file: !128, line: 485, type: !792, isLocal: true, isDefinition: true)
!4539 = distinct !DISubprogram(name: "mag3110_probe", scope: !128, file: !128, line: 426, type: !3978, scopeLine: 428, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4540)
!4540 = !{!4541, !4542, !4543, !4544, !4545, !4558, !4559, !4560, !4561, !4562, !4563, !4564, !4565, !4566, !4568, !4570, !4571, !4572, !4573}
!4541 = !DILocalVariable(name: "client", arg: 1, scope: !4539, file: !128, line: 426, type: !3980)
!4542 = !DILocalVariable(name: "id", arg: 2, scope: !4539, file: !128, line: 427, type: !3993)
!4543 = !DILocalVariable(name: "adapter", scope: !4539, file: !128, line: 429, type: !3061)
!4544 = !DILocalVariable(name: "idev", scope: !4539, file: !128, line: 430, type: !4135)
!4545 = !DILocalVariable(name: "data", scope: !4539, file: !128, line: 431, type: !4546)
!4546 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4547, size: 32)
!4547 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mag3110_data", file: !128, line: 79, size: 320, elements: !4548)
!4548 = !{!4549, !4550, !4551, !4552, !4553, !4554, !4555, !4556, !4557}
!4549 = !DIDerivedType(tag: DW_TAG_member, name: "client", scope: !4547, file: !128, line: 80, baseType: !3980, size: 32)
!4550 = !DIDerivedType(tag: DW_TAG_member, name: "poll_dev", scope: !4547, file: !128, line: 81, baseType: !4121, size: 32, offset: 32)
!4551 = !DIDerivedType(tag: DW_TAG_member, name: "hwmon_dev", scope: !4547, file: !128, line: 82, baseType: !3130, size: 32, offset: 64)
!4552 = !DIDerivedType(tag: DW_TAG_member, name: "waitq", scope: !4547, file: !128, line: 83, baseType: !1270, size: 96, offset: 96)
!4553 = !DIDerivedType(tag: DW_TAG_member, name: "data_ready", scope: !4547, file: !128, line: 84, baseType: !332, size: 8, offset: 192)
!4554 = !DIDerivedType(tag: DW_TAG_member, name: "ctl_reg1", scope: !4547, file: !128, line: 85, baseType: !1095, size: 8, offset: 200)
!4555 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !4547, file: !128, line: 86, baseType: !181, size: 32, offset: 224)
!4556 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !4547, file: !128, line: 87, baseType: !181, size: 32, offset: 256)
!4557 = !DIDerivedType(tag: DW_TAG_member, name: "use_irq", scope: !4547, file: !128, line: 88, baseType: !181, size: 32, offset: 288)
!4558 = !DILocalVariable(name: "ret", scope: !4539, file: !128, line: 432, type: !181)
!4559 = !DILocalVariable(name: "vdd", scope: !4539, file: !128, line: 433, type: !4099)
!4560 = !DILocalVariable(name: "vdd_io", scope: !4539, file: !128, line: 433, type: !4099)
!4561 = !DILocalVariable(name: "pos", scope: !4539, file: !128, line: 434, type: !236)
!4562 = !DILocalVariable(name: "of_node", scope: !4539, file: !128, line: 435, type: !3469)
!4563 = !DILocalVariable(name: "irq_flag", scope: !4539, file: !128, line: 436, type: !236)
!4564 = !DILocalVariable(name: "irq_data", scope: !4539, file: !128, line: 437, type: !3715)
!4565 = !DILocalVariable(name: "shared_irq", scope: !4539, file: !128, line: 438, type: !332)
!4566 = !DILocalVariable(name: "__mptr", scope: !4567, file: !128, line: 463, type: !338)
!4567 = distinct !DILexicalBlock(scope: !4539, file: !128, line: 463, column: 12)
!4568 = !DILocalVariable(name: "__cond", scope: !4569, file: !128, line: 463, type: !332)
!4569 = distinct !DILexicalBlock(scope: !4567, file: !128, line: 463, column: 12)
!4570 = !DILabel(scope: !4539, name: "error_rm_dev_sysfs", file: !128, line: 554)
!4571 = !DILabel(scope: !4539, name: "error_rm_poll_dev", file: !128, line: 556)
!4572 = !DILabel(scope: !4539, name: "error_free_poll_dev", file: !128, line: 558)
!4573 = !DILabel(scope: !4539, name: "error_rm_hwmon_dev", file: !128, line: 560)
!4574 = !DIGlobalVariableExpression(var: !4575, expr: !DIExpression())
!4575 = distinct !DIGlobalVariable(name: "mag3110_lock", scope: !2, file: !128, line: 104, type: !476, isLocal: true, isDefinition: true)
!4576 = !DIGlobalVariableExpression(var: !4577, expr: !DIExpression())
!4577 = distinct !DIGlobalVariable(name: "MAGHAL", scope: !2, file: !128, line: 91, type: !4578, isLocal: true, isDefinition: true)
!4578 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1502, size: 1152, elements: !4579)
!4579 = !{!3537, !273, !273}
!4580 = !DIGlobalVariableExpression(var: !4581, expr: !DIExpression())
!4581 = distinct !DIGlobalVariable(name: "mag3110_attr_group", scope: !2, file: !128, line: 422, type: !3145, isLocal: true, isDefinition: true)
!4582 = !DIGlobalVariableExpression(var: !4583, expr: !DIExpression())
!4583 = distinct !DIGlobalVariable(name: "mag3110_attributes", scope: !2, file: !128, line: 415, type: !4584, isLocal: true, isDefinition: true)
!4584 = !DICompositeType(tag: DW_TAG_array_type, baseType: !305, size: 128, elements: !1077)
!4585 = !DIGlobalVariableExpression(var: !4586, expr: !DIExpression())
!4586 = distinct !DIGlobalVariable(name: "dev_attr_enable", scope: !2, file: !128, line: 341, type: !4587, isLocal: true, isDefinition: true)
!4587 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_attribute", file: !66, line: 551, size: 128, elements: !4588)
!4588 = !{!4589, !4590, !4595}
!4589 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !4587, file: !66, line: 552, baseType: !306, size: 64)
!4590 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !4587, file: !66, line: 553, baseType: !4591, size: 32, offset: 64)
!4591 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4592, size: 32)
!4592 = !DISubroutineType(types: !4593)
!4593 = !{!302, !3130, !4594, !271}
!4594 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4587, size: 32)
!4595 = !DIDerivedType(tag: DW_TAG_member, name: "store", scope: !4587, file: !66, line: 555, baseType: !4596, size: 32, offset: 96)
!4596 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4597, size: 32)
!4597 = !DISubroutineType(types: !4598)
!4598 = !{!302, !3130, !4594, !206, !315}
!4599 = !DIGlobalVariableExpression(var: !4600, expr: !DIExpression())
!4600 = distinct !DIGlobalVariable(name: "dev_attr_dr_mode", scope: !2, file: !128, line: 381, type: !4587, isLocal: true, isDefinition: true)
!4601 = !DIGlobalVariableExpression(var: !4602, expr: !DIExpression())
!4602 = distinct !DIGlobalVariable(name: "dev_attr_position", scope: !2, file: !128, line: 412, type: !4587, isLocal: true, isDefinition: true)
!4603 = !DIGlobalVariableExpression(var: !4604, expr: !DIExpression())
!4604 = distinct !DIGlobalVariable(name: "mag3110_pdata", scope: !2, file: !128, line: 103, type: !4546, isLocal: true, isDefinition: true)
!4605 = !DIGlobalVariableExpression(var: !4606, expr: !DIExpression())
!4606 = distinct !DIGlobalVariable(name: "mag3110_dev_pm_ops", scope: !2, file: !128, line: 627, type: !3192, isLocal: true, isDefinition: true)
!4607 = !DICompositeType(tag: DW_TAG_array_type, baseType: !207, size: 296, elements: !4608)
!4608 = !{!4609}
!4609 = !DISubrange(count: 37)
!4610 = !DIGlobalVariableExpression(var: !4611, expr: !DIExpression())
!4611 = distinct !DIGlobalVariable(name: "__this_module", scope: !4612, file: !4618, line: 8, type: !4648, isLocal: false, isDefinition: true)
!4612 = distinct !DICompileUnit(language: DW_LANG_C89, file: !4613, producer: "clang version 10.0.1 ", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4614, globals: !4615, splitDebugInlining: false, nameTableKind: None)
!4613 = !DIFile(filename: "/home/swb/pdg/arm_drivers/mag3110_drv.mod.c", directory: "/home/swb/ldr-linux")
!4614 = !{!5, !13}
!4615 = !{!4616, !4620, !4610, !4625, !4635, !4638, !4643}
!4616 = !DIGlobalVariableExpression(var: !4617, expr: !DIExpression())
!4617 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_vermagic8", scope: !4612, file: !4618, line: 5, type: !4619, isLocal: true, isDefinition: true, align: 8)
!4618 = !DIFile(filename: "pdg/arm_drivers/mag3110_drv.mod.c", directory: "/home/swb")
!4619 = !DICompositeType(tag: DW_TAG_array_type, baseType: !207, size: 512, elements: !437)
!4620 = !DIGlobalVariableExpression(var: !4621, expr: !DIExpression())
!4621 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_name9", scope: !4612, file: !4618, line: 6, type: !4622, isLocal: true, isDefinition: true, align: 8)
!4622 = !DICompositeType(tag: DW_TAG_array_type, baseType: !207, size: 136, elements: !4623)
!4623 = !{!4624}
!4624 = !DISubrange(count: 17)
!4625 = !DIGlobalVariableExpression(var: !4626, expr: !DIExpression())
!4626 = distinct !DIGlobalVariable(name: "____versions", scope: !4612, file: !4618, line: 22, type: !4627, isLocal: true, isDefinition: true)
!4627 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4628, size: 20992, elements: !4633)
!4628 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4629)
!4629 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "modversion_info", file: !6, line: 34, size: 512, elements: !4630)
!4630 = !{!4631, !4632}
!4631 = !DIDerivedType(tag: DW_TAG_member, name: "crc", scope: !4629, file: !6, line: 35, baseType: !377, size: 32)
!4632 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4629, file: !6, line: 36, baseType: !194, size: 480, offset: 32)
!4633 = !{!4634}
!4634 = !DISubrange(count: 41)
!4635 = !DIGlobalVariableExpression(var: !4636, expr: !DIExpression())
!4636 = distinct !DIGlobalVariable(name: "__module_depends", scope: !4612, file: !4618, line: 68, type: !4637, isLocal: true, isDefinition: true)
!4637 = !DICompositeType(tag: DW_TAG_array_type, baseType: !207, size: 72, elements: !3265)
!4638 = !DIGlobalVariableExpression(var: !4639, expr: !DIExpression())
!4639 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_alias10", scope: !4612, file: !4618, line: 73, type: !4640, isLocal: true, isDefinition: true, align: 8)
!4640 = !DICompositeType(tag: DW_TAG_array_type, baseType: !207, size: 144, elements: !4641)
!4641 = !{!4642}
!4642 = !DISubrange(count: 18)
!4643 = !DIGlobalVariableExpression(var: !4644, expr: !DIExpression())
!4644 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_srcversion11", scope: !4612, file: !4618, line: 75, type: !4645, isLocal: true, isDefinition: true, align: 8)
!4645 = !DICompositeType(tag: DW_TAG_array_type, baseType: !207, size: 280, elements: !4646)
!4646 = !{!4647}
!4647 = !DISubrange(count: 35)
!4648 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module", file: !6, line: 328, size: 4096, align: 512, elements: !4649)
!4649 = !{!4650, !4651, !4657, !4658, !5000, !5026, !5027, !5028, !5029, !5036, !5037, !5038, !5039, !5086, !5087, !5088, !5089, !5090, !5091, !5092, !5093, !5094, !5095, !5096, !5097, !5114, !5115, !5119, !5120, !5121, !5122, !5128, !5145, !5146, !5147, !5148, !5149, !5150, !5151, !5152, !5153, !5154}
!4650 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !4648, file: !6, line: 329, baseType: !5, size: 32)
!4651 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !4648, file: !6, line: 332, baseType: !4652, size: 64, offset: 32)
!4652 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_head", file: !188, line: 185, size: 64, elements: !4653)
!4653 = !{!4654, !4656}
!4654 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !4652, file: !188, line: 186, baseType: !4655, size: 32)
!4655 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4652, size: 32)
!4656 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !4652, file: !188, line: 186, baseType: !4655, size: 32, offset: 32)
!4657 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4648, file: !6, line: 335, baseType: !194, size: 480, offset: 96)
!4658 = !DIDerivedType(tag: DW_TAG_member, name: "mkobj", scope: !4648, file: !6, line: 338, baseType: !4659, size: 416, offset: 576)
!4659 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_kobject", file: !6, line: 42, size: 416, elements: !4660)
!4660 = !{!4661, !4990, !4992, !4993, !4994}
!4661 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !4659, file: !6, line: 43, baseType: !4662, size: 288)
!4662 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobject", file: !203, line: 65, size: 288, elements: !4663)
!4663 = !{!4664, !4665, !4666, !4668, !4725, !4771, !4977, !4985, !4986, !4987, !4988, !4989}
!4664 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4662, file: !203, line: 66, baseType: !206, size: 32)
!4665 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !4662, file: !203, line: 67, baseType: !4652, size: 64, offset: 32)
!4666 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !4662, file: !203, line: 68, baseType: !4667, size: 32, offset: 96)
!4667 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4662, size: 32)
!4668 = !DIDerivedType(tag: DW_TAG_member, name: "kset", scope: !4662, file: !203, line: 69, baseType: !4669, size: 32, offset: 128)
!4669 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4670, size: 32)
!4670 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kset", file: !203, line: 189, size: 416, elements: !4671)
!4671 = !{!4672, !4673, !4696, !4697}
!4672 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !4670, file: !203, line: 190, baseType: !4652, size: 64)
!4673 = !DIDerivedType(tag: DW_TAG_member, name: "list_lock", scope: !4670, file: !203, line: 191, baseType: !4674, size: 32, offset: 64)
!4674 = !DIDerivedType(tag: DW_TAG_typedef, name: "spinlock_t", file: !218, line: 76, baseType: !4675)
!4675 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "spinlock", file: !218, line: 64, size: 32, elements: !4676)
!4676 = !{!4677}
!4677 = !DIDerivedType(tag: DW_TAG_member, scope: !4675, file: !218, line: 65, baseType: !4678, size: 32)
!4678 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4675, file: !218, line: 65, size: 32, elements: !4679)
!4679 = !{!4680}
!4680 = !DIDerivedType(tag: DW_TAG_member, name: "rlock", scope: !4678, file: !218, line: 66, baseType: !4681, size: 32)
!4681 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "raw_spinlock", file: !218, line: 20, size: 32, elements: !4682)
!4682 = !{!4683}
!4683 = !DIDerivedType(tag: DW_TAG_member, name: "raw_lock", scope: !4681, file: !218, line: 21, baseType: !4684, size: 32)
!4684 = !DIDerivedType(tag: DW_TAG_typedef, name: "arch_spinlock_t", file: !229, line: 24, baseType: !4685)
!4685 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !229, line: 11, size: 32, elements: !4686)
!4686 = !{!4687}
!4687 = !DIDerivedType(tag: DW_TAG_member, scope: !4685, file: !229, line: 12, baseType: !4688, size: 32)
!4688 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4685, file: !229, line: 12, size: 32, elements: !4689)
!4689 = !{!4690, !4691}
!4690 = !DIDerivedType(tag: DW_TAG_member, name: "slock", scope: !4688, file: !229, line: 13, baseType: !236, size: 32)
!4691 = !DIDerivedType(tag: DW_TAG_member, name: "tickets", scope: !4688, file: !229, line: 22, baseType: !4692, size: 32)
!4692 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__raw_tickets", file: !229, line: 14, size: 32, elements: !4693)
!4693 = !{!4694, !4695}
!4694 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !4692, file: !229, line: 19, baseType: !242, size: 16)
!4695 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !4692, file: !229, line: 20, baseType: !242, size: 16, offset: 16)
!4696 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !4670, file: !203, line: 192, baseType: !4662, size: 288, offset: 96)
!4697 = !DIDerivedType(tag: DW_TAG_member, name: "uevent_ops", scope: !4670, file: !203, line: 193, baseType: !4698, size: 32, offset: 384)
!4698 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4699, size: 32)
!4699 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4700)
!4700 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kset_uevent_ops", file: !203, line: 153, size: 96, elements: !4701)
!4701 = !{!4702, !4707, !4712}
!4702 = !DIDerivedType(tag: DW_TAG_member, name: "filter", scope: !4700, file: !203, line: 154, baseType: !4703, size: 32)
!4703 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4704)
!4704 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4705, size: 32)
!4705 = !DISubroutineType(types: !4706)
!4706 = !{!181, !4669, !4667}
!4707 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4700, file: !203, line: 155, baseType: !4708, size: 32, offset: 32)
!4708 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4709)
!4709 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4710, size: 32)
!4710 = !DISubroutineType(types: !4711)
!4711 = !{!206, !4669, !4667}
!4712 = !DIDerivedType(tag: DW_TAG_member, name: "uevent", scope: !4700, file: !203, line: 156, baseType: !4713, size: 32, offset: 64)
!4713 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4714)
!4714 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4715, size: 32)
!4715 = !DISubroutineType(types: !4716)
!4716 = !{!181, !4669, !4667, !4717}
!4717 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4718, size: 32)
!4718 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_uevent_env", file: !203, line: 145, size: 17568, elements: !4719)
!4719 = !{!4720, !4721, !4722, !4723, !4724}
!4720 = !DIDerivedType(tag: DW_TAG_member, name: "argv", scope: !4718, file: !203, line: 146, baseType: !270, size: 96)
!4721 = !DIDerivedType(tag: DW_TAG_member, name: "envp", scope: !4718, file: !203, line: 147, baseType: !275, size: 1024, offset: 96)
!4722 = !DIDerivedType(tag: DW_TAG_member, name: "envp_idx", scope: !4718, file: !203, line: 148, baseType: !181, size: 32, offset: 1120)
!4723 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !4718, file: !203, line: 149, baseType: !280, size: 16384, offset: 1152)
!4724 = !DIDerivedType(tag: DW_TAG_member, name: "buflen", scope: !4718, file: !203, line: 150, baseType: !181, size: 32, offset: 17536)
!4725 = !DIDerivedType(tag: DW_TAG_member, name: "ktype", scope: !4662, file: !203, line: 70, baseType: !4726, size: 32, offset: 160)
!4726 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4727, size: 32)
!4727 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_type", file: !203, line: 137, size: 160, elements: !4728)
!4728 = !{!4729, !4733, !4751, !4753, !4767}
!4729 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !4727, file: !203, line: 138, baseType: !4730, size: 32)
!4730 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4731, size: 32)
!4731 = !DISubroutineType(types: !4732)
!4732 = !{null, !4667}
!4733 = !DIDerivedType(tag: DW_TAG_member, name: "sysfs_ops", scope: !4727, file: !203, line: 139, baseType: !4734, size: 32, offset: 32)
!4734 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4735, size: 32)
!4735 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4736)
!4736 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sysfs_ops", file: !296, line: 216, size: 64, elements: !4737)
!4737 = !{!4738, !4747}
!4738 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !4736, file: !296, line: 217, baseType: !4739, size: 32)
!4739 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4740, size: 32)
!4740 = !DISubroutineType(types: !4741)
!4741 = !{!302, !4667, !4742, !271}
!4742 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4743, size: 32)
!4743 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "attribute", file: !296, line: 30, size: 64, elements: !4744)
!4744 = !{!4745, !4746}
!4745 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4743, file: !296, line: 31, baseType: !206, size: 32)
!4746 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !4743, file: !296, line: 32, baseType: !310, size: 16, offset: 32)
!4747 = !DIDerivedType(tag: DW_TAG_member, name: "store", scope: !4736, file: !296, line: 218, baseType: !4748, size: 32, offset: 32)
!4748 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4749, size: 32)
!4749 = !DISubroutineType(types: !4750)
!4750 = !{!302, !4667, !4742, !206, !315}
!4751 = !DIDerivedType(tag: DW_TAG_member, name: "default_attrs", scope: !4727, file: !203, line: 140, baseType: !4752, size: 32, offset: 64)
!4752 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4742, size: 32)
!4753 = !DIDerivedType(tag: DW_TAG_member, name: "child_ns_type", scope: !4727, file: !203, line: 141, baseType: !4754, size: 32, offset: 96)
!4754 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4755, size: 32)
!4755 = !DISubroutineType(types: !4756)
!4756 = !{!4757, !4667}
!4757 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4758, size: 32)
!4758 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4759)
!4759 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_ns_type_operations", file: !14, line: 40, size: 192, elements: !4760)
!4760 = !{!4761, !4762, !4763, !4764, !4765, !4766}
!4761 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !4759, file: !14, line: 41, baseType: !13, size: 32)
!4762 = !DIDerivedType(tag: DW_TAG_member, name: "current_may_mount", scope: !4759, file: !14, line: 42, baseType: !329, size: 32, offset: 32)
!4763 = !DIDerivedType(tag: DW_TAG_member, name: "grab_current_ns", scope: !4759, file: !14, line: 43, baseType: !335, size: 32, offset: 64)
!4764 = !DIDerivedType(tag: DW_TAG_member, name: "netlink_ns", scope: !4759, file: !14, line: 44, baseType: !340, size: 32, offset: 96)
!4765 = !DIDerivedType(tag: DW_TAG_member, name: "initial_ns", scope: !4759, file: !14, line: 45, baseType: !348, size: 32, offset: 128)
!4766 = !DIDerivedType(tag: DW_TAG_member, name: "drop_ns", scope: !4759, file: !14, line: 46, baseType: !352, size: 32, offset: 160)
!4767 = !DIDerivedType(tag: DW_TAG_member, name: "namespace", scope: !4727, file: !203, line: 142, baseType: !4768, size: 32, offset: 128)
!4768 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4769, size: 32)
!4769 = !DISubroutineType(types: !4770)
!4770 = !{!343, !4667}
!4771 = !DIDerivedType(tag: DW_TAG_member, name: "sd", scope: !4662, file: !203, line: 71, baseType: !4772, size: 32, offset: 192)
!4772 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4773, size: 32)
!4773 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_node", file: !362, line: 128, size: 704, elements: !4774)
!4774 = !{!4775, !4780, !4781, !4782, !4783, !4790, !4791, !4792, !4964, !4965, !4974, !4975, !4976}
!4775 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !4773, file: !362, line: 129, baseType: !4776, size: 32)
!4776 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_t", file: !188, line: 177, baseType: !4777)
!4777 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !188, line: 175, size: 32, elements: !4778)
!4778 = !{!4779}
!4779 = !DIDerivedType(tag: DW_TAG_member, name: "counter", scope: !4777, file: !188, line: 176, baseType: !181, size: 32)
!4780 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !4773, file: !362, line: 130, baseType: !4776, size: 32, offset: 32)
!4781 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !4773, file: !362, line: 140, baseType: !4772, size: 32, offset: 64)
!4782 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4773, file: !362, line: 141, baseType: !206, size: 32, offset: 96)
!4783 = !DIDerivedType(tag: DW_TAG_member, name: "rb", scope: !4773, file: !362, line: 143, baseType: !4784, size: 96, align: 32, offset: 128)
!4784 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rb_node", file: !374, line: 36, size: 96, align: 32, elements: !4785)
!4785 = !{!4786, !4787, !4789}
!4786 = !DIDerivedType(tag: DW_TAG_member, name: "__rb_parent_color", scope: !4784, file: !374, line: 37, baseType: !377, size: 32)
!4787 = !DIDerivedType(tag: DW_TAG_member, name: "rb_right", scope: !4784, file: !374, line: 38, baseType: !4788, size: 32, offset: 32)
!4788 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4784, size: 32)
!4789 = !DIDerivedType(tag: DW_TAG_member, name: "rb_left", scope: !4784, file: !374, line: 39, baseType: !4788, size: 32, offset: 64)
!4790 = !DIDerivedType(tag: DW_TAG_member, name: "ns", scope: !4773, file: !362, line: 145, baseType: !343, size: 32, offset: 224)
!4791 = !DIDerivedType(tag: DW_TAG_member, name: "hash", scope: !4773, file: !362, line: 146, baseType: !7, size: 32, offset: 256)
!4792 = !DIDerivedType(tag: DW_TAG_member, scope: !4773, file: !362, line: 147, baseType: !4793, size: 192, offset: 320)
!4793 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4773, file: !362, line: 147, size: 192, elements: !4794)
!4794 = !{!4795, !4882, !4886}
!4795 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !4793, file: !362, line: 148, baseType: !4796, size: 96)
!4796 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_dir", file: !362, line: 81, size: 96, elements: !4797)
!4797 = !{!4798, !4799, !4803}
!4798 = !DIDerivedType(tag: DW_TAG_member, name: "subdirs", scope: !4796, file: !362, line: 82, baseType: !377, size: 32)
!4799 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !4796, file: !362, line: 84, baseType: !4800, size: 32, offset: 32)
!4800 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rb_root", file: !374, line: 43, size: 32, elements: !4801)
!4801 = !{!4802}
!4802 = !DIDerivedType(tag: DW_TAG_member, name: "rb_node", scope: !4800, file: !374, line: 44, baseType: !4788, size: 32)
!4803 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !4796, file: !362, line: 90, baseType: !4804, size: 32, offset: 64)
!4804 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4805, size: 32)
!4805 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_root", file: !362, line: 181, size: 384, elements: !4806)
!4806 = !{!4807, !4808, !4809, !4843, !4844, !4875, !4876}
!4807 = !DIDerivedType(tag: DW_TAG_member, name: "kn", scope: !4805, file: !362, line: 183, baseType: !4772, size: 32)
!4808 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4805, file: !362, line: 184, baseType: !7, size: 32, offset: 32)
!4809 = !DIDerivedType(tag: DW_TAG_member, name: "ino_idr", scope: !4805, file: !362, line: 187, baseType: !4810, size: 96, offset: 64)
!4810 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "idr", file: !402, line: 19, size: 96, elements: !4811)
!4811 = !{!4812, !4842}
!4812 = !DIDerivedType(tag: DW_TAG_member, name: "idr_rt", scope: !4810, file: !402, line: 20, baseType: !4813, size: 64)
!4813 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "radix_tree_root", file: !406, line: 112, size: 64, elements: !4814)
!4814 = !{!4815, !4816}
!4815 = !DIDerivedType(tag: DW_TAG_member, name: "gfp_mask", scope: !4813, file: !406, line: 113, baseType: !409, size: 32)
!4816 = !DIDerivedType(tag: DW_TAG_member, name: "rnode", scope: !4813, file: !406, line: 114, baseType: !4817, size: 32, offset: 32)
!4817 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4818, size: 32)
!4818 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "radix_tree_node", file: !406, line: 93, size: 2400, elements: !4819)
!4819 = !{!4820, !4821, !4822, !4823, !4824, !4825, !4827, !4840, !4841}
!4820 = !DIDerivedType(tag: DW_TAG_member, name: "shift", scope: !4818, file: !406, line: 94, baseType: !415, size: 8)
!4821 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !4818, file: !406, line: 95, baseType: !415, size: 8, offset: 8)
!4822 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !4818, file: !406, line: 96, baseType: !415, size: 8, offset: 16)
!4823 = !DIDerivedType(tag: DW_TAG_member, name: "exceptional", scope: !4818, file: !406, line: 97, baseType: !415, size: 8, offset: 24)
!4824 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !4818, file: !406, line: 98, baseType: !4817, size: 32, offset: 32)
!4825 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !4818, file: !406, line: 99, baseType: !4826, size: 32, offset: 64)
!4826 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4813, size: 32)
!4827 = !DIDerivedType(tag: DW_TAG_member, scope: !4818, file: !406, line: 100, baseType: !4828, size: 64, offset: 96)
!4828 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4818, file: !406, line: 100, size: 64, elements: !4829)
!4829 = !{!4830, !4831}
!4830 = !DIDerivedType(tag: DW_TAG_member, name: "private_list", scope: !4828, file: !406, line: 101, baseType: !4652, size: 64)
!4831 = !DIDerivedType(tag: DW_TAG_member, name: "callback_head", scope: !4828, file: !406, line: 102, baseType: !4832, size: 64, align: 32)
!4832 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "callback_head", file: !188, line: 223, size: 64, align: 32, elements: !4833)
!4833 = !{!4834, !4836}
!4834 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !4832, file: !188, line: 224, baseType: !4835, size: 32)
!4835 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4832, size: 32)
!4836 = !DIDerivedType(tag: DW_TAG_member, name: "func", scope: !4832, file: !188, line: 225, baseType: !4837, size: 32, offset: 32)
!4837 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4838, size: 32)
!4838 = !DISubroutineType(types: !4839)
!4839 = !{null, !4835}
!4840 = !DIDerivedType(tag: DW_TAG_member, name: "slots", scope: !4818, file: !406, line: 104, baseType: !436, size: 2048, offset: 160)
!4841 = !DIDerivedType(tag: DW_TAG_member, name: "tags", scope: !4818, file: !406, line: 105, baseType: !440, size: 192, offset: 2208)
!4842 = !DIDerivedType(tag: DW_TAG_member, name: "idr_next", scope: !4810, file: !402, line: 21, baseType: !7, size: 32, offset: 64)
!4843 = !DIDerivedType(tag: DW_TAG_member, name: "next_generation", scope: !4805, file: !362, line: 188, baseType: !236, size: 32, offset: 160)
!4844 = !DIDerivedType(tag: DW_TAG_member, name: "syscall_ops", scope: !4805, file: !362, line: 189, baseType: !4845, size: 32, offset: 192)
!4845 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4846, size: 32)
!4846 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_syscall_ops", file: !362, line: 168, size: 192, elements: !4847)
!4847 = !{!4848, !4852, !4859, !4863, !4867, !4871}
!4848 = !DIDerivedType(tag: DW_TAG_member, name: "remount_fs", scope: !4846, file: !362, line: 169, baseType: !4849, size: 32)
!4849 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4850, size: 32)
!4850 = !DISubroutineType(types: !4851)
!4851 = !{!181, !4804, !453, !271}
!4852 = !DIDerivedType(tag: DW_TAG_member, name: "show_options", scope: !4846, file: !362, line: 170, baseType: !4853, size: 32, offset: 32)
!4853 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4854, size: 32)
!4854 = !DISubroutineType(types: !4855)
!4855 = !{!181, !4856, !4804}
!4856 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4857, size: 32)
!4857 = !DICompositeType(tag: DW_TAG_structure_type, name: "seq_file", file: !4858, line: 23, flags: DIFlagFwdDecl)
!4858 = !DIFile(filename: "./arch/arm/include/asm/smp.h", directory: "/home/swb/ldr-linux")
!4859 = !DIDerivedType(tag: DW_TAG_member, name: "mkdir", scope: !4846, file: !362, line: 172, baseType: !4860, size: 32, offset: 64)
!4860 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4861, size: 32)
!4861 = !DISubroutineType(types: !4862)
!4862 = !{!181, !4772, !206, !310}
!4863 = !DIDerivedType(tag: DW_TAG_member, name: "rmdir", scope: !4846, file: !362, line: 174, baseType: !4864, size: 32, offset: 96)
!4864 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4865, size: 32)
!4865 = !DISubroutineType(types: !4866)
!4866 = !{!181, !4772}
!4867 = !DIDerivedType(tag: DW_TAG_member, name: "rename", scope: !4846, file: !362, line: 175, baseType: !4868, size: 32, offset: 128)
!4868 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4869, size: 32)
!4869 = !DISubroutineType(types: !4870)
!4870 = !{!181, !4772, !4772, !206}
!4871 = !DIDerivedType(tag: DW_TAG_member, name: "show_path", scope: !4846, file: !362, line: 177, baseType: !4872, size: 32, offset: 160)
!4872 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4873, size: 32)
!4873 = !DISubroutineType(types: !4874)
!4874 = !{!181, !4856, !4772, !4804}
!4875 = !DIDerivedType(tag: DW_TAG_member, name: "supers", scope: !4805, file: !362, line: 192, baseType: !4652, size: 64, offset: 224)
!4876 = !DIDerivedType(tag: DW_TAG_member, name: "deactivate_waitq", scope: !4805, file: !362, line: 194, baseType: !4877, size: 96, offset: 288)
!4877 = !DIDerivedType(tag: DW_TAG_typedef, name: "wait_queue_head_t", file: !1271, line: 38, baseType: !4878)
!4878 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "wait_queue_head", file: !1271, line: 34, size: 96, elements: !4879)
!4879 = !{!4880, !4881}
!4880 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !4878, file: !1271, line: 35, baseType: !4674, size: 32)
!4881 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !4878, file: !1271, line: 36, baseType: !4652, size: 64, offset: 32)
!4882 = !DIDerivedType(tag: DW_TAG_member, name: "symlink", scope: !4793, file: !362, line: 149, baseType: !4883, size: 32)
!4883 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_symlink", file: !362, line: 93, size: 32, elements: !4884)
!4884 = !{!4885}
!4885 = !DIDerivedType(tag: DW_TAG_member, name: "target_kn", scope: !4883, file: !362, line: 94, baseType: !4772, size: 32)
!4886 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !4793, file: !362, line: 150, baseType: !4887, size: 192)
!4887 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_attr", file: !362, line: 97, size: 192, elements: !4888)
!4888 = !{!4889, !4961, !4962, !4963}
!4889 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !4887, file: !362, line: 98, baseType: !4890, size: 32)
!4890 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4891, size: 32)
!4891 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4892)
!4892 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_ops", file: !362, line: 217, size: 352, elements: !4893)
!4893 = !{!4894, !4927, !4931, !4935, !4939, !4943, !4947, !4951, !4952, !4953, !4954}
!4894 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !4892, file: !362, line: 222, baseType: !4895, size: 32)
!4895 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4896, size: 32)
!4896 = !DISubroutineType(types: !4897)
!4897 = !{!181, !4898}
!4898 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4899, size: 32)
!4899 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_open_file", file: !362, line: 197, size: 672, elements: !4900)
!4900 = !{!4901, !4902, !4906, !4907, !4908, !4919, !4920, !4921, !4922, !4923, !4924, !4925, !4926}
!4901 = !DIDerivedType(tag: DW_TAG_member, name: "kn", scope: !4899, file: !362, line: 199, baseType: !4772, size: 32)
!4902 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !4899, file: !362, line: 200, baseType: !4903, size: 32, offset: 32)
!4903 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4904, size: 32)
!4904 = !DICompositeType(tag: DW_TAG_structure_type, name: "file", file: !4905, line: 12, flags: DIFlagFwdDecl)
!4905 = !DIFile(filename: "./include/linux/umh.h", directory: "/home/swb/ldr-linux")
!4906 = !DIDerivedType(tag: DW_TAG_member, name: "seq_file", scope: !4899, file: !362, line: 201, baseType: !4856, size: 32, offset: 64)
!4907 = !DIDerivedType(tag: DW_TAG_member, name: "priv", scope: !4899, file: !362, line: 202, baseType: !338, size: 32, offset: 96)
!4908 = !DIDerivedType(tag: DW_TAG_member, name: "mutex", scope: !4899, file: !362, line: 205, baseType: !4909, size: 160, offset: 128)
!4909 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mutex", file: !477, line: 54, size: 160, elements: !4910)
!4910 = !{!4911, !4913, !4914, !4918}
!4911 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !4909, file: !477, line: 55, baseType: !4912, size: 32)
!4912 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_long_t", file: !481, line: 31, baseType: !4776)
!4913 = !DIDerivedType(tag: DW_TAG_member, name: "wait_lock", scope: !4909, file: !477, line: 56, baseType: !4674, size: 32, offset: 32)
!4914 = !DIDerivedType(tag: DW_TAG_member, name: "osq", scope: !4909, file: !477, line: 58, baseType: !4915, size: 32, offset: 64)
!4915 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "optimistic_spin_queue", file: !485, line: 15, size: 32, elements: !4916)
!4916 = !{!4917}
!4917 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !4915, file: !485, line: 20, baseType: !4776, size: 32)
!4918 = !DIDerivedType(tag: DW_TAG_member, name: "wait_list", scope: !4909, file: !477, line: 60, baseType: !4652, size: 64, offset: 96)
!4919 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc_mutex", scope: !4899, file: !362, line: 206, baseType: !4909, size: 160, offset: 288)
!4920 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !4899, file: !362, line: 207, baseType: !181, size: 32, offset: 448)
!4921 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !4899, file: !362, line: 208, baseType: !4652, size: 64, offset: 480)
!4922 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc_buf", scope: !4899, file: !362, line: 209, baseType: !271, size: 32, offset: 544)
!4923 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_write_len", scope: !4899, file: !362, line: 211, baseType: !315, size: 32, offset: 576)
!4924 = !DIDerivedType(tag: DW_TAG_member, name: "mmapped", scope: !4899, file: !362, line: 212, baseType: !332, size: 1, offset: 608, flags: DIFlagBitField, extraData: i64 608)
!4925 = !DIDerivedType(tag: DW_TAG_member, name: "released", scope: !4899, file: !362, line: 213, baseType: !332, size: 1, offset: 609, flags: DIFlagBitField, extraData: i64 608)
!4926 = !DIDerivedType(tag: DW_TAG_member, name: "vm_ops", scope: !4899, file: !362, line: 214, baseType: !1171, size: 32, offset: 640)
!4927 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !4892, file: !362, line: 223, baseType: !4928, size: 32, offset: 32)
!4928 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4929, size: 32)
!4929 = !DISubroutineType(types: !4930)
!4930 = !{null, !4898}
!4931 = !DIDerivedType(tag: DW_TAG_member, name: "seq_show", scope: !4892, file: !362, line: 236, baseType: !4932, size: 32, offset: 64)
!4932 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4933, size: 32)
!4933 = !DISubroutineType(types: !4934)
!4934 = !{!181, !4856, !338}
!4935 = !DIDerivedType(tag: DW_TAG_member, name: "seq_start", scope: !4892, file: !362, line: 238, baseType: !4936, size: 32, offset: 96)
!4936 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4937, size: 32)
!4937 = !DISubroutineType(types: !4938)
!4938 = !{!338, !4856, !498}
!4939 = !DIDerivedType(tag: DW_TAG_member, name: "seq_next", scope: !4892, file: !362, line: 239, baseType: !4940, size: 32, offset: 128)
!4940 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4941, size: 32)
!4941 = !DISubroutineType(types: !4942)
!4942 = !{!338, !4856, !338, !498}
!4943 = !DIDerivedType(tag: DW_TAG_member, name: "seq_stop", scope: !4892, file: !362, line: 240, baseType: !4944, size: 32, offset: 160)
!4944 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4945, size: 32)
!4945 = !DISubroutineType(types: !4946)
!4946 = !{null, !4856, !338}
!4947 = !DIDerivedType(tag: DW_TAG_member, name: "read", scope: !4892, file: !362, line: 242, baseType: !4948, size: 32, offset: 192)
!4948 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4949, size: 32)
!4949 = !DISubroutineType(types: !4950)
!4950 = !{!302, !4898, !271, !315, !468}
!4951 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_write_len", scope: !4892, file: !362, line: 252, baseType: !315, size: 32, offset: 224)
!4952 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc", scope: !4892, file: !362, line: 259, baseType: !332, size: 8, offset: 256)
!4953 = !DIDerivedType(tag: DW_TAG_member, name: "write", scope: !4892, file: !362, line: 260, baseType: !4948, size: 32, offset: 288)
!4954 = !DIDerivedType(tag: DW_TAG_member, name: "mmap", scope: !4892, file: !362, line: 263, baseType: !4955, size: 32, offset: 320)
!4955 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4956, size: 32)
!4956 = !DISubroutineType(types: !4957)
!4957 = !{!181, !4898, !4958}
!4958 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4959, size: 32)
!4959 = !DICompositeType(tag: DW_TAG_structure_type, name: "vm_area_struct", file: !4960, line: 111, flags: DIFlagFwdDecl)
!4960 = !DIFile(filename: "./arch/arm/include/asm/page.h", directory: "/home/swb/ldr-linux")
!4961 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !4887, file: !362, line: 99, baseType: !2831, size: 32, offset: 32)
!4962 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !4887, file: !362, line: 100, baseType: !468, size: 64, offset: 64)
!4963 = !DIDerivedType(tag: DW_TAG_member, name: "notify_next", scope: !4887, file: !362, line: 101, baseType: !4772, size: 32, offset: 128)
!4964 = !DIDerivedType(tag: DW_TAG_member, name: "priv", scope: !4773, file: !362, line: 153, baseType: !338, size: 32, offset: 512)
!4965 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !4773, file: !362, line: 155, baseType: !4966, size: 64, offset: 576)
!4966 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "kernfs_node_id", file: !362, line: 105, size: 64, elements: !4967)
!4967 = !{!4968, !4973}
!4968 = !DIDerivedType(tag: DW_TAG_member, scope: !4966, file: !362, line: 106, baseType: !4969, size: 64)
!4969 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !4966, file: !362, line: 106, size: 64, elements: !4970)
!4970 = !{!4971, !4972}
!4971 = !DIDerivedType(tag: DW_TAG_member, name: "ino", scope: !4969, file: !362, line: 113, baseType: !236, size: 32)
!4972 = !DIDerivedType(tag: DW_TAG_member, name: "generation", scope: !4969, file: !362, line: 114, baseType: !236, size: 32, offset: 32)
!4973 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !4966, file: !362, line: 116, baseType: !473, size: 64)
!4974 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4773, file: !362, line: 156, baseType: !243, size: 16, offset: 640)
!4975 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !4773, file: !362, line: 157, baseType: !310, size: 16, offset: 656)
!4976 = !DIDerivedType(tag: DW_TAG_member, name: "iattr", scope: !4773, file: !362, line: 158, baseType: !2848, size: 32, offset: 672)
!4977 = !DIDerivedType(tag: DW_TAG_member, name: "kref", scope: !4662, file: !203, line: 72, baseType: !4978, size: 32, offset: 224)
!4978 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kref", file: !2852, line: 21, size: 32, elements: !4979)
!4979 = !{!4980}
!4980 = !DIDerivedType(tag: DW_TAG_member, name: "refcount", scope: !4978, file: !2852, line: 22, baseType: !4981, size: 32)
!4981 = !DIDerivedType(tag: DW_TAG_typedef, name: "refcount_t", file: !1470, line: 20, baseType: !4982)
!4982 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "refcount_struct", file: !1470, line: 18, size: 32, elements: !4983)
!4983 = !{!4984}
!4984 = !DIDerivedType(tag: DW_TAG_member, name: "refs", scope: !4982, file: !1470, line: 19, baseType: !4776, size: 32)
!4985 = !DIDerivedType(tag: DW_TAG_member, name: "state_initialized", scope: !4662, file: !203, line: 76, baseType: !7, size: 1, offset: 256, flags: DIFlagBitField, extraData: i64 256)
!4986 = !DIDerivedType(tag: DW_TAG_member, name: "state_in_sysfs", scope: !4662, file: !203, line: 77, baseType: !7, size: 1, offset: 257, flags: DIFlagBitField, extraData: i64 256)
!4987 = !DIDerivedType(tag: DW_TAG_member, name: "state_add_uevent_sent", scope: !4662, file: !203, line: 78, baseType: !7, size: 1, offset: 258, flags: DIFlagBitField, extraData: i64 256)
!4988 = !DIDerivedType(tag: DW_TAG_member, name: "state_remove_uevent_sent", scope: !4662, file: !203, line: 79, baseType: !7, size: 1, offset: 259, flags: DIFlagBitField, extraData: i64 256)
!4989 = !DIDerivedType(tag: DW_TAG_member, name: "uevent_suppress", scope: !4662, file: !203, line: 80, baseType: !7, size: 1, offset: 260, flags: DIFlagBitField, extraData: i64 256)
!4990 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !4659, file: !6, line: 44, baseType: !4991, size: 32, offset: 288)
!4991 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4648, size: 32)
!4992 = !DIDerivedType(tag: DW_TAG_member, name: "drivers_dir", scope: !4659, file: !6, line: 45, baseType: !4667, size: 32, offset: 320)
!4993 = !DIDerivedType(tag: DW_TAG_member, name: "mp", scope: !4659, file: !6, line: 46, baseType: !2863, size: 32, offset: 352)
!4994 = !DIDerivedType(tag: DW_TAG_member, name: "kobj_completion", scope: !4659, file: !6, line: 47, baseType: !4995, size: 32, offset: 384)
!4995 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4996, size: 32)
!4996 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "completion", file: !1266, line: 29, size: 128, elements: !4997)
!4997 = !{!4998, !4999}
!4998 = !DIDerivedType(tag: DW_TAG_member, name: "done", scope: !4996, file: !1266, line: 30, baseType: !7, size: 32)
!4999 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !4996, file: !1266, line: 31, baseType: !4877, size: 96, offset: 32)
!5000 = !DIDerivedType(tag: DW_TAG_member, name: "modinfo_attrs", scope: !4648, file: !6, line: 339, baseType: !5001, size: 32, offset: 992)
!5001 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5002, size: 32)
!5002 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_attribute", file: !6, line: 50, size: 224, elements: !5003)
!5003 = !{!5004, !5005, !5010, !5014, !5018, !5022}
!5004 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !5002, file: !6, line: 51, baseType: !4743, size: 64)
!5005 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !5002, file: !6, line: 52, baseType: !5006, size: 32, offset: 64)
!5006 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5007, size: 32)
!5007 = !DISubroutineType(types: !5008)
!5008 = !{!302, !5001, !5009, !271}
!5009 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4659, size: 32)
!5010 = !DIDerivedType(tag: DW_TAG_member, name: "store", scope: !5002, file: !6, line: 54, baseType: !5011, size: 32, offset: 96)
!5011 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5012, size: 32)
!5012 = !DISubroutineType(types: !5013)
!5013 = !{!302, !5001, !5009, !206, !315}
!5014 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !5002, file: !6, line: 56, baseType: !5015, size: 32, offset: 128)
!5015 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5016, size: 32)
!5016 = !DISubroutineType(types: !5017)
!5017 = !{null, !4991, !206}
!5018 = !DIDerivedType(tag: DW_TAG_member, name: "test", scope: !5002, file: !6, line: 57, baseType: !5019, size: 32, offset: 160)
!5019 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5020, size: 32)
!5020 = !DISubroutineType(types: !5021)
!5021 = !{!181, !4991}
!5022 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !5002, file: !6, line: 58, baseType: !5023, size: 32, offset: 192)
!5023 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5024, size: 32)
!5024 = !DISubroutineType(types: !5025)
!5025 = !{null, !4991}
!5026 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !4648, file: !6, line: 340, baseType: !206, size: 32, offset: 1024)
!5027 = !DIDerivedType(tag: DW_TAG_member, name: "srcversion", scope: !4648, file: !6, line: 341, baseType: !206, size: 32, offset: 1056)
!5028 = !DIDerivedType(tag: DW_TAG_member, name: "holders_dir", scope: !4648, file: !6, line: 342, baseType: !4667, size: 32, offset: 1088)
!5029 = !DIDerivedType(tag: DW_TAG_member, name: "syms", scope: !4648, file: !6, line: 345, baseType: !5030, size: 32, offset: 1120)
!5030 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5031, size: 32)
!5031 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5032)
!5032 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_symbol", file: !2899, line: 27, size: 64, elements: !5033)
!5033 = !{!5034, !5035}
!5034 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !5032, file: !2899, line: 29, baseType: !377, size: 32)
!5035 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !5032, file: !2899, line: 30, baseType: !206, size: 32, offset: 32)
!5036 = !DIDerivedType(tag: DW_TAG_member, name: "crcs", scope: !4648, file: !6, line: 346, baseType: !2904, size: 32, offset: 1152)
!5037 = !DIDerivedType(tag: DW_TAG_member, name: "num_syms", scope: !4648, file: !6, line: 347, baseType: !7, size: 32, offset: 1184)
!5038 = !DIDerivedType(tag: DW_TAG_member, name: "param_lock", scope: !4648, file: !6, line: 351, baseType: !4909, size: 160, offset: 1216)
!5039 = !DIDerivedType(tag: DW_TAG_member, name: "kp", scope: !4648, file: !6, line: 353, baseType: !5040, size: 32, offset: 1376)
!5040 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5041, size: 32)
!5041 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_param", file: !2912, line: 71, size: 160, elements: !5042)
!5042 = !{!5043, !5044, !5045, !5062, !5063, !5064, !5065}
!5043 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !5041, file: !2912, line: 72, baseType: !206, size: 32)
!5044 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !5041, file: !2912, line: 73, baseType: !4991, size: 32, offset: 32)
!5045 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !5041, file: !2912, line: 74, baseType: !5046, size: 32, offset: 64)
!5046 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5047, size: 32)
!5047 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5048)
!5048 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_param_ops", file: !2912, line: 49, size: 128, elements: !5049)
!5049 = !{!5050, !5051, !5057, !5061}
!5050 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !5048, file: !2912, line: 51, baseType: !7, size: 32)
!5051 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !5048, file: !2912, line: 53, baseType: !5052, size: 32, offset: 32)
!5052 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5053, size: 32)
!5053 = !DISubroutineType(types: !5054)
!5054 = !{!181, !206, !5055}
!5055 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5056, size: 32)
!5056 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5041)
!5057 = !DIDerivedType(tag: DW_TAG_member, name: "get", scope: !5048, file: !2912, line: 55, baseType: !5058, size: 32, offset: 64)
!5058 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5059, size: 32)
!5059 = !DISubroutineType(types: !5060)
!5060 = !{!181, !271, !5055}
!5061 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !5048, file: !2912, line: 57, baseType: !352, size: 32, offset: 96)
!5062 = !DIDerivedType(tag: DW_TAG_member, name: "perm", scope: !5041, file: !2912, line: 75, baseType: !2934, size: 16, offset: 96)
!5063 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !5041, file: !2912, line: 76, baseType: !2936, size: 8, offset: 112)
!5064 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !5041, file: !2912, line: 77, baseType: !1095, size: 8, offset: 120)
!5065 = !DIDerivedType(tag: DW_TAG_member, scope: !5041, file: !2912, line: 78, baseType: !5066, size: 32, offset: 128)
!5066 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !5041, file: !2912, line: 78, size: 32, elements: !5067)
!5067 = !{!5068, !5069, !5076}
!5068 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !5066, file: !2912, line: 79, baseType: !338, size: 32)
!5069 = !DIDerivedType(tag: DW_TAG_member, name: "str", scope: !5066, file: !2912, line: 80, baseType: !5070, size: 32)
!5070 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5071, size: 32)
!5071 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5072)
!5072 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kparam_string", file: !2912, line: 88, size: 64, elements: !5073)
!5073 = !{!5074, !5075}
!5074 = !DIDerivedType(tag: DW_TAG_member, name: "maxlen", scope: !5072, file: !2912, line: 89, baseType: !7, size: 32)
!5075 = !DIDerivedType(tag: DW_TAG_member, name: "string", scope: !5072, file: !2912, line: 90, baseType: !271, size: 32, offset: 32)
!5076 = !DIDerivedType(tag: DW_TAG_member, name: "arr", scope: !5066, file: !2912, line: 81, baseType: !5077, size: 32)
!5077 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5078, size: 32)
!5078 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5079)
!5079 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kparam_array", file: !2912, line: 94, size: 160, elements: !5080)
!5080 = !{!5081, !5082, !5083, !5084, !5085}
!5081 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !5079, file: !2912, line: 96, baseType: !7, size: 32)
!5082 = !DIDerivedType(tag: DW_TAG_member, name: "elemsize", scope: !5079, file: !2912, line: 97, baseType: !7, size: 32, offset: 32)
!5083 = !DIDerivedType(tag: DW_TAG_member, name: "num", scope: !5079, file: !2912, line: 98, baseType: !2263, size: 32, offset: 64)
!5084 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !5079, file: !2912, line: 99, baseType: !5046, size: 32, offset: 96)
!5085 = !DIDerivedType(tag: DW_TAG_member, name: "elem", scope: !5079, file: !2912, line: 100, baseType: !338, size: 32, offset: 128)
!5086 = !DIDerivedType(tag: DW_TAG_member, name: "num_kp", scope: !4648, file: !6, line: 354, baseType: !7, size: 32, offset: 1408)
!5087 = !DIDerivedType(tag: DW_TAG_member, name: "num_gpl_syms", scope: !4648, file: !6, line: 357, baseType: !7, size: 32, offset: 1440)
!5088 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_syms", scope: !4648, file: !6, line: 358, baseType: !5030, size: 32, offset: 1472)
!5089 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_crcs", scope: !4648, file: !6, line: 359, baseType: !2904, size: 32, offset: 1504)
!5090 = !DIDerivedType(tag: DW_TAG_member, name: "async_probe_requested", scope: !4648, file: !6, line: 378, baseType: !332, size: 8, offset: 1536)
!5091 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_future_syms", scope: !4648, file: !6, line: 381, baseType: !5030, size: 32, offset: 1568)
!5092 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_future_crcs", scope: !4648, file: !6, line: 382, baseType: !2904, size: 32, offset: 1600)
!5093 = !DIDerivedType(tag: DW_TAG_member, name: "num_gpl_future_syms", scope: !4648, file: !6, line: 383, baseType: !7, size: 32, offset: 1632)
!5094 = !DIDerivedType(tag: DW_TAG_member, name: "num_exentries", scope: !4648, file: !6, line: 386, baseType: !7, size: 32, offset: 1664)
!5095 = !DIDerivedType(tag: DW_TAG_member, name: "extable", scope: !4648, file: !6, line: 387, baseType: !2970, size: 32, offset: 1696)
!5096 = !DIDerivedType(tag: DW_TAG_member, name: "init", scope: !4648, file: !6, line: 390, baseType: !2973, size: 32, offset: 1728)
!5097 = !DIDerivedType(tag: DW_TAG_member, name: "core_layout", scope: !4648, file: !6, line: 393, baseType: !5098, size: 384, align: 512, offset: 2048)
!5098 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_layout", file: !6, line: 289, size: 384, elements: !5099)
!5099 = !{!5100, !5101, !5102, !5103, !5104, !5105}
!5100 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !5098, file: !6, line: 291, baseType: !338, size: 32)
!5101 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !5098, file: !6, line: 293, baseType: !7, size: 32, offset: 32)
!5102 = !DIDerivedType(tag: DW_TAG_member, name: "text_size", scope: !5098, file: !6, line: 295, baseType: !7, size: 32, offset: 64)
!5103 = !DIDerivedType(tag: DW_TAG_member, name: "ro_size", scope: !5098, file: !6, line: 297, baseType: !7, size: 32, offset: 96)
!5104 = !DIDerivedType(tag: DW_TAG_member, name: "ro_after_init_size", scope: !5098, file: !6, line: 299, baseType: !7, size: 32, offset: 128)
!5105 = !DIDerivedType(tag: DW_TAG_member, name: "mtn", scope: !5098, file: !6, line: 302, baseType: !5106, size: 224, offset: 160)
!5106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_tree_node", file: !6, line: 284, size: 224, elements: !5107)
!5107 = !{!5108, !5109}
!5108 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !5106, file: !6, line: 285, baseType: !4991, size: 32)
!5109 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !5106, file: !6, line: 286, baseType: !5110, size: 192, offset: 32)
!5110 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "latch_tree_node", file: !2990, line: 39, size: 192, elements: !5111)
!5111 = !{!5112}
!5112 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !5110, file: !2990, line: 40, baseType: !5113, size: 192)
!5113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4784, size: 192, elements: !738)
!5114 = !DIDerivedType(tag: DW_TAG_member, name: "init_layout", scope: !4648, file: !6, line: 394, baseType: !5098, size: 384, offset: 2432)
!5115 = !DIDerivedType(tag: DW_TAG_member, name: "arch", scope: !4648, file: !6, line: 397, baseType: !5116, size: 224, offset: 2816)
!5116 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_arch_specific", file: !2997, line: 27, size: 224, elements: !5117)
!5117 = !{!5118}
!5118 = !DIDerivedType(tag: DW_TAG_member, name: "unwind", scope: !5116, file: !2997, line: 29, baseType: !3000, size: 224)
!5119 = !DIDerivedType(tag: DW_TAG_member, name: "taints", scope: !4648, file: !6, line: 399, baseType: !377, size: 32, offset: 3040)
!5120 = !DIDerivedType(tag: DW_TAG_member, name: "num_bugs", scope: !4648, file: !6, line: 403, baseType: !7, size: 32, offset: 3072)
!5121 = !DIDerivedType(tag: DW_TAG_member, name: "bug_list", scope: !4648, file: !6, line: 404, baseType: !4652, size: 64, offset: 3104)
!5122 = !DIDerivedType(tag: DW_TAG_member, name: "bug_table", scope: !4648, file: !6, line: 405, baseType: !5123, size: 32, offset: 3168)
!5123 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5124, size: 32)
!5124 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bug_entry", file: !3011, line: 21, size: 64, elements: !5125)
!5125 = !{!5126, !5127}
!5126 = !DIDerivedType(tag: DW_TAG_member, name: "bug_addr", scope: !5124, file: !3011, line: 23, baseType: !377, size: 32)
!5127 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !5124, file: !3011, line: 35, baseType: !243, size: 16, offset: 32)
!5128 = !DIDerivedType(tag: DW_TAG_member, name: "kallsyms", scope: !4648, file: !6, line: 410, baseType: !5129, size: 32, offset: 3200)
!5129 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5130, size: 32)
!5130 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_kallsyms", file: !6, line: 313, size: 96, elements: !5131)
!5131 = !{!5132, !5143, !5144}
!5132 = !DIDerivedType(tag: DW_TAG_member, name: "symtab", scope: !5130, file: !6, line: 314, baseType: !5133, size: 32)
!5133 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5134, size: 32)
!5134 = !DIDerivedType(tag: DW_TAG_typedef, name: "Elf32_Sym", file: !3022, line: 190, baseType: !5135)
!5135 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "elf32_sym", file: !3022, line: 183, size: 128, elements: !5136)
!5136 = !{!5137, !5138, !5139, !5140, !5141, !5142}
!5137 = !DIDerivedType(tag: DW_TAG_member, name: "st_name", scope: !5135, file: !3022, line: 184, baseType: !3026, size: 32)
!5138 = !DIDerivedType(tag: DW_TAG_member, name: "st_value", scope: !5135, file: !3022, line: 185, baseType: !3028, size: 32, offset: 32)
!5139 = !DIDerivedType(tag: DW_TAG_member, name: "st_size", scope: !5135, file: !3022, line: 186, baseType: !3026, size: 32, offset: 64)
!5140 = !DIDerivedType(tag: DW_TAG_member, name: "st_info", scope: !5135, file: !3022, line: 187, baseType: !415, size: 8, offset: 96)
!5141 = !DIDerivedType(tag: DW_TAG_member, name: "st_other", scope: !5135, file: !3022, line: 188, baseType: !415, size: 8, offset: 104)
!5142 = !DIDerivedType(tag: DW_TAG_member, name: "st_shndx", scope: !5135, file: !3022, line: 189, baseType: !3033, size: 16, offset: 112)
!5143 = !DIDerivedType(tag: DW_TAG_member, name: "num_symtab", scope: !5130, file: !6, line: 315, baseType: !7, size: 32, offset: 32)
!5144 = !DIDerivedType(tag: DW_TAG_member, name: "strtab", scope: !5130, file: !6, line: 316, baseType: !271, size: 32, offset: 64)
!5145 = !DIDerivedType(tag: DW_TAG_member, name: "core_kallsyms", scope: !4648, file: !6, line: 411, baseType: !5130, size: 96, offset: 3232)
!5146 = !DIDerivedType(tag: DW_TAG_member, name: "sect_attrs", scope: !4648, file: !6, line: 414, baseType: !3038, size: 32, offset: 3328)
!5147 = !DIDerivedType(tag: DW_TAG_member, name: "notes_attrs", scope: !4648, file: !6, line: 417, baseType: !3041, size: 32, offset: 3360)
!5148 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !4648, file: !6, line: 422, baseType: !271, size: 32, offset: 3392)
!5149 = !DIDerivedType(tag: DW_TAG_member, name: "percpu", scope: !4648, file: !6, line: 426, baseType: !338, size: 32, offset: 3424)
!5150 = !DIDerivedType(tag: DW_TAG_member, name: "percpu_size", scope: !4648, file: !6, line: 427, baseType: !7, size: 32, offset: 3456)
!5151 = !DIDerivedType(tag: DW_TAG_member, name: "source_list", scope: !4648, file: !6, line: 463, baseType: !4652, size: 64, offset: 3488)
!5152 = !DIDerivedType(tag: DW_TAG_member, name: "target_list", scope: !4648, file: !6, line: 465, baseType: !4652, size: 64, offset: 3552)
!5153 = !DIDerivedType(tag: DW_TAG_member, name: "exit", scope: !4648, file: !6, line: 468, baseType: !3049, size: 32, offset: 3616)
!5154 = !DIDerivedType(tag: DW_TAG_member, name: "refcnt", scope: !4648, file: !6, line: 470, baseType: !4776, size: 32, offset: 3648)
!5155 = !{!"clang version 10.0.1 "}
!5156 = !{i32 7, !"Dwarf Version", i32 4}
!5157 = !{i32 2, !"Debug Info Version", i32 3}
!5158 = !{i32 1, !"wchar_size", i32 2}
!5159 = !{i32 1, !"min_enum_size", i32 4}
!5160 = distinct !DISubprogram(name: "mag3110_init", scope: !128, file: !128, line: 654, type: !2974, scopeLine: 655, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !794)
!5161 = !DILocation(line: 656, column: 9, scope: !5160)
!5162 = !DILocation(line: 656, column: 2, scope: !5160)
!5163 = !DILocation(line: 0, scope: !4539)
!5164 = !DILocation(line: 434, column: 2, scope: !4539)
!5165 = !DILocation(line: 434, column: 6, scope: !4539)
!5166 = !DILocation(line: 435, column: 40, scope: !4539)
!5167 = !DILocation(line: 435, column: 44, scope: !4539)
!5168 = !DILocalVariable(name: "np", arg: 1, scope: !5169, file: !3471, line: 1065, type: !4444)
!5169 = distinct !DISubprogram(name: "of_property_read_bool", scope: !3471, file: !3471, line: 1065, type: !5170, scopeLine: 1067, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5172)
!5170 = !DISubroutineType(types: !5171)
!5171 = !{!332, !4444, !206}
!5172 = !{!5168, !5173, !5174}
!5173 = !DILocalVariable(name: "propname", arg: 2, scope: !5169, file: !3471, line: 1066, type: !206)
!5174 = !DILocalVariable(name: "prop", scope: !5169, file: !3471, line: 1068, type: !3555)
!5175 = !DILocation(line: 0, scope: !5169, inlinedAt: !5176)
!5176 = distinct !DILocation(line: 438, column: 20, scope: !4539)
!5177 = !DILocation(line: 1068, column: 26, scope: !5169, inlinedAt: !5176)
!5178 = !DILocation(line: 1070, column: 9, scope: !5169, inlinedAt: !5176)
!5179 = !DILocation(line: 443, column: 10, scope: !4539)
!5180 = !DILocation(line: 443, column: 14, scope: !4539)
!5181 = !DILocation(line: 445, column: 8, scope: !4539)
!5182 = !DILocalVariable(name: "ptr", arg: 1, scope: !5183, file: !5184, line: 34, type: !343)
!5183 = distinct !DISubprogram(name: "IS_ERR", scope: !5184, file: !5184, line: 34, type: !5185, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5187)
!5184 = !DIFile(filename: "./include/linux/err.h", directory: "/home/swb/ldr-linux")
!5185 = !DISubroutineType(types: !5186)
!5186 = !{!332, !343}
!5187 = !{!5182}
!5188 = !DILocation(line: 0, scope: !5183, inlinedAt: !5189)
!5189 = distinct !DILocation(line: 446, column: 7, scope: !5190)
!5190 = distinct !DILexicalBlock(scope: !4539, file: !128, line: 446, column: 6)
!5191 = !DILocation(line: 36, column: 9, scope: !5183, inlinedAt: !5189)
!5192 = !DILocation(line: 446, column: 6, scope: !4539)
!5193 = !DILocation(line: 447, column: 10, scope: !5194)
!5194 = distinct !DILexicalBlock(scope: !5190, file: !128, line: 446, column: 20)
!5195 = !DILocation(line: 448, column: 7, scope: !5196)
!5196 = distinct !DILexicalBlock(scope: !5194, file: !128, line: 448, column: 7)
!5197 = !DILocation(line: 448, column: 7, scope: !5194)
!5198 = !DILocation(line: 449, column: 4, scope: !5199)
!5199 = distinct !DILexicalBlock(scope: !5196, file: !128, line: 448, column: 12)
!5200 = !DILocation(line: 450, column: 4, scope: !5199)
!5201 = !DILocation(line: 454, column: 11, scope: !4539)
!5202 = !DILocation(line: 0, scope: !5183, inlinedAt: !5203)
!5203 = distinct !DILocation(line: 455, column: 7, scope: !5204)
!5204 = distinct !DILexicalBlock(scope: !4539, file: !128, line: 455, column: 6)
!5205 = !DILocation(line: 36, column: 9, scope: !5183, inlinedAt: !5203)
!5206 = !DILocation(line: 455, column: 6, scope: !4539)
!5207 = !DILocation(line: 456, column: 9, scope: !5208)
!5208 = distinct !DILexicalBlock(scope: !5204, file: !128, line: 455, column: 23)
!5209 = !DILocation(line: 457, column: 7, scope: !5210)
!5210 = distinct !DILexicalBlock(scope: !5208, file: !128, line: 457, column: 7)
!5211 = !DILocation(line: 457, column: 7, scope: !5208)
!5212 = !DILocation(line: 458, column: 4, scope: !5213)
!5213 = distinct !DILexicalBlock(scope: !5210, file: !128, line: 457, column: 12)
!5214 = !DILocation(line: 459, column: 4, scope: !5213)
!5215 = !DILocation(line: 0, scope: !4567)
!5216 = !DILocation(line: 463, column: 12, scope: !4567)
!5217 = !DILocalVariable(name: "adap", arg: 1, scope: !5218, file: !123, line: 740, type: !3061)
!5218 = distinct !DISubprogram(name: "i2c_check_functionality", scope: !123, file: !123, line: 740, type: !5219, scopeLine: 741, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5221)
!5219 = !DISubroutineType(types: !5220)
!5220 = !{!181, !3061, !236}
!5221 = !{!5217, !5222}
!5222 = !DILocalVariable(name: "func", arg: 2, scope: !5218, file: !123, line: 740, type: !236)
!5223 = !DILocation(line: 0, scope: !5218, inlinedAt: !5224)
!5224 = distinct !DILocation(line: 464, column: 7, scope: !5225)
!5225 = distinct !DILexicalBlock(scope: !4539, file: !128, line: 464, column: 6)
!5226 = !DILocalVariable(name: "adap", arg: 1, scope: !5227, file: !123, line: 734, type: !3061)
!5227 = distinct !DISubprogram(name: "i2c_get_functionality", scope: !123, file: !123, line: 734, type: !3099, scopeLine: 735, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5228)
!5228 = !{!5226}
!5229 = !DILocation(line: 0, scope: !5227, inlinedAt: !5230)
!5230 = distinct !DILocation(line: 742, column: 17, scope: !5218, inlinedAt: !5224)
!5231 = !DILocation(line: 736, column: 15, scope: !5227, inlinedAt: !5230)
!5232 = !DILocation(line: 736, column: 21, scope: !5227, inlinedAt: !5230)
!5233 = !DILocation(line: 736, column: 9, scope: !5227, inlinedAt: !5230)
!5234 = !DILocation(line: 742, column: 15, scope: !5218, inlinedAt: !5224)
!5235 = !DILocation(line: 742, column: 46, scope: !5218, inlinedAt: !5224)
!5236 = !DILocation(line: 464, column: 6, scope: !4539)
!5237 = !DILocation(line: 470, column: 2, scope: !4539)
!5238 = !DILocation(line: 471, column: 8, scope: !4539)
!5239 = !DILocation(line: 473, column: 17, scope: !5240)
!5240 = distinct !DILexicalBlock(scope: !4539, file: !128, line: 473, column: 6)
!5241 = !DILocation(line: 473, column: 6, scope: !4539)
!5242 = !DILocation(line: 474, column: 3, scope: !5243)
!5243 = distinct !DILexicalBlock(scope: !5240, file: !128, line: 473, column: 25)
!5244 = !DILocation(line: 477, column: 3, scope: !5243)
!5245 = !DILocalVariable(name: "size", arg: 1, scope: !5246, file: !1806, line: 659, type: !315)
!5246 = distinct !DISubprogram(name: "kzalloc", scope: !1806, file: !1806, line: 659, type: !5247, scopeLine: 660, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5249)
!5247 = !DISubroutineType(types: !5248)
!5248 = !{!338, !315, !409}
!5249 = !{!5245, !5250}
!5250 = !DILocalVariable(name: "flags", arg: 2, scope: !5246, file: !1806, line: 659, type: !409)
!5251 = !DILocation(line: 0, scope: !5246, inlinedAt: !5252)
!5252 = distinct !DILocation(line: 479, column: 9, scope: !4539)
!5253 = !DILocalVariable(name: "size", arg: 1, scope: !5254, file: !1806, line: 476, type: !315)
!5254 = distinct !DISubprogram(name: "kmalloc", scope: !1806, file: !1806, line: 476, type: !5247, scopeLine: 477, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5255)
!5255 = !{!5253, !5256, !5257}
!5256 = !DILocalVariable(name: "flags", arg: 2, scope: !5254, file: !1806, line: 476, type: !409)
!5257 = !DILocalVariable(name: "index", scope: !5258, file: !1806, line: 483, type: !181)
!5258 = distinct !DILexicalBlock(scope: !5259, file: !1806, line: 482, column: 27)
!5259 = distinct !DILexicalBlock(scope: !5260, file: !1806, line: 482, column: 7)
!5260 = distinct !DILexicalBlock(scope: !5261, file: !1806, line: 478, column: 34)
!5261 = distinct !DILexicalBlock(scope: !5254, file: !1806, line: 478, column: 6)
!5262 = !DILocation(line: 0, scope: !5254, inlinedAt: !5263)
!5263 = distinct !DILocation(line: 661, column: 9, scope: !5246, inlinedAt: !5252)
!5264 = !DILocation(line: 0, scope: !5258, inlinedAt: !5263)
!5265 = !DILocation(line: 488, column: 34, scope: !5258, inlinedAt: !5263)
!5266 = !DILocalVariable(name: "s", arg: 1, scope: !5267, file: !1806, line: 383, type: !1997)
!5267 = distinct !DISubprogram(name: "kmem_cache_alloc_trace", scope: !1806, file: !1806, line: 383, type: !5268, scopeLine: 385, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5270)
!5268 = !DISubroutineType(types: !5269)
!5269 = !{!338, !1997, !409, !315}
!5270 = !{!5266, !5271, !5272, !5273}
!5271 = !DILocalVariable(name: "flags", arg: 2, scope: !5267, file: !1806, line: 384, type: !409)
!5272 = !DILocalVariable(name: "size", arg: 3, scope: !5267, file: !1806, line: 384, type: !315)
!5273 = !DILocalVariable(name: "ret", scope: !5267, file: !1806, line: 386, type: !338)
!5274 = !DILocation(line: 0, scope: !5267, inlinedAt: !5275)
!5275 = distinct !DILocation(line: 488, column: 11, scope: !5258, inlinedAt: !5263)
!5276 = !DILocation(line: 386, column: 14, scope: !5267, inlinedAt: !5275)
!5277 = !DILocation(line: 480, column: 7, scope: !5278)
!5278 = distinct !DILexicalBlock(scope: !4539, file: !128, line: 480, column: 6)
!5279 = !DILocation(line: 480, column: 6, scope: !4539)
!5280 = !DILocation(line: 482, column: 8, scope: !4539)
!5281 = !DILocation(line: 482, column: 15, scope: !4539)
!5282 = !DILocalVariable(name: "dev", arg: 1, scope: !5283, file: !123, line: 273, type: !3980)
!5283 = distinct !DISubprogram(name: "i2c_set_clientdata", scope: !123, file: !123, line: 273, type: !5284, scopeLine: 274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5286)
!5284 = !DISubroutineType(types: !5285)
!5285 = !{null, !3980, !338}
!5286 = !{!5282, !5287}
!5287 = !DILocalVariable(name: "data", arg: 2, scope: !5283, file: !123, line: 273, type: !338)
!5288 = !DILocation(line: 0, scope: !5283, inlinedAt: !5289)
!5289 = distinct !DILocation(line: 483, column: 2, scope: !4539)
!5290 = !DILocalVariable(name: "dev", arg: 1, scope: !5291, file: !66, line: 1029, type: !3130)
!5291 = distinct !DISubprogram(name: "dev_set_drvdata", scope: !66, file: !66, line: 1029, type: !5292, scopeLine: 1030, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5294)
!5292 = !DISubroutineType(types: !5293)
!5293 = !{null, !3130, !338}
!5294 = !{!5290, !5295}
!5295 = !DILocalVariable(name: "data", arg: 2, scope: !5291, file: !66, line: 1029, type: !338)
!5296 = !DILocation(line: 0, scope: !5291, inlinedAt: !5297)
!5297 = distinct !DILocation(line: 275, column: 2, scope: !5283, inlinedAt: !5289)
!5298 = !DILocation(line: 1031, column: 7, scope: !5291, inlinedAt: !5297)
!5299 = !DILocation(line: 1031, column: 19, scope: !5291, inlinedAt: !5297)
!5300 = !DILocation(line: 485, column: 2, scope: !5301)
!5301 = distinct !DILexicalBlock(scope: !4539, file: !128, line: 485, column: 2)
!5302 = !DILocation(line: 487, column: 20, scope: !4539)
!5303 = !DILocation(line: 487, column: 8, scope: !4539)
!5304 = !DILocation(line: 487, column: 18, scope: !4539)
!5305 = !DILocation(line: 0, scope: !5183, inlinedAt: !5306)
!5306 = distinct !DILocation(line: 488, column: 6, scope: !5307)
!5307 = distinct !DILexicalBlock(scope: !4539, file: !128, line: 488, column: 6)
!5308 = !DILocation(line: 36, column: 9, scope: !5183, inlinedAt: !5306)
!5309 = !DILocation(line: 488, column: 6, scope: !4539)
!5310 = !DILocation(line: 489, column: 3, scope: !5311)
!5311 = distinct !DILexicalBlock(scope: !5307, file: !128, line: 488, column: 31)
!5312 = !DILocation(line: 490, column: 23, scope: !5311)
!5313 = !DILocation(line: 491, column: 3, scope: !5311)
!5314 = !DILocation(line: 494, column: 14, scope: !5315)
!5315 = distinct !DILexicalBlock(scope: !4539, file: !128, line: 494, column: 6)
!5316 = !DILocation(line: 494, column: 18, scope: !5315)
!5317 = !DILocation(line: 494, column: 6, scope: !4539)
!5318 = !DILocation(line: 495, column: 9, scope: !5319)
!5319 = distinct !DILexicalBlock(scope: !5315, file: !128, line: 494, column: 23)
!5320 = !DILocation(line: 495, column: 17, scope: !5319)
!5321 = !DILocation(line: 496, column: 14, scope: !5319)
!5322 = !DILocation(line: 497, column: 2, scope: !5319)
!5323 = !DILocation(line: 500, column: 19, scope: !4539)
!5324 = !DILocation(line: 500, column: 8, scope: !4539)
!5325 = !DILocation(line: 500, column: 17, scope: !4539)
!5326 = !DILocation(line: 501, column: 7, scope: !5327)
!5327 = distinct !DILexicalBlock(scope: !4539, file: !128, line: 501, column: 6)
!5328 = !DILocation(line: 501, column: 6, scope: !4539)
!5329 = !DILocation(line: 502, column: 3, scope: !5330)
!5330 = distinct !DILexicalBlock(scope: !5327, file: !128, line: 501, column: 23)
!5331 = !DILocation(line: 504, column: 3, scope: !5330)
!5332 = !DILocation(line: 506, column: 18, scope: !4539)
!5333 = !DILocation(line: 506, column: 23, scope: !4539)
!5334 = !DILocation(line: 507, column: 8, scope: !4539)
!5335 = !DILocation(line: 507, column: 18, scope: !4539)
!5336 = !DILocation(line: 507, column: 32, scope: !4539)
!5337 = !DILocation(line: 508, column: 8, scope: !4539)
!5338 = !DILocation(line: 508, column: 18, scope: !4539)
!5339 = !DILocation(line: 508, column: 36, scope: !4539)
!5340 = !DILocation(line: 509, column: 15, scope: !4539)
!5341 = !DILocation(line: 509, column: 25, scope: !4539)
!5342 = !DILocation(line: 510, column: 8, scope: !4539)
!5343 = !DILocation(line: 510, column: 13, scope: !4539)
!5344 = !DILocation(line: 511, column: 11, scope: !4539)
!5345 = !DILocation(line: 511, column: 19, scope: !4539)
!5346 = !DILocation(line: 512, column: 2, scope: !4539)
!5347 = !DILocation(line: 512, column: 17, scope: !4539)
!5348 = !DILocation(line: 513, column: 2, scope: !4539)
!5349 = !DILocation(line: 514, column: 2, scope: !4539)
!5350 = !DILocation(line: 515, column: 2, scope: !4539)
!5351 = !DILocation(line: 516, column: 43, scope: !4539)
!5352 = !DILocation(line: 516, column: 8, scope: !4539)
!5353 = !DILocation(line: 517, column: 6, scope: !5354)
!5354 = distinct !DILexicalBlock(scope: !4539, file: !128, line: 517, column: 6)
!5355 = !DILocation(line: 517, column: 6, scope: !4539)
!5356 = !DILocation(line: 518, column: 3, scope: !5357)
!5357 = distinct !DILexicalBlock(scope: !5354, file: !128, line: 517, column: 11)
!5358 = !DILocation(line: 519, column: 3, scope: !5357)
!5359 = !DILocation(line: 523, column: 38, scope: !4539)
!5360 = !DILocation(line: 523, column: 8, scope: !4539)
!5361 = !DILocation(line: 524, column: 6, scope: !5362)
!5362 = distinct !DILexicalBlock(scope: !4539, file: !128, line: 524, column: 6)
!5363 = !DILocation(line: 524, column: 6, scope: !4539)
!5364 = !DILocation(line: 525, column: 3, scope: !5365)
!5365 = distinct !DILexicalBlock(scope: !5362, file: !128, line: 524, column: 11)
!5366 = !DILocation(line: 527, column: 3, scope: !5365)
!5367 = !DILocation(line: 530, column: 12, scope: !5368)
!5368 = distinct !DILexicalBlock(scope: !4539, file: !128, line: 530, column: 6)
!5369 = !DILocation(line: 530, column: 6, scope: !5368)
!5370 = !DILocation(line: 530, column: 6, scope: !4539)
!5371 = !DILocalVariable(name: "d", arg: 1, scope: !5372, file: !109, line: 270, type: !3715)
!5372 = distinct !DISubprogram(name: "irqd_get_trigger_type", scope: !109, file: !109, line: 270, type: !5373, scopeLine: 271, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5375)
!5373 = !DISubroutineType(types: !5374)
!5374 = !{!236, !3715}
!5375 = !{!5371}
!5376 = !DILocation(line: 0, scope: !5372, inlinedAt: !5377)
!5377 = distinct !DILocation(line: 531, column: 14, scope: !5378)
!5378 = distinct !DILexicalBlock(scope: !5368, file: !128, line: 530, column: 21)
!5379 = !DILocation(line: 272, column: 9, scope: !5372, inlinedAt: !5377)
!5380 = !DILocation(line: 272, column: 28, scope: !5372, inlinedAt: !5377)
!5381 = !DILocation(line: 533, column: 7, scope: !5378)
!5382 = !DILocation(line: 535, column: 38, scope: !5378)
!5383 = !DILocation(line: 536, column: 33, scope: !5378)
!5384 = !DILocation(line: 536, column: 41, scope: !5378)
!5385 = !DILocation(line: 536, column: 47, scope: !5378)
!5386 = !DILocation(line: 535, column: 9, scope: !5378)
!5387 = !DILocation(line: 537, column: 11, scope: !5388)
!5388 = distinct !DILexicalBlock(scope: !5378, file: !128, line: 537, column: 7)
!5389 = !DILocation(line: 537, column: 7, scope: !5378)
!5390 = !DILocation(line: 539, column: 13, scope: !5391)
!5391 = distinct !DILexicalBlock(scope: !5388, file: !128, line: 537, column: 16)
!5392 = !DILocation(line: 538, column: 4, scope: !5391)
!5393 = !DILocation(line: 540, column: 4, scope: !5391)
!5394 = !DILocation(line: 545, column: 2, scope: !4539)
!5395 = !DILocation(line: 546, column: 16, scope: !4539)
!5396 = !DILocation(line: 547, column: 17, scope: !4539)
!5397 = !DILocation(line: 547, column: 24, scope: !4539)
!5398 = !DILocalVariable(name: "np", arg: 1, scope: !5399, file: !3471, line: 1087, type: !4444)
!5399 = distinct !DISubprogram(name: "of_property_read_u32", scope: !3471, file: !3471, line: 1087, type: !5400, scopeLine: 1090, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5402)
!5400 = !DISubroutineType(types: !5401)
!5401 = !{!181, !4444, !206, !1346}
!5402 = !{!5398, !5403, !5404}
!5403 = !DILocalVariable(name: "propname", arg: 2, scope: !5399, file: !3471, line: 1088, type: !206)
!5404 = !DILocalVariable(name: "out_value", arg: 3, scope: !5399, file: !3471, line: 1089, type: !1346)
!5405 = !DILocation(line: 0, scope: !5399, inlinedAt: !5406)
!5406 = distinct !DILocation(line: 548, column: 8, scope: !4539)
!5407 = !DILocalVariable(name: "np", arg: 1, scope: !5408, file: !3471, line: 483, type: !4444)
!5408 = distinct !DISubprogram(name: "of_property_read_u32_array", scope: !3471, file: !3471, line: 483, type: !5409, scopeLine: 486, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5411)
!5409 = !DISubroutineType(types: !5410)
!5410 = !{!181, !4444, !206, !1346, !315}
!5411 = !{!5407, !5412, !5413, !5414, !5415}
!5412 = !DILocalVariable(name: "propname", arg: 2, scope: !5408, file: !3471, line: 484, type: !206)
!5413 = !DILocalVariable(name: "out_values", arg: 3, scope: !5408, file: !3471, line: 485, type: !1346)
!5414 = !DILocalVariable(name: "sz", arg: 4, scope: !5408, file: !3471, line: 485, type: !315)
!5415 = !DILocalVariable(name: "ret", scope: !5408, file: !3471, line: 487, type: !181)
!5416 = !DILocation(line: 0, scope: !5408, inlinedAt: !5417)
!5417 = distinct !DILocation(line: 1091, column: 9, scope: !5399, inlinedAt: !5406)
!5418 = !DILocation(line: 487, column: 12, scope: !5408, inlinedAt: !5417)
!5419 = !DILocation(line: 0, scope: !5420, inlinedAt: !5417)
!5420 = distinct !DILexicalBlock(scope: !5408, file: !3471, line: 489, column: 6)
!5421 = !DILocation(line: 549, column: 6, scope: !4539)
!5422 = !DILocation(line: 550, column: 7, scope: !5423)
!5423 = distinct !DILexicalBlock(scope: !4539, file: !128, line: 549, column: 6)
!5424 = !DILocation(line: 550, column: 3, scope: !5423)
!5425 = !DILocation(line: 551, column: 33, scope: !4539)
!5426 = !DILocation(line: 551, column: 2, scope: !4539)
!5427 = !DILocation(line: 551, column: 17, scope: !4539)
!5428 = !DILocation(line: 551, column: 26, scope: !4539)
!5429 = !DILocation(line: 552, column: 2, scope: !4539)
!5430 = !DILocation(line: 553, column: 2, scope: !4539)
!5431 = !DILocation(line: 554, column: 1, scope: !4539)
!5432 = !DILocation(line: 555, column: 34, scope: !4539)
!5433 = !DILocation(line: 555, column: 2, scope: !4539)
!5434 = !DILocation(line: 556, column: 1, scope: !4539)
!5435 = !DILocation(line: 557, column: 39, scope: !4539)
!5436 = !DILocation(line: 557, column: 2, scope: !4539)
!5437 = !DILocation(line: 558, column: 1, scope: !4539)
!5438 = !DILocation(line: 559, column: 33, scope: !4539)
!5439 = !DILocation(line: 559, column: 2, scope: !4539)
!5440 = !DILocation(line: 560, column: 1, scope: !4539)
!5441 = !DILocation(line: 561, column: 32, scope: !4539)
!5442 = !DILocation(line: 561, column: 2, scope: !4539)
!5443 = !DILocation(line: 563, column: 2, scope: !4539)
!5444 = !DILocation(line: 564, column: 16, scope: !4539)
!5445 = !DILocation(line: 566, column: 2, scope: !4539)
!5446 = !DILocation(line: 567, column: 1, scope: !4539)
!5447 = distinct !DISubprogram(name: "mag3110_remove", scope: !128, file: !128, line: 569, type: !4001, scopeLine: 570, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5448)
!5448 = !{!5449, !5450, !5451}
!5449 = !DILocalVariable(name: "client", arg: 1, scope: !5447, file: !128, line: 569, type: !3980)
!5450 = !DILocalVariable(name: "data", scope: !5447, file: !128, line: 571, type: !4546)
!5451 = !DILocalVariable(name: "ret", scope: !5447, file: !128, line: 572, type: !181)
!5452 = !DILocation(line: 0, scope: !5447)
!5453 = !DILocalVariable(name: "dev", arg: 1, scope: !5454, file: !123, line: 268, type: !4449)
!5454 = distinct !DISubprogram(name: "i2c_get_clientdata", scope: !123, file: !123, line: 268, type: !5455, scopeLine: 269, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5457)
!5455 = !DISubroutineType(types: !5456)
!5456 = !{!338, !4449}
!5457 = !{!5453}
!5458 = !DILocation(line: 0, scope: !5454, inlinedAt: !5459)
!5459 = distinct !DILocation(line: 574, column: 9, scope: !5447)
!5460 = !DILocalVariable(name: "dev", arg: 1, scope: !5461, file: !66, line: 1024, type: !4107)
!5461 = distinct !DISubprogram(name: "dev_get_drvdata", scope: !66, file: !66, line: 1024, type: !5462, scopeLine: 1025, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5464)
!5462 = !DISubroutineType(types: !5463)
!5463 = !{!338, !4107}
!5464 = !{!5460}
!5465 = !DILocation(line: 0, scope: !5461, inlinedAt: !5466)
!5466 = distinct !DILocation(line: 270, column: 9, scope: !5454, inlinedAt: !5459)
!5467 = !DILocation(line: 1026, column: 14, scope: !5461, inlinedAt: !5466)
!5468 = !DILocation(line: 576, column: 19, scope: !5447)
!5469 = !DILocation(line: 576, column: 8, scope: !5447)
!5470 = !DILocation(line: 576, column: 17, scope: !5447)
!5471 = !DILocation(line: 578, column: 5, scope: !5447)
!5472 = !DILocation(line: 577, column: 8, scope: !5447)
!5473 = !DILocation(line: 580, column: 19, scope: !5447)
!5474 = !DILocation(line: 580, column: 2, scope: !5447)
!5475 = !DILocation(line: 581, column: 39, scope: !5447)
!5476 = !DILocation(line: 581, column: 2, scope: !5447)
!5477 = !DILocation(line: 582, column: 33, scope: !5447)
!5478 = !DILocation(line: 582, column: 2, scope: !5447)
!5479 = !DILocation(line: 583, column: 32, scope: !5447)
!5480 = !DILocation(line: 583, column: 2, scope: !5447)
!5481 = !DILocation(line: 584, column: 34, scope: !5447)
!5482 = !DILocation(line: 584, column: 2, scope: !5447)
!5483 = !DILocation(line: 585, column: 2, scope: !5447)
!5484 = !DILocation(line: 586, column: 16, scope: !5447)
!5485 = !DILocation(line: 588, column: 2, scope: !5447)
!5486 = distinct !DISubprogram(name: "mag3110_suspend", scope: !128, file: !128, line: 592, type: !3197, scopeLine: 593, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5487)
!5487 = !{!5488, !5489, !5490, !5491, !5493, !5495}
!5488 = !DILocalVariable(name: "dev", arg: 1, scope: !5486, file: !128, line: 592, type: !3130)
!5489 = !DILocalVariable(name: "ret", scope: !5486, file: !128, line: 594, type: !181)
!5490 = !DILocalVariable(name: "client", scope: !5486, file: !128, line: 595, type: !3980)
!5491 = !DILocalVariable(name: "__mptr", scope: !5492, file: !128, line: 595, type: !338)
!5492 = distinct !DILexicalBlock(scope: !5486, file: !128, line: 595, column: 30)
!5493 = !DILocalVariable(name: "__cond", scope: !5494, file: !128, line: 595, type: !332)
!5494 = distinct !DILexicalBlock(scope: !5492, file: !128, line: 595, column: 30)
!5495 = !DILocalVariable(name: "data", scope: !5486, file: !128, line: 596, type: !4546)
!5496 = !DILocation(line: 0, scope: !5486)
!5497 = !DILocation(line: 0, scope: !5492)
!5498 = !DILocation(line: 595, column: 30, scope: !5492)
!5499 = !DILocation(line: 0, scope: !5454, inlinedAt: !5500)
!5500 = distinct !DILocation(line: 596, column: 30, scope: !5486)
!5501 = !DILocation(line: 0, scope: !5461, inlinedAt: !5502)
!5502 = distinct !DILocation(line: 270, column: 9, scope: !5454, inlinedAt: !5500)
!5503 = !DILocation(line: 1026, column: 14, scope: !5461, inlinedAt: !5502)
!5504 = !DILocation(line: 598, column: 12, scope: !5505)
!5505 = distinct !DILexicalBlock(scope: !5486, file: !128, line: 598, column: 6)
!5506 = !DILocation(line: 598, column: 19, scope: !5505)
!5507 = !DILocation(line: 598, column: 6, scope: !5486)
!5508 = !DILocation(line: 599, column: 20, scope: !5509)
!5509 = distinct !DILexicalBlock(scope: !5505, file: !128, line: 598, column: 35)
!5510 = !DILocation(line: 599, column: 9, scope: !5509)
!5511 = !DILocation(line: 599, column: 18, scope: !5509)
!5512 = !DILocation(line: 601, column: 6, scope: !5509)
!5513 = !DILocation(line: 600, column: 9, scope: !5509)
!5514 = !DILocation(line: 602, column: 2, scope: !5509)
!5515 = !DILocation(line: 603, column: 2, scope: !5486)
!5516 = distinct !DISubprogram(name: "mag3110_resume", scope: !128, file: !128, line: 606, type: !3197, scopeLine: 607, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5517)
!5517 = !{!5518, !5519, !5520, !5521, !5523, !5525, !5526}
!5518 = !DILocalVariable(name: "dev", arg: 1, scope: !5516, file: !128, line: 606, type: !3130)
!5519 = !DILocalVariable(name: "ret", scope: !5516, file: !128, line: 608, type: !181)
!5520 = !DILocalVariable(name: "client", scope: !5516, file: !128, line: 609, type: !3980)
!5521 = !DILocalVariable(name: "__mptr", scope: !5522, file: !128, line: 609, type: !338)
!5522 = distinct !DILexicalBlock(scope: !5516, file: !128, line: 609, column: 30)
!5523 = !DILocalVariable(name: "__cond", scope: !5524, file: !128, line: 609, type: !332)
!5524 = distinct !DILexicalBlock(scope: !5522, file: !128, line: 609, column: 30)
!5525 = !DILocalVariable(name: "data", scope: !5516, file: !128, line: 610, type: !4546)
!5526 = !DILocalVariable(name: "tmp_data", scope: !5516, file: !128, line: 611, type: !5527)
!5527 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1095, size: 48, elements: !5528)
!5528 = !{!5529}
!5529 = !DISubrange(count: 6)
!5530 = !DILocation(line: 0, scope: !5516)
!5531 = !DILocation(line: 0, scope: !5522)
!5532 = !DILocation(line: 609, column: 30, scope: !5522)
!5533 = !DILocation(line: 0, scope: !5454, inlinedAt: !5534)
!5534 = distinct !DILocation(line: 610, column: 30, scope: !5516)
!5535 = !DILocation(line: 0, scope: !5461, inlinedAt: !5536)
!5536 = distinct !DILocation(line: 270, column: 9, scope: !5454, inlinedAt: !5534)
!5537 = !DILocation(line: 1026, column: 14, scope: !5461, inlinedAt: !5536)
!5538 = !DILocation(line: 611, column: 2, scope: !5516)
!5539 = !DILocation(line: 611, column: 5, scope: !5516)
!5540 = !DILocation(line: 613, column: 12, scope: !5541)
!5541 = distinct !DILexicalBlock(scope: !5516, file: !128, line: 613, column: 6)
!5542 = !DILocation(line: 613, column: 19, scope: !5541)
!5543 = !DILocation(line: 613, column: 6, scope: !5516)
!5544 = !DILocation(line: 615, column: 12, scope: !5545)
!5545 = distinct !DILexicalBlock(scope: !5541, file: !128, line: 613, column: 35)
!5546 = !DILocation(line: 614, column: 9, scope: !5545)
!5547 = !DILocation(line: 617, column: 13, scope: !5548)
!5548 = distinct !DILexicalBlock(scope: !5545, file: !128, line: 617, column: 7)
!5549 = !DILocation(line: 617, column: 22, scope: !5548)
!5550 = !DILocation(line: 617, column: 7, scope: !5545)
!5551 = !DILocation(line: 620, column: 4, scope: !5552)
!5552 = distinct !DILexicalBlock(scope: !5548, file: !128, line: 617, column: 41)
!5553 = !DILocation(line: 622, column: 3, scope: !5552)
!5554 = !DILocation(line: 625, column: 1, scope: !5516)
!5555 = !DILocation(line: 624, column: 2, scope: !5516)
!5556 = distinct !DISubprogram(name: "mag3110_write_reg", scope: !128, file: !128, line: 138, type: !5557, scopeLine: 139, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5559)
!5557 = !DISubroutineType(types: !5558)
!5558 = !{!181, !3980, !1095, !195}
!5559 = !{!5560, !5561, !5562, !5563}
!5560 = !DILocalVariable(name: "client", arg: 1, scope: !5556, file: !128, line: 138, type: !3980)
!5561 = !DILocalVariable(name: "reg", arg: 2, scope: !5556, file: !128, line: 138, type: !1095)
!5562 = !DILocalVariable(name: "value", arg: 3, scope: !5556, file: !128, line: 138, type: !195)
!5563 = !DILocalVariable(name: "ret", scope: !5556, file: !128, line: 140, type: !181)
!5564 = !DILocation(line: 0, scope: !5556)
!5565 = !DILocation(line: 142, column: 8, scope: !5556)
!5566 = !DILocation(line: 143, column: 10, scope: !5567)
!5567 = distinct !DILexicalBlock(scope: !5556, file: !128, line: 143, column: 6)
!5568 = !DILocation(line: 143, column: 6, scope: !5556)
!5569 = !DILocation(line: 144, column: 20, scope: !5567)
!5570 = !DILocation(line: 144, column: 3, scope: !5567)
!5571 = !DILocation(line: 145, column: 2, scope: !5556)
!5572 = distinct !DISubprogram(name: "mag3110_read_block_data", scope: !128, file: !128, line: 151, type: !5573, scopeLine: 153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5576)
!5573 = !DISubroutineType(types: !5574)
!5574 = !{!181, !3980, !1095, !181, !5575}
!5575 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1095, size: 32)
!5576 = !{!5577, !5578, !5579, !5580}
!5577 = !DILocalVariable(name: "client", arg: 1, scope: !5572, file: !128, line: 151, type: !3980)
!5578 = !DILocalVariable(name: "reg", arg: 2, scope: !5572, file: !128, line: 151, type: !1095)
!5579 = !DILocalVariable(name: "count", arg: 3, scope: !5572, file: !128, line: 152, type: !181)
!5580 = !DILocalVariable(name: "addr", arg: 4, scope: !5572, file: !128, line: 152, type: !5575)
!5581 = !DILocation(line: 0, scope: !5572)
!5582 = !DILocation(line: 154, column: 6, scope: !5583)
!5583 = distinct !DILexicalBlock(scope: !5572, file: !128, line: 154, column: 6)
!5584 = !DILocation(line: 154, column: 62, scope: !5583)
!5585 = !DILocation(line: 154, column: 6, scope: !5572)
!5586 = !DILocation(line: 155, column: 20, scope: !5587)
!5587 = distinct !DILexicalBlock(scope: !5583, file: !128, line: 154, column: 71)
!5588 = !DILocation(line: 155, column: 3, scope: !5587)
!5589 = !DILocation(line: 156, column: 3, scope: !5587)
!5590 = !DILocation(line: 160, column: 1, scope: !5572)
!5591 = distinct !DISubprogram(name: "mag3110_read_reg", scope: !128, file: !128, line: 130, type: !5592, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5594)
!5592 = !DISubroutineType(types: !5593)
!5593 = !{!181, !3980, !1095}
!5594 = !{!5595, !5596}
!5595 = !DILocalVariable(name: "client", arg: 1, scope: !5591, file: !128, line: 130, type: !3980)
!5596 = !DILocalVariable(name: "reg", arg: 2, scope: !5591, file: !128, line: 130, type: !1095)
!5597 = !DILocation(line: 0, scope: !5591)
!5598 = !DILocation(line: 132, column: 9, scope: !5591)
!5599 = !DILocation(line: 132, column: 2, scope: !5591)
!5600 = distinct !DISubprogram(name: "mag3110_position_show", scope: !128, file: !128, line: 384, type: !4592, scopeLine: 386, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5601)
!5601 = !{!5602, !5603, !5604, !5605}
!5602 = !DILocalVariable(name: "dev", arg: 1, scope: !5600, file: !128, line: 384, type: !3130)
!5603 = !DILocalVariable(name: "attr", arg: 2, scope: !5600, file: !128, line: 385, type: !4594)
!5604 = !DILocalVariable(name: "buf", arg: 3, scope: !5600, file: !128, line: 385, type: !271)
!5605 = !DILocalVariable(name: "val", scope: !5600, file: !128, line: 387, type: !181)
!5606 = !DILocation(line: 0, scope: !5600)
!5607 = !DILocation(line: 388, column: 2, scope: !5600)
!5608 = !DILocation(line: 389, column: 8, scope: !5600)
!5609 = !DILocation(line: 389, column: 23, scope: !5600)
!5610 = !DILocation(line: 390, column: 2, scope: !5600)
!5611 = !DILocation(line: 391, column: 9, scope: !5600)
!5612 = !DILocation(line: 391, column: 2, scope: !5600)
!5613 = distinct !DISubprogram(name: "mag3110_position_store", scope: !128, file: !128, line: 394, type: !4597, scopeLine: 397, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5614)
!5614 = !{!5615, !5616, !5617, !5618, !5619, !5620}
!5615 = !DILocalVariable(name: "dev", arg: 1, scope: !5613, file: !128, line: 394, type: !3130)
!5616 = !DILocalVariable(name: "attr", arg: 2, scope: !5613, file: !128, line: 395, type: !4594)
!5617 = !DILocalVariable(name: "buf", arg: 3, scope: !5613, file: !128, line: 396, type: !206)
!5618 = !DILocalVariable(name: "count", arg: 4, scope: !5613, file: !128, line: 396, type: !315)
!5619 = !DILocalVariable(name: "position", scope: !5613, file: !128, line: 398, type: !679)
!5620 = !DILocalVariable(name: "ret", scope: !5613, file: !128, line: 399, type: !181)
!5621 = !DILocation(line: 0, scope: !5613)
!5622 = !DILocation(line: 398, column: 2, scope: !5613)
!5623 = !DILocalVariable(name: "s", arg: 1, scope: !5624, file: !4502, line: 361, type: !206)
!5624 = distinct !DISubprogram(name: "kstrtol", scope: !4502, file: !4502, line: 361, type: !4503, scopeLine: 362, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5625)
!5625 = !{!5623, !5626, !5627}
!5626 = !DILocalVariable(name: "base", arg: 2, scope: !5624, file: !4502, line: 361, type: !7)
!5627 = !DILocalVariable(name: "res", arg: 3, scope: !5624, file: !4502, line: 361, type: !4505)
!5628 = !DILocation(line: 0, scope: !5624, inlinedAt: !5629)
!5629 = distinct !DILocation(line: 400, column: 8, scope: !5613)
!5630 = !DILocation(line: 371, column: 10, scope: !5631, inlinedAt: !5629)
!5631 = distinct !DILexicalBlock(scope: !5624, file: !4502, line: 367, column: 6)
!5632 = !DILocation(line: 401, column: 6, scope: !5633)
!5633 = distinct !DILexicalBlock(scope: !5613, file: !128, line: 401, column: 6)
!5634 = !DILocation(line: 401, column: 6, scope: !5613)
!5635 = !DILocation(line: 402, column: 3, scope: !5636)
!5636 = distinct !DILexicalBlock(scope: !5633, file: !128, line: 401, column: 11)
!5637 = !DILocation(line: 403, column: 3, scope: !5636)
!5638 = !DILocation(line: 406, column: 2, scope: !5613)
!5639 = !DILocation(line: 407, column: 33, scope: !5613)
!5640 = !DILocation(line: 407, column: 2, scope: !5613)
!5641 = !DILocation(line: 407, column: 17, scope: !5613)
!5642 = !DILocation(line: 407, column: 26, scope: !5613)
!5643 = !DILocation(line: 408, column: 2, scope: !5613)
!5644 = !DILocation(line: 409, column: 2, scope: !5613)
!5645 = !DILocation(line: 410, column: 1, scope: !5613)
!5646 = distinct !DISubprogram(name: "mag3110_dr_mode_show", scope: !128, file: !128, line: 344, type: !4592, scopeLine: 346, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5647)
!5647 = !{!5648, !5649, !5650, !5651, !5652}
!5648 = !DILocalVariable(name: "dev", arg: 1, scope: !5646, file: !128, line: 344, type: !3130)
!5649 = !DILocalVariable(name: "attr", arg: 2, scope: !5646, file: !128, line: 345, type: !4594)
!5650 = !DILocalVariable(name: "buf", arg: 3, scope: !5646, file: !128, line: 345, type: !271)
!5651 = !DILocalVariable(name: "client", scope: !5646, file: !128, line: 347, type: !3980)
!5652 = !DILocalVariable(name: "val", scope: !5646, file: !128, line: 348, type: !181)
!5653 = !DILocation(line: 0, scope: !5646)
!5654 = !DILocation(line: 350, column: 11, scope: !5646)
!5655 = !DILocation(line: 350, column: 26, scope: !5646)
!5656 = !DILocation(line: 351, column: 9, scope: !5646)
!5657 = !DILocation(line: 352, column: 33, scope: !5646)
!5658 = !DILocation(line: 354, column: 9, scope: !5646)
!5659 = !DILocation(line: 354, column: 2, scope: !5646)
!5660 = distinct !DISubprogram(name: "mag3110_dr_mode_store", scope: !128, file: !128, line: 357, type: !4597, scopeLine: 360, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5661)
!5661 = !{!5662, !5663, !5664, !5665, !5666, !5667, !5668, !5669}
!5662 = !DILocalVariable(name: "dev", arg: 1, scope: !5660, file: !128, line: 357, type: !3130)
!5663 = !DILocalVariable(name: "attr", arg: 2, scope: !5660, file: !128, line: 358, type: !4594)
!5664 = !DILocalVariable(name: "buf", arg: 3, scope: !5660, file: !128, line: 359, type: !206)
!5665 = !DILocalVariable(name: "count", arg: 4, scope: !5660, file: !128, line: 359, type: !315)
!5666 = !DILocalVariable(name: "client", scope: !5660, file: !128, line: 361, type: !3980)
!5667 = !DILocalVariable(name: "reg", scope: !5660, file: !128, line: 362, type: !181)
!5668 = !DILocalVariable(name: "ret", scope: !5660, file: !128, line: 362, type: !181)
!5669 = !DILocalVariable(name: "val", scope: !5660, file: !128, line: 363, type: !377)
!5670 = !DILocation(line: 0, scope: !5660)
!5671 = !DILocation(line: 363, column: 2, scope: !5660)
!5672 = !DILocalVariable(name: "s", arg: 1, scope: !5673, file: !4502, line: 332, type: !206)
!5673 = distinct !DISubprogram(name: "kstrtoul", scope: !4502, file: !4502, line: 332, type: !4510, scopeLine: 333, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5674)
!5674 = !{!5672, !5675, !5676}
!5675 = !DILocalVariable(name: "base", arg: 2, scope: !5673, file: !4502, line: 332, type: !7)
!5676 = !DILocalVariable(name: "res", arg: 3, scope: !5673, file: !4502, line: 332, type: !3702)
!5677 = !DILocation(line: 0, scope: !5673, inlinedAt: !5678)
!5678 = distinct !DILocation(line: 366, column: 7, scope: !5679)
!5679 = distinct !DILexicalBlock(scope: !5660, file: !128, line: 366, column: 6)
!5680 = !DILocation(line: 342, column: 10, scope: !5681, inlinedAt: !5678)
!5681 = distinct !DILexicalBlock(scope: !5673, file: !4502, line: 338, column: 6)
!5682 = !DILocation(line: 366, column: 31, scope: !5679)
!5683 = !DILocation(line: 366, column: 40, scope: !5679)
!5684 = !DILocation(line: 366, column: 44, scope: !5679)
!5685 = !DILocation(line: 366, column: 36, scope: !5679)
!5686 = !DILocation(line: 369, column: 11, scope: !5660)
!5687 = !DILocation(line: 369, column: 26, scope: !5660)
!5688 = !DILocation(line: 370, column: 8, scope: !5660)
!5689 = !DILocation(line: 370, column: 52, scope: !5660)
!5690 = !DILocation(line: 372, column: 10, scope: !5660)
!5691 = !DILocation(line: 372, column: 14, scope: !5660)
!5692 = !DILocation(line: 372, column: 6, scope: !5660)
!5693 = !DILocation(line: 374, column: 53, scope: !5660)
!5694 = !DILocation(line: 374, column: 8, scope: !5660)
!5695 = !DILocation(line: 375, column: 10, scope: !5696)
!5696 = distinct !DILexicalBlock(scope: !5660, file: !128, line: 375, column: 6)
!5697 = !DILocation(line: 379, column: 1, scope: !5660)
!5698 = distinct !DISubprogram(name: "mag3110_enable_show", scope: !128, file: !128, line: 289, type: !4592, scopeLine: 291, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5699)
!5699 = !{!5700, !5701, !5702, !5703, !5704}
!5700 = !DILocalVariable(name: "dev", arg: 1, scope: !5698, file: !128, line: 289, type: !3130)
!5701 = !DILocalVariable(name: "attr", arg: 2, scope: !5698, file: !128, line: 290, type: !4594)
!5702 = !DILocalVariable(name: "buf", arg: 3, scope: !5698, file: !128, line: 290, type: !271)
!5703 = !DILocalVariable(name: "client", scope: !5698, file: !128, line: 292, type: !3980)
!5704 = !DILocalVariable(name: "val", scope: !5698, file: !128, line: 293, type: !181)
!5705 = !DILocation(line: 0, scope: !5698)
!5706 = !DILocation(line: 294, column: 2, scope: !5698)
!5707 = !DILocation(line: 295, column: 11, scope: !5698)
!5708 = !DILocation(line: 295, column: 26, scope: !5698)
!5709 = !DILocation(line: 296, column: 8, scope: !5698)
!5710 = !DILocation(line: 296, column: 52, scope: !5698)
!5711 = !DILocation(line: 298, column: 2, scope: !5698)
!5712 = !DILocation(line: 299, column: 9, scope: !5698)
!5713 = !DILocation(line: 299, column: 2, scope: !5698)
!5714 = distinct !DISubprogram(name: "mag3110_enable_store", scope: !128, file: !128, line: 302, type: !4597, scopeLine: 305, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5715)
!5715 = !{!5716, !5717, !5718, !5719, !5720, !5721, !5722, !5723, !5724}
!5716 = !DILocalVariable(name: "dev", arg: 1, scope: !5714, file: !128, line: 302, type: !3130)
!5717 = !DILocalVariable(name: "attr", arg: 2, scope: !5714, file: !128, line: 303, type: !4594)
!5718 = !DILocalVariable(name: "buf", arg: 3, scope: !5714, file: !128, line: 304, type: !206)
!5719 = !DILocalVariable(name: "count", arg: 4, scope: !5714, file: !128, line: 304, type: !315)
!5720 = !DILocalVariable(name: "client", scope: !5714, file: !128, line: 306, type: !3980)
!5721 = !DILocalVariable(name: "reg", scope: !5714, file: !128, line: 307, type: !181)
!5722 = !DILocalVariable(name: "ret", scope: !5714, file: !128, line: 307, type: !181)
!5723 = !DILocalVariable(name: "enable", scope: !5714, file: !128, line: 308, type: !679)
!5724 = !DILocalVariable(name: "tmp_data", scope: !5714, file: !128, line: 309, type: !5527)
!5725 = !DILocation(line: 0, scope: !5714)
!5726 = !DILocation(line: 308, column: 2, scope: !5714)
!5727 = !DILocation(line: 309, column: 2, scope: !5714)
!5728 = !DILocation(line: 309, column: 5, scope: !5714)
!5729 = !DILocation(line: 0, scope: !5624, inlinedAt: !5730)
!5730 = distinct !DILocation(line: 311, column: 8, scope: !5714)
!5731 = !DILocation(line: 371, column: 10, scope: !5631, inlinedAt: !5730)
!5732 = !DILocation(line: 312, column: 6, scope: !5733)
!5733 = distinct !DILexicalBlock(scope: !5714, file: !128, line: 312, column: 6)
!5734 = !DILocation(line: 312, column: 6, scope: !5714)
!5735 = !DILocation(line: 313, column: 3, scope: !5736)
!5736 = distinct !DILexicalBlock(scope: !5733, file: !128, line: 312, column: 11)
!5737 = !DILocation(line: 314, column: 3, scope: !5736)
!5738 = !DILocation(line: 317, column: 2, scope: !5714)
!5739 = !DILocation(line: 318, column: 11, scope: !5714)
!5740 = !DILocation(line: 318, column: 26, scope: !5714)
!5741 = !DILocation(line: 320, column: 8, scope: !5714)
!5742 = !DILocation(line: 321, column: 6, scope: !5743)
!5743 = distinct !DILexicalBlock(scope: !5714, file: !128, line: 321, column: 6)
!5744 = !DILocation(line: 321, column: 13, scope: !5743)
!5745 = !DILocation(line: 321, column: 16, scope: !5743)
!5746 = !DILocation(line: 321, column: 31, scope: !5743)
!5747 = !DILocation(line: 321, column: 38, scope: !5743)
!5748 = !DILocation(line: 321, column: 6, scope: !5714)
!5749 = !DILocation(line: 323, column: 54, scope: !5750)
!5750 = distinct !DILexicalBlock(scope: !5743, file: !128, line: 321, column: 54)
!5751 = !DILocation(line: 323, column: 9, scope: !5750)
!5752 = !DILocation(line: 324, column: 8, scope: !5753)
!5753 = distinct !DILexicalBlock(scope: !5750, file: !128, line: 324, column: 7)
!5754 = !DILocation(line: 324, column: 7, scope: !5750)
!5755 = !DILocation(line: 325, column: 4, scope: !5753)
!5756 = !DILocation(line: 325, column: 19, scope: !5753)
!5757 = !DILocation(line: 325, column: 26, scope: !5753)
!5758 = !DILocation(line: 326, column: 21, scope: !5759)
!5759 = distinct !DILexicalBlock(scope: !5743, file: !128, line: 326, column: 13)
!5760 = !DILocation(line: 326, column: 24, scope: !5759)
!5761 = !DILocation(line: 326, column: 39, scope: !5759)
!5762 = !DILocation(line: 326, column: 46, scope: !5759)
!5763 = !DILocation(line: 326, column: 13, scope: !5743)
!5764 = !DILocation(line: 328, column: 54, scope: !5765)
!5765 = distinct !DILexicalBlock(scope: !5759, file: !128, line: 326, column: 62)
!5766 = !DILocation(line: 328, column: 9, scope: !5765)
!5767 = !DILocation(line: 329, column: 8, scope: !5768)
!5768 = distinct !DILexicalBlock(scope: !5765, file: !128, line: 329, column: 7)
!5769 = !DILocation(line: 329, column: 7, scope: !5765)
!5770 = !DILocation(line: 330, column: 4, scope: !5768)
!5771 = !DILocation(line: 330, column: 19, scope: !5768)
!5772 = !DILocation(line: 330, column: 26, scope: !5768)
!5773 = !DILocation(line: 334, column: 2, scope: !5714)
!5774 = !DILocation(line: 335, column: 26, scope: !5714)
!5775 = !DILocation(line: 335, column: 41, scope: !5714)
!5776 = !DILocation(line: 335, column: 2, scope: !5714)
!5777 = !DILocation(line: 337, column: 2, scope: !5714)
!5778 = !DILocation(line: 338, column: 2, scope: !5714)
!5779 = !DILocation(line: 339, column: 1, scope: !5714)
!5780 = distinct !DISubprogram(name: "mag3110_dev_poll", scope: !128, file: !128, line: 258, type: !4127, scopeLine: 259, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5781)
!5781 = !{!5782}
!5782 = !DILocalVariable(name: "dev", arg: 1, scope: !5780, file: !128, line: 258, type: !4121)
!5783 = !DILocation(line: 0, scope: !5780)
!5784 = !DILocation(line: 260, column: 2, scope: !5780)
!5785 = !DILocation(line: 261, column: 1, scope: !5780)
!5786 = distinct !DISubprogram(name: "mag3110_irq_handler", scope: !128, file: !128, line: 263, type: !3901, scopeLine: 264, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5787)
!5787 = !{!5788, !5789, !5790, !5791}
!5788 = !DILocalVariable(name: "irq", arg: 1, scope: !5786, file: !128, line: 263, type: !181)
!5789 = !DILocalVariable(name: "dev_id", arg: 2, scope: !5786, file: !128, line: 263, type: !338)
!5790 = !DILocalVariable(name: "result", scope: !5786, file: !128, line: 265, type: !181)
!5791 = !DILocalVariable(name: "tmp_data", scope: !5786, file: !128, line: 266, type: !5527)
!5792 = !DILocation(line: 0, scope: !5786)
!5793 = !DILocation(line: 266, column: 2, scope: !5786)
!5794 = !DILocation(line: 266, column: 5, scope: !5786)
!5795 = !DILocation(line: 267, column: 36, scope: !5786)
!5796 = !DILocation(line: 267, column: 51, scope: !5786)
!5797 = !DILocation(line: 267, column: 11, scope: !5786)
!5798 = !DILocation(line: 269, column: 15, scope: !5799)
!5799 = distinct !DILexicalBlock(scope: !5786, file: !128, line: 269, column: 6)
!5800 = !DILocation(line: 269, column: 6, scope: !5786)
!5801 = !DILocation(line: 272, column: 2, scope: !5786)
!5802 = !DILocation(line: 272, column: 17, scope: !5786)
!5803 = !DILocation(line: 272, column: 28, scope: !5786)
!5804 = !DILocation(line: 274, column: 21, scope: !5805)
!5805 = distinct !DILexicalBlock(scope: !5786, file: !128, line: 274, column: 6)
!5806 = !DILocation(line: 274, column: 28, scope: !5805)
!5807 = !DILocation(line: 274, column: 6, scope: !5786)
!5808 = !DILocation(line: 280, column: 42, scope: !5805)
!5809 = !DILocation(line: 280, column: 3, scope: !5805)
!5810 = !DILocation(line: 284, column: 3, scope: !5805)
!5811 = !DILocation(line: 287, column: 1, scope: !5786)
!5812 = distinct !DISubprogram(name: "mag3110_init_client", scope: !128, file: !128, line: 165, type: !4001, scopeLine: 166, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5813)
!5813 = !{!5814, !5815, !5816}
!5814 = !DILocalVariable(name: "client", arg: 1, scope: !5812, file: !128, line: 165, type: !3980)
!5815 = !DILocalVariable(name: "val", scope: !5812, file: !128, line: 167, type: !181)
!5816 = !DILocalVariable(name: "ret", scope: !5812, file: !128, line: 167, type: !181)
!5817 = !DILocation(line: 0, scope: !5812)
!5818 = !DILocation(line: 171, column: 8, scope: !5812)
!5819 = !DILocation(line: 174, column: 8, scope: !5812)
!5820 = !DILocation(line: 176, column: 53, scope: !5812)
!5821 = !DILocation(line: 176, column: 8, scope: !5812)
!5822 = distinct !DISubprogram(name: "report_abs", scope: !128, file: !128, line: 240, type: !3050, scopeLine: 241, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5823)
!5823 = !{!5824, !5825, !5826, !5827, !5828}
!5824 = !DILocalVariable(name: "idev", scope: !5822, file: !128, line: 242, type: !4135)
!5825 = !DILocalVariable(name: "x", scope: !5822, file: !128, line: 243, type: !1502)
!5826 = !DILocalVariable(name: "y", scope: !5822, file: !128, line: 243, type: !1502)
!5827 = !DILocalVariable(name: "z", scope: !5822, file: !128, line: 243, type: !1502)
!5828 = !DILabel(scope: !5822, name: "out", file: !128, line: 254)
!5829 = !DILocation(line: 243, column: 2, scope: !5822)
!5830 = !DILocation(line: 245, column: 2, scope: !5822)
!5831 = !DILocation(line: 0, scope: !5822)
!5832 = !DILocation(line: 246, column: 6, scope: !5833)
!5833 = distinct !DILexicalBlock(scope: !5822, file: !128, line: 246, column: 6)
!5834 = !DILocation(line: 246, column: 36, scope: !5833)
!5835 = !DILocation(line: 246, column: 6, scope: !5822)
!5836 = !DILocation(line: 248, column: 2, scope: !5822)
!5837 = !DILocation(line: 249, column: 9, scope: !5822)
!5838 = !DILocation(line: 249, column: 24, scope: !5822)
!5839 = !DILocation(line: 249, column: 34, scope: !5822)
!5840 = !DILocation(line: 250, column: 32, scope: !5822)
!5841 = !DILocalVariable(name: "dev", arg: 1, scope: !5842, file: !4137, line: 401, type: !4135)
!5842 = distinct !DISubprogram(name: "input_report_abs", scope: !4137, file: !4137, line: 401, type: !5843, scopeLine: 402, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5845)
!5843 = !DISubroutineType(types: !5844)
!5844 = !{null, !4135, !7, !181}
!5845 = !{!5841, !5846, !5847}
!5846 = !DILocalVariable(name: "code", arg: 2, scope: !5842, file: !4137, line: 401, type: !7)
!5847 = !DILocalVariable(name: "value", arg: 3, scope: !5842, file: !4137, line: 401, type: !181)
!5848 = !DILocation(line: 0, scope: !5842, inlinedAt: !5849)
!5849 = distinct !DILocation(line: 250, column: 2, scope: !5822)
!5850 = !DILocation(line: 403, column: 2, scope: !5842, inlinedAt: !5849)
!5851 = !DILocation(line: 251, column: 32, scope: !5822)
!5852 = !DILocation(line: 0, scope: !5842, inlinedAt: !5853)
!5853 = distinct !DILocation(line: 251, column: 2, scope: !5822)
!5854 = !DILocation(line: 403, column: 2, scope: !5842, inlinedAt: !5853)
!5855 = !DILocation(line: 252, column: 32, scope: !5822)
!5856 = !DILocation(line: 0, scope: !5842, inlinedAt: !5857)
!5857 = distinct !DILocation(line: 252, column: 2, scope: !5822)
!5858 = !DILocation(line: 403, column: 2, scope: !5842, inlinedAt: !5857)
!5859 = !DILocalVariable(name: "dev", arg: 1, scope: !5860, file: !4137, line: 416, type: !4135)
!5860 = distinct !DISubprogram(name: "input_sync", scope: !4137, file: !4137, line: 416, type: !4310, scopeLine: 417, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5861)
!5861 = !{!5859}
!5862 = !DILocation(line: 0, scope: !5860, inlinedAt: !5863)
!5863 = distinct !DILocation(line: 253, column: 2, scope: !5822)
!5864 = !DILocation(line: 418, column: 2, scope: !5860, inlinedAt: !5863)
!5865 = !DILocation(line: 253, column: 2, scope: !5822)
!5866 = !DILocation(line: 254, column: 1, scope: !5822)
!5867 = !DILocation(line: 255, column: 2, scope: !5822)
!5868 = !DILocation(line: 256, column: 1, scope: !5822)
!5869 = distinct !DISubprogram(name: "mag3110_read_data", scope: !128, file: !128, line: 194, type: !5870, scopeLine: 195, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5873)
!5870 = !DISubroutineType(types: !5871)
!5871 = !{!181, !5872, !5872, !5872}
!5872 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1502, size: 32)
!5873 = !{!5874, !5875, !5876, !5877, !5878, !5879, !5880, !5881, !5884, !5887, !5889, !5890, !5894, !5897}
!5874 = !DILocalVariable(name: "x", arg: 1, scope: !5869, file: !128, line: 194, type: !5872)
!5875 = !DILocalVariable(name: "y", arg: 2, scope: !5869, file: !128, line: 194, type: !5872)
!5876 = !DILocalVariable(name: "z", arg: 3, scope: !5869, file: !128, line: 194, type: !5872)
!5877 = !DILocalVariable(name: "data", scope: !5869, file: !128, line: 196, type: !4546)
!5878 = !DILocalVariable(name: "tmp_data", scope: !5869, file: !128, line: 197, type: !5527)
!5879 = !DILocalVariable(name: "retry", scope: !5869, file: !128, line: 198, type: !181)
!5880 = !DILocalVariable(name: "result", scope: !5869, file: !128, line: 199, type: !181)
!5881 = !DILocalVariable(name: "__ret", scope: !5882, file: !128, line: 205, type: !679)
!5882 = distinct !DILexicalBlock(scope: !5883, file: !128, line: 205, column: 24)
!5883 = distinct !DILexicalBlock(scope: !5869, file: !128, line: 205, column: 6)
!5884 = !DILocalVariable(name: "__cond", scope: !5885, file: !128, line: 205, type: !332)
!5885 = distinct !DILexicalBlock(scope: !5886, file: !128, line: 205, column: 24)
!5886 = distinct !DILexicalBlock(scope: !5882, file: !128, line: 205, column: 24)
!5887 = !DILocalVariable(name: "__wq_entry", scope: !5888, file: !128, line: 205, type: !4466)
!5888 = distinct !DILexicalBlock(scope: !5886, file: !128, line: 205, column: 24)
!5889 = !DILocalVariable(name: "__ret", scope: !5888, file: !128, line: 205, type: !679)
!5890 = !DILocalVariable(name: "__int", scope: !5891, file: !128, line: 205, type: !679)
!5891 = distinct !DILexicalBlock(scope: !5892, file: !128, line: 205, column: 24)
!5892 = distinct !DILexicalBlock(scope: !5893, file: !128, line: 205, column: 24)
!5893 = distinct !DILexicalBlock(scope: !5888, file: !128, line: 205, column: 24)
!5894 = !DILocalVariable(name: "__cond", scope: !5895, file: !128, line: 205, type: !332)
!5895 = distinct !DILexicalBlock(scope: !5896, file: !128, line: 205, column: 24)
!5896 = distinct !DILexicalBlock(scope: !5891, file: !128, line: 205, column: 24)
!5897 = !DILabel(scope: !5888, name: "__out", file: !128, line: 205)
!5898 = !DILocation(line: 0, scope: !5869)
!5899 = !DILocation(line: 197, column: 2, scope: !5869)
!5900 = !DILocation(line: 197, column: 5, scope: !5869)
!5901 = !DILocation(line: 201, column: 7, scope: !5902)
!5902 = distinct !DILexicalBlock(scope: !5869, file: !128, line: 201, column: 6)
!5903 = !DILocation(line: 201, column: 21, scope: !5902)
!5904 = !DILocation(line: 201, column: 39, scope: !5902)
!5905 = !DILocation(line: 201, column: 46, scope: !5902)
!5906 = !DILocation(line: 201, column: 6, scope: !5869)
!5907 = !DILocation(line: 205, column: 12, scope: !5883)
!5908 = !DILocation(line: 205, column: 6, scope: !5883)
!5909 = !DILocation(line: 205, column: 20, scope: !5883)
!5910 = !DILocation(line: 0, scope: !5882)
!5911 = !DILocation(line: 205, column: 24, scope: !5885)
!5912 = !DILocation(line: 0, scope: !5885)
!5913 = !{i8 0, i8 2}
!5914 = !DILocation(line: 205, column: 24, scope: !5882)
!5915 = !DILocation(line: 205, column: 24, scope: !5888)
!5916 = !DILocation(line: 0, scope: !5888)
!5917 = !DILocation(line: 0, scope: !5891)
!5918 = !DILocation(line: 205, column: 24, scope: !5891)
!5919 = !DILocation(line: 205, column: 24, scope: !5895)
!5920 = !DILocation(line: 0, scope: !5895)
!5921 = !DILocation(line: 205, column: 24, scope: !5922)
!5922 = distinct !DILexicalBlock(scope: !5895, file: !128, line: 205, column: 24)
!5923 = !DILocation(line: 205, column: 24, scope: !5924)
!5924 = distinct !DILexicalBlock(scope: !5891, file: !128, line: 205, column: 24)
!5925 = !DILocation(line: 205, column: 24, scope: !5892)
!5926 = distinct !{!5926, !5927, !5927}
!5927 = !DILocation(line: 205, column: 24, scope: !5893)
!5928 = !DILocation(line: 205, column: 24, scope: !5886)
!5929 = !DILocation(line: 205, column: 24, scope: !5883)
!5930 = !DILocation(line: 205, column: 6, scope: !5869)
!5931 = !DILocation(line: 0, scope: !5932)
!5932 = distinct !DILexicalBlock(scope: !5869, file: !128, line: 212, column: 5)
!5933 = !DILocation(line: 212, column: 2, scope: !5869)
!5934 = !DILocation(line: 213, column: 3, scope: !5932)
!5935 = !DILocation(line: 214, column: 43, scope: !5932)
!5936 = !DILocation(line: 214, column: 12, scope: !5932)
!5937 = !DILocation(line: 216, column: 8, scope: !5932)
!5938 = !DILocation(line: 217, column: 20, scope: !5869)
!5939 = !DILocation(line: 217, column: 44, scope: !5869)
!5940 = !DILocation(line: 217, column: 2, scope: !5932)
!5941 = distinct !{!5941, !5933, !5942}
!5942 = !DILocation(line: 217, column: 56, scope: !5869)
!5943 = !DILocation(line: 219, column: 12, scope: !5944)
!5944 = distinct !DILexicalBlock(scope: !5869, file: !128, line: 219, column: 6)
!5945 = !DILocation(line: 219, column: 6, scope: !5869)
!5946 = !DILocation(line: 222, column: 8, scope: !5869)
!5947 = !DILocation(line: 222, column: 19, scope: !5869)
!5948 = !DILocation(line: 224, column: 2, scope: !5869)
!5949 = !DILocation(line: 224, column: 40, scope: !5869)
!5950 = !DILocation(line: 224, column: 9, scope: !5869)
!5951 = !DILocation(line: 225, column: 37, scope: !5952)
!5952 = distinct !DILexicalBlock(scope: !5953, file: !128, line: 225, column: 7)
!5953 = distinct !DILexicalBlock(scope: !5869, file: !128, line: 224, column: 68)
!5954 = !DILocation(line: 225, column: 7, scope: !5952)
!5955 = !DILocation(line: 227, column: 19, scope: !5952)
!5956 = !DILocation(line: 225, column: 7, scope: !5953)
!5957 = distinct !{!5957, !5948, !5958}
!5958 = !DILocation(line: 229, column: 2, scope: !5869)
!5959 = !DILocation(line: 231, column: 9, scope: !5869)
!5960 = !DILocation(line: 231, column: 21, scope: !5869)
!5961 = !DILocation(line: 231, column: 39, scope: !5869)
!5962 = !DILocation(line: 231, column: 37, scope: !5869)
!5963 = !DILocation(line: 231, column: 5, scope: !5869)
!5964 = !DILocation(line: 232, column: 9, scope: !5869)
!5965 = !DILocation(line: 232, column: 21, scope: !5869)
!5966 = !DILocation(line: 232, column: 39, scope: !5869)
!5967 = !DILocation(line: 232, column: 37, scope: !5869)
!5968 = !DILocation(line: 232, column: 5, scope: !5869)
!5969 = !DILocation(line: 233, column: 9, scope: !5869)
!5970 = !DILocation(line: 233, column: 21, scope: !5869)
!5971 = !DILocation(line: 233, column: 39, scope: !5869)
!5972 = !DILocation(line: 233, column: 37, scope: !5869)
!5973 = !DILocation(line: 233, column: 5, scope: !5869)
!5974 = !DILocation(line: 235, column: 2, scope: !5869)
!5975 = !DILocation(line: 237, column: 2, scope: !5869)
!5976 = !DILocation(line: 238, column: 1, scope: !5869)
!5977 = distinct !DISubprogram(name: "mag3110_adjust_position", scope: !128, file: !128, line: 109, type: !5870, scopeLine: 110, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5978)
!5978 = !{!5979, !5980, !5981, !5982, !5984, !5985, !5986, !5987}
!5979 = !DILocalVariable(name: "x", arg: 1, scope: !5977, file: !128, line: 109, type: !5872)
!5980 = !DILocalVariable(name: "y", arg: 2, scope: !5977, file: !128, line: 109, type: !5872)
!5981 = !DILocalVariable(name: "z", arg: 3, scope: !5977, file: !128, line: 109, type: !5872)
!5982 = !DILocalVariable(name: "rawdata", scope: !5977, file: !128, line: 111, type: !5983)
!5983 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1502, size: 48, elements: !272)
!5984 = !DILocalVariable(name: "data", scope: !5977, file: !128, line: 111, type: !5983)
!5985 = !DILocalVariable(name: "i", scope: !5977, file: !128, line: 112, type: !181)
!5986 = !DILocalVariable(name: "j", scope: !5977, file: !128, line: 112, type: !181)
!5987 = !DILocalVariable(name: "position", scope: !5977, file: !128, line: 113, type: !181)
!5988 = !DILocation(line: 0, scope: !5977)
!5989 = !DILocation(line: 111, column: 2, scope: !5977)
!5990 = !DILocation(line: 111, column: 8, scope: !5977)
!5991 = !DILocation(line: 111, column: 20, scope: !5977)
!5992 = !DILocation(line: 113, column: 17, scope: !5977)
!5993 = !DILocation(line: 113, column: 32, scope: !5977)
!5994 = !DILocation(line: 114, column: 19, scope: !5995)
!5995 = distinct !DILexicalBlock(scope: !5977, file: !128, line: 114, column: 6)
!5996 = !DILocation(line: 116, column: 15, scope: !5977)
!5997 = !DILocation(line: 116, column: 2, scope: !5977)
!5998 = !DILocation(line: 116, column: 13, scope: !5977)
!5999 = !DILocation(line: 117, column: 15, scope: !5977)
!6000 = !DILocation(line: 117, column: 2, scope: !5977)
!6001 = !DILocation(line: 117, column: 13, scope: !5977)
!6002 = !DILocation(line: 118, column: 15, scope: !5977)
!6003 = !DILocation(line: 118, column: 2, scope: !5977)
!6004 = !DILocation(line: 118, column: 13, scope: !5977)
!6005 = !DILocation(line: 119, column: 2, scope: !6006)
!6006 = distinct !DILexicalBlock(scope: !5977, file: !128, line: 119, column: 2)
!6007 = !DILocation(line: 120, column: 3, scope: !6008)
!6008 = distinct !DILexicalBlock(scope: !6009, file: !128, line: 119, column: 26)
!6009 = distinct !DILexicalBlock(scope: !6006, file: !128, line: 119, column: 2)
!6010 = !DILocation(line: 120, column: 11, scope: !6008)
!6011 = !DILocation(line: 121, column: 3, scope: !6012)
!6012 = distinct !DILexicalBlock(scope: !6008, file: !128, line: 121, column: 3)
!6013 = !DILocation(line: 122, column: 15, scope: !6014)
!6014 = distinct !DILexicalBlock(scope: !6012, file: !128, line: 121, column: 3)
!6015 = !DILocation(line: 122, column: 28, scope: !6014)
!6016 = !DILocation(line: 122, column: 26, scope: !6014)
!6017 = !DILocation(line: 122, column: 12, scope: !6014)
!6018 = !DILocation(line: 121, column: 23, scope: !6014)
!6019 = !DILocation(line: 121, column: 17, scope: !6014)
!6020 = distinct !{!6020, !6011, !6021}
!6021 = !DILocation(line: 122, column: 49, scope: !6012)
!6022 = !DILocation(line: 119, column: 22, scope: !6009)
!6023 = !DILocation(line: 119, column: 16, scope: !6009)
!6024 = distinct !{!6024, !6005, !6025}
!6025 = !DILocation(line: 123, column: 2, scope: !6006)
!6026 = !DILocation(line: 124, column: 7, scope: !5977)
!6027 = !DILocation(line: 124, column: 5, scope: !5977)
!6028 = !DILocation(line: 125, column: 7, scope: !5977)
!6029 = !DILocation(line: 125, column: 5, scope: !5977)
!6030 = !DILocation(line: 126, column: 7, scope: !5977)
!6031 = !DILocation(line: 126, column: 5, scope: !5977)
!6032 = !DILocation(line: 128, column: 1, scope: !5977)
!6033 = distinct !DISubprogram(name: "hex_dump", scope: !128, file: !128, line: 181, type: !6034, scopeLine: 182, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6039)
!6034 = !DISubroutineType(types: !6035)
!6035 = !{null, !6036, !315}
!6036 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6037, size: 32)
!6037 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !6038)
!6038 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint8_t", file: !188, line: 107, baseType: !2280)
!6039 = !{!6040, !6041, !6042}
!6040 = !DILocalVariable(name: "buf", arg: 1, scope: !6033, file: !128, line: 181, type: !6036)
!6041 = !DILocalVariable(name: "len", arg: 2, scope: !6033, file: !128, line: 181, type: !315)
!6042 = !DILocalVariable(name: "i", scope: !6033, file: !128, line: 183, type: !181)
!6043 = !DILocation(line: 0, scope: !6033)
!6044 = !DILocation(line: 185, column: 2, scope: !6045)
!6045 = distinct !DILexicalBlock(scope: !6033, file: !128, line: 185, column: 2)
!6046 = !DILocation(line: 186, column: 19, scope: !6047)
!6047 = distinct !DILexicalBlock(scope: !6048, file: !128, line: 185, column: 28)
!6048 = distinct !DILexicalBlock(scope: !6045, file: !128, line: 185, column: 2)
!6049 = !DILocation(line: 186, column: 3, scope: !6047)
!6050 = !DILocation(line: 185, column: 24, scope: !6048)
!6051 = !DILocation(line: 185, column: 16, scope: !6048)
!6052 = distinct !{!6052, !6044, !6053}
!6053 = !DILocation(line: 187, column: 2, scope: !6045)
!6054 = !DILocation(line: 188, column: 2, scope: !6033)
!6055 = !DILocation(line: 189, column: 1, scope: !6033)
!6056 = distinct !DISubprogram(name: "mag3110_exit", scope: !128, file: !128, line: 659, type: !3050, scopeLine: 660, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !794)
!6057 = !DILocation(line: 661, column: 2, scope: !6056)
!6058 = !DILocation(line: 662, column: 1, scope: !6056)
