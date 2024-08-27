; ModuleID = 'im_thermal_drv.ko.bc'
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

%struct.platform_driver = type { i32 (%struct.platform_device*)*, i32 (%struct.platform_device*)*, void (%struct.platform_device*)*, i32 (%struct.platform_device*, [1 x i32])*, i32 (%struct.platform_device*)*, %struct.device_driver, %struct.platform_device_id*, i8 }
%struct.platform_device = type { i8*, i32, i8, %struct.device, i32, %struct.resource*, %struct.platform_device_id*, i8*, %struct.mfd_cell*, %struct.lock_class_key }
%struct.device = type { %struct.device*, %struct.device_private*, %struct.kobject, i8*, %struct.device_type*, %struct.mutex, %struct.bus_type*, %struct.device_driver*, i8*, i8*, %struct.dev_links_info, %struct.dev_pm_info, %struct.dev_pm_domain*, %struct.dev_pin_info*, %struct.dma_map_ops*, i64*, i64, i32, %struct.timespec*, %struct.list_head, %struct.dma_coherent_mem*, %struct.cma*, %struct.dev_archdata, %struct.device_node*, %struct.fwnode_handle*, i32, i32, %struct.spinlock, %struct.list_head, %struct.klist_node, %struct.class*, %struct.attribute_group**, void (%struct.device*)*, %struct.iommu_group*, %struct.iommu_fwspec*, i8 }
%struct.device_private = type opaque
%struct.kobject = type { i8*, %struct.list_head, %struct.kobject*, %struct.kset*, %struct.kobj_type*, %struct.kernfs_node*, %struct.raw_spinlock, i8 }
%struct.kset = type { %struct.list_head, %struct.spinlock, %struct.kobject, %struct.kset_uevent_ops* }
%struct.kset_uevent_ops = type { i32 (%struct.kset*, %struct.kobject*)*, i8* (%struct.kset*, %struct.kobject*)*, i32 (%struct.kset*, %struct.kobject*, %struct.kobj_uevent_env*)* }
%struct.kobj_uevent_env = type { [3 x i8*], [32 x i8*], i32, [2048 x i8], i32 }
%struct.kobj_type = type { void (%struct.kobject*)*, %struct.sysfs_ops*, %struct.attribute**, %struct.kobj_ns_type_operations* (%struct.kobject*)*, i8* (%struct.kobject*)* }
%struct.sysfs_ops = type { i32 (%struct.kobject*, %struct.attribute*, i8*)*, i32 (%struct.kobject*, %struct.attribute*, i8*, i32)* }
%struct.attribute = type { i8*, i16 }
%struct.kobj_ns_type_operations = type { i32, i1 ()*, i8* ()*, i8* (%struct.sock*)*, i8* ()*, void (i8*)* }
%struct.sock = type opaque
%struct.kernfs_node = type { %union.anon.2, %union.anon.2, %struct.kernfs_node*, i8*, %struct.rb_node, i8*, i32, %union.anon, i8*, %union.anon.4, i16, i16, %struct.kernfs_iattrs* }
%union.anon.2 = type { i32 }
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
%struct.module = type { i32, %struct.list_head, [60 x i8], %struct.module_kobject, %struct.module_attribute*, i8*, i8*, %struct.kobject*, %struct.kernel_symbol*, i32*, i32, %struct.mutex, %struct.kernel_param*, i32, i32, %struct.kernel_symbol*, i32*, i8, %struct.kernel_symbol*, i32*, i32, i32, %struct.exception_table_entry*, i32 ()*, [36 x i8], %struct.module_layout, %struct.module_layout, %struct.mod_arch_specific, i32, i32, %struct.list_head, %struct.bug_entry*, %struct.mod_kallsyms*, %struct.mod_kallsyms, %struct.module_sect_attrs*, %struct.module_notes_attrs*, i8*, i8*, i32, %struct.list_head, %struct.list_head, void ()*, %union.anon.2, [52 x i8] }
%struct.module_kobject = type { %struct.kobject, %struct.module*, %struct.kobject*, %struct.module_param_attrs*, %struct.completion* }
%struct.module_param_attrs = type opaque
%struct.completion = type { i32, %struct.wait_queue_head }
%struct.wait_queue_head = type { %struct.spinlock, %struct.list_head }
%struct.module_attribute = type { %struct.attribute, i32 (%struct.module_attribute*, %struct.module_kobject*, i8*)*, i32 (%struct.module_attribute*, %struct.module_kobject*, i8*, i32)*, void (%struct.module*, i8*)*, i32 (%struct.module*)*, void (%struct.module*)* }
%struct.kernel_param = type { i8*, %struct.module*, %struct.kernel_param_ops*, i16, i8, i8, %union.anon.49 }
%struct.kernel_param_ops = type { i32, i32 (i8*, %struct.kernel_param*)*, i32 (i8*, %struct.kernel_param*)*, void (i8*)* }
%union.anon.49 = type { i8* }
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
%struct.key = type { %struct.arch_spinlock_t, i32, %union.anon.43, %struct.rw_semaphore, %struct.key_user*, i8*, %union.anon.2, i32, %union.anon.2, %union.anon.2, i32, i16, i16, i16, i32, %union.anon.45, %union.anon.47, %struct.key_restriction* }
%union.anon.43 = type { %struct.rb_node }
%struct.key_user = type opaque
%union.anon.45 = type { %struct.keyring_index_key }
%struct.keyring_index_key = type { %struct.key_type*, i8*, i32 }
%struct.key_type = type opaque
%union.anon.47 = type { %union.key_payload }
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
%struct.device_type = type { i8*, %struct.attribute_group**, i32 (%struct.device*, %struct.kobj_uevent_env*)*, i8* (%struct.device*, i16*, %union.anon.2*, %union.anon.2*)*, void (%struct.device*)*, %struct.dev_pm_ops* }
%struct.dev_pm_ops = type { i32 (%struct.device*)*, void (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)*, i32 (%struct.device*)* }
%struct.mutex = type { %union.anon.2, %struct.spinlock, %struct.arch_spinlock_t, %struct.list_head }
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
%struct.spinlock = type { %union.anon.1 }
%union.anon.1 = type { %struct.raw_spinlock }
%struct.list_head = type { %struct.list_head*, %struct.list_head* }
%struct.klist_node = type { i8*, %struct.list_head, %struct.raw_spinlock }
%struct.class = type { i8*, %struct.module*, %struct.attribute_group**, %struct.attribute_group**, %struct.kobject*, i32 (%struct.device*, %struct.kobj_uevent_env*)*, i8* (%struct.device*, i16*)*, void (%struct.class*)*, void (%struct.device*)*, i32 (%struct.device*, [1 x i32])*, i32 (%struct.device*)*, i32 (%struct.device*)*, %struct.kobj_ns_type_operations*, i8* (%struct.device*)*, %struct.dev_pm_ops*, %struct.subsys_private* }
%struct.attribute_group = type { i8*, i16 (%struct.kobject*, %struct.attribute*, i32)*, i16 (%struct.kobject*, %struct.bin_attribute*, i32)*, %struct.attribute**, %struct.bin_attribute** }
%struct.iommu_group = type opaque
%struct.iommu_fwspec = type opaque
%struct.resource = type { i32, i32, i8*, i32, i32, %struct.resource*, %struct.resource*, %struct.resource* }
%struct.mfd_cell = type opaque
%struct.lock_class_key = type {}
%struct.device_driver = type { i8*, %struct.bus_type*, %struct.module*, i8*, i8, i32, %struct.of_device_id*, %struct.acpi_device_id*, i32 (%struct.device*)*, i32 (%struct.device*)*, void (%struct.device*)*, i32 (%struct.device*, [1 x i32])*, i32 (%struct.device*)*, %struct.attribute_group**, %struct.dev_pm_ops*, %struct.driver_private* }
%struct.of_device_id = type { [32 x i8], [32 x i8], [128 x i8], i8* }
%struct.acpi_device_id = type { [9 x i8], i32, i32, i32 }
%struct.driver_private = type opaque
%struct.platform_device_id = type { [20 x i8], i32 }
%struct.thermal_soc_data = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.notifier_block = type { i32 (%struct.notifier_block*, i32, i8*)*, %struct.notifier_block*, i32 }
%struct.imx_thermal_data = type { %struct.cpufreq_policy*, %struct.thermal_zone_device*, [2 x %struct.thermal_cooling_device*], i32, %struct.regmap*, i32, i32, i32, i32, i32, i32, i32, i8, i32, %struct.clk*, %struct.mutex, %struct.thermal_soc_data*, i8* }
%struct.cpufreq_policy = type { [1 x %struct.cpumask], [1 x %struct.cpumask], [1 x %struct.cpumask], i32, i32, %struct.clk*, %struct.cpufreq_cpuinfo, i32, i32, i32, i32, i32, i32, i32, %struct.cpufreq_governor*, i8*, [16 x i8], %struct.work_struct, %struct.timespec, %struct.cpufreq_cpuinfo*, i32, %struct.list_head, %struct.kobject, %struct.completion, %struct.rw_semaphore, i8, i8, i32, i8, i32, i32, i8, %struct.spinlock, %struct.wait_queue_head, %struct.task_struct*, %struct.cpufreq_stats*, i8* }
%struct.cpufreq_cpuinfo = type { i32, i32, i32 }
%struct.cpufreq_governor = type { [16 x i8], i32 (%struct.cpufreq_policy*)*, void (%struct.cpufreq_policy*)*, i32 (%struct.cpufreq_policy*)*, void (%struct.cpufreq_policy*)*, void (%struct.cpufreq_policy*)*, i32 (%struct.cpufreq_policy*, i8*)*, i32 (%struct.cpufreq_policy*, i32)*, i8, %struct.list_head, %struct.module* }
%struct.cpufreq_stats = type opaque
%struct.thermal_zone_device = type { i32, [20 x i8], %struct.device, %struct.attribute_group, %struct.thermal_attr*, %struct.thermal_attr*, %struct.thermal_attr*, i8*, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, %union.anon.2, %struct.thermal_zone_device_ops*, %struct.thermal_zone_params*, %struct.thermal_governor*, i8*, %struct.list_head, %struct.ida, %struct.mutex, %struct.list_head, %struct.delayed_work, i32 }
%struct.thermal_attr = type { %struct.device_attribute, [20 x i8] }
%struct.device_attribute = type { %struct.attribute, i32 (%struct.device*, %struct.device_attribute*, i8*)*, i32 (%struct.device*, %struct.device_attribute*, i8*, i32)* }
%struct.thermal_zone_device_ops = type { i32 (%struct.thermal_zone_device*, %struct.thermal_cooling_device*)*, i32 (%struct.thermal_zone_device*, %struct.thermal_cooling_device*)*, i32 (%struct.thermal_zone_device*, i32*)*, i32 (%struct.thermal_zone_device*, i32, i32)*, i32 (%struct.thermal_zone_device*, i32*)*, i32 (%struct.thermal_zone_device*, i32)*, i32 (%struct.thermal_zone_device*, i32, i32*)*, i32 (%struct.thermal_zone_device*, i32, i32*)*, i32 (%struct.thermal_zone_device*, i32, i32)*, i32 (%struct.thermal_zone_device*, i32, i32*)*, i32 (%struct.thermal_zone_device*, i32, i32)*, i32 (%struct.thermal_zone_device*, i32*)*, i32 (%struct.thermal_zone_device*, i32)*, i32 (%struct.thermal_zone_device*, i32, i32*)*, i32 (%struct.thermal_zone_device*, i32, i32)* }
%struct.thermal_cooling_device = type { i32, [20 x i8], %struct.device, %struct.device_node*, i8*, %struct.thermal_cooling_device_ops*, i8, %struct.mutex, %struct.list_head, %struct.list_head }
%struct.thermal_cooling_device_ops = type { i32 (%struct.thermal_cooling_device*, i32*)*, i32 (%struct.thermal_cooling_device*, i32*)*, i32 (%struct.thermal_cooling_device*, i32)*, i32 (%struct.thermal_cooling_device*, %struct.thermal_zone_device*, i32*)*, i32 (%struct.thermal_cooling_device*, %struct.thermal_zone_device*, i32, i32*)*, i32 (%struct.thermal_cooling_device*, %struct.thermal_zone_device*, i32, i32*)* }
%struct.thermal_zone_params = type { [20 x i8], i8, i32, %struct.thermal_bind_params*, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.thermal_bind_params = type { %struct.thermal_cooling_device*, i32, i32, i32*, i32 (%struct.thermal_zone_device*, %struct.thermal_cooling_device*)* }
%struct.thermal_governor = type { [20 x i8], i32 (%struct.thermal_zone_device*)*, void (%struct.thermal_zone_device*)*, i32 (%struct.thermal_zone_device*, i32)*, %struct.list_head }
%struct.ida = type { %struct.radix_tree_root }
%struct.delayed_work = type { %struct.work_struct, %struct.timer_list, %struct.workqueue_struct*, i32 }
%struct.regmap = type opaque
%struct.clk = type opaque
%struct.modversion_info = type { i32, [60 x i8] }

@llvm.used = appending global [15 x i8*] [i8* getelementptr inbounds ([27 x i8], [27 x i8]* @__UNIQUE_ID_alias23, i32 0, i32 0), i8* getelementptr inbounds ([37 x i8], [37 x i8]* @__UNIQUE_ID_author20, i32 0, i32 0), i8* getelementptr inbounds ([51 x i8], [51 x i8]* @__UNIQUE_ID_description21, i32 0, i32 0), i8* getelementptr inbounds ([15 x i8], [15 x i8]* @__UNIQUE_ID_license22, i32 0, i32 0), i8* getelementptr inbounds ([32 x i8], [32 x i8]* @__UNIQUE_ID_alias10, i32 0, i32 0), i8* getelementptr inbounds ([34 x i8], [34 x i8]* @__UNIQUE_ID_alias11, i32 0, i32 0), i8* getelementptr inbounds ([33 x i8], [33 x i8]* @__UNIQUE_ID_alias12, i32 0, i32 0), i8* getelementptr inbounds ([35 x i8], [35 x i8]* @__UNIQUE_ID_alias13, i32 0, i32 0), i8* getelementptr inbounds ([32 x i8], [32 x i8]* @__UNIQUE_ID_alias14, i32 0, i32 0), i8* getelementptr inbounds ([34 x i8], [34 x i8]* @__UNIQUE_ID_alias15, i32 0, i32 0), i8* getelementptr inbounds ([20 x i8], [20 x i8]* @__UNIQUE_ID_name9, i32 0, i32 0), i8* getelementptr inbounds ([35 x i8], [35 x i8]* @__UNIQUE_ID_srcversion16, i32 0, i32 0), i8* getelementptr inbounds ([64 x i8], [64 x i8]* @__UNIQUE_ID_vermagic8, i32 0, i32 0), i8* bitcast ([38 x %struct.modversion_info]* @____versions to i8*), i8* getelementptr inbounds ([9 x i8], [9 x i8]* @__module_depends, i32 0, i32 0)], section "llvm.metadata"
@__UNIQUE_ID_alias23 = internal constant [27 x i8] c"alias=platform:imx-thermal\00", section ".modinfo", align 1, !dbg !0
@__UNIQUE_ID_author20 = internal constant [37 x i8] c"author=Freescale Semiconductor, Inc.\00", section ".modinfo", align 1, !dbg !3956
@__UNIQUE_ID_description21 = internal constant [51 x i8] c"description=Thermal driver for Freescale i.MX SoCs\00", section ".modinfo", align 1, !dbg !3961
@__UNIQUE_ID_license22 = internal constant [15 x i8] c"license=GPL v2\00", section ".modinfo", align 1, !dbg !3966
@imx_thermal = internal global %struct.platform_driver { i32 (%struct.platform_device*)* @imx_thermal_probe, i32 (%struct.platform_device*)* @imx_thermal_remove, void (%struct.platform_device*)* null, i32 (%struct.platform_device*, [1 x i32])* null, i32 (%struct.platform_device*)* null, %struct.device_driver { i8* getelementptr inbounds ([12 x i8], [12 x i8]* @.str, i32 0, i32 0), %struct.bus_type* null, %struct.module* null, i8* null, i8 0, i32 0, %struct.of_device_id* getelementptr inbounds ([4 x %struct.of_device_id], [4 x %struct.of_device_id]* @of_imx_thermal_match, i32 0, i32 0), %struct.acpi_device_id* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, void (%struct.device*)* null, i32 (%struct.device*, [1 x i32])* null, i32 (%struct.device*)* null, %struct.attribute_group** null, %struct.dev_pm_ops* @imx_thermal_pm_ops, %struct.driver_private* null }, %struct.platform_device_id* null, i8 0 }, align 4, !dbg !4002
@.str = private unnamed_addr constant [12 x i8] c"imx_thermal\00", align 1
@of_imx_thermal_match = internal constant [4 x %struct.of_device_id] [%struct.of_device_id { [32 x i8] zeroinitializer, [32 x i8] zeroinitializer, [128 x i8] c"fsl,imx6q-tempmon\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", i8* bitcast (%struct.thermal_soc_data* @thermal_imx6q_data to i8*) }, %struct.of_device_id { [32 x i8] zeroinitializer, [32 x i8] zeroinitializer, [128 x i8] c"fsl,imx6sx-tempmon\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", i8* bitcast (%struct.thermal_soc_data* @thermal_imx6sx_data to i8*) }, %struct.of_device_id { [32 x i8] zeroinitializer, [32 x i8] zeroinitializer, [128 x i8] c"fsl,imx7d-tempmon\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", i8* bitcast (%struct.thermal_soc_data* @thermal_imx7d_data to i8*) }, %struct.of_device_id zeroinitializer], align 4, !dbg !3971
@imx_thermal_pm_ops = internal constant %struct.dev_pm_ops { i32 (%struct.device*)* null, void (%struct.device*)* null, i32 (%struct.device*)* @imx_thermal_suspend, i32 (%struct.device*)* @imx_thermal_resume, i32 (%struct.device*)* @imx_thermal_suspend, i32 (%struct.device*)* @imx_thermal_resume, i32 (%struct.device*)* @imx_thermal_suspend, i32 (%struct.device*)* @imx_thermal_resume, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null, i32 (%struct.device*)* null }, align 4, !dbg !4046
@imx7_lpsr_save = internal global [2 x i32] zeroinitializer, align 4, !dbg !4048
@thermal_imx6q_data = internal global %struct.thermal_soc_data { i32 384, i32 1, i32 2, i32 400, i32 65535, i32 0, i32 384, i32 1048320, i32 8, i32 4, i32 0, i32 0, i32 0, i32 384, i32 -1048576, i32 20, i32 0, i32 0, i32 0, i32 1 }, align 4, !dbg !3974
@thermal_imx6sx_data = internal global %struct.thermal_soc_data { i32 384, i32 1, i32 2, i32 400, i32 65535, i32 0, i32 384, i32 1048320, i32 8, i32 4, i32 656, i32 268369920, i32 16, i32 384, i32 -1048576, i32 20, i32 0, i32 0, i32 0, i32 2 }, align 4, !dbg !3998
@thermal_imx7d_data = internal global %struct.thermal_soc_data { i32 784, i32 512, i32 1024, i32 784, i32 -65536, i32 16, i32 784, i32 511, i32 0, i32 2048, i32 784, i32 133955584, i32 18, i32 768, i32 261632, i32 9, i32 768, i32 511, i32 0, i32 3 }, align 4, !dbg !4000
@thermal_notifier = internal global %struct.notifier_block { i32 (%struct.notifier_block*, i32, i8*)* @thermal_notifier_event, %struct.notifier_block* null, i32 0 }, align 4, !dbg !4044
@imx_thermal_data = internal unnamed_addr global %struct.imx_thermal_data* null, align 4, !dbg !4038
@.str.1 = private unnamed_addr constant [12 x i8] c"fsl,tempmon\00", align 1
@.str.2 = private unnamed_addr constant [34 x i8] c"failed to get tempmon regmap: %d\0A\00", align 1
@.str.3 = private unnamed_addr constant [23 x i8] c"no device match found\0A\00", align 1
@.str.4 = private unnamed_addr constant [27 x i8] c"failed to get sensor data\0A\00", align 1
@skip_finish_check = internal unnamed_addr global i1 false, align 4, !dbg !4054
@.str.5 = private unnamed_addr constant [47 x i8] c"failed to register cpufreq cooling device: %d\0A\00", align 1
@.str.6 = private unnamed_addr constant [31 x i8] c"failed to get thermal clk: %d\0A\00", align 1
@.str.7 = private unnamed_addr constant [34 x i8] c"failed to enable thermal clk: %d\0A\00", align 1
@.str.8 = private unnamed_addr constant [13 x i8] c"&data->mutex\00", align 1
@imx_thermal_probe.__key = internal global %struct.lock_class_key zeroinitializer, align 1, !dbg !4004
@.str.9 = private unnamed_addr constant [17 x i8] c"imx_thermal_zone\00", align 1
@imx_tz_ops = internal global %struct.thermal_zone_device_ops { i32 (%struct.thermal_zone_device*, %struct.thermal_cooling_device*)* @imx_bind, i32 (%struct.thermal_zone_device*, %struct.thermal_cooling_device*)* @imx_unbind, i32 (%struct.thermal_zone_device*, i32*)* @imx_get_temp, i32 (%struct.thermal_zone_device*, i32, i32)* null, i32 (%struct.thermal_zone_device*, i32*)* @imx_get_mode, i32 (%struct.thermal_zone_device*, i32)* @imx_set_mode, i32 (%struct.thermal_zone_device*, i32, i32*)* @imx_get_trip_type, i32 (%struct.thermal_zone_device*, i32, i32*)* @imx_get_trip_temp, i32 (%struct.thermal_zone_device*, i32, i32)* @imx_set_trip_temp, i32 (%struct.thermal_zone_device*, i32, i32*)* null, i32 (%struct.thermal_zone_device*, i32, i32)* null, i32 (%struct.thermal_zone_device*, i32*)* @imx_get_crit_temp, i32 (%struct.thermal_zone_device*, i32)* null, i32 (%struct.thermal_zone_device*, i32, i32*)* @imx_get_trend, i32 (%struct.thermal_zone_device*, i32, i32)* null }, align 4, !dbg !4042
@.str.10 = private unnamed_addr constant [43 x i8] c"failed to register thermal zone device %d\0A\00", align 1
@.str.11 = private unnamed_addr constant [61 x i8] c"%s CPU temperature grade - max:%dC critical:%dC passive:%dC\0A\00", align 1
@.str.12 = private unnamed_addr constant [33 x i8] c"failed to request alarm irq: %d\0A\00", align 1
@.str.23 = private unnamed_addr constant [42 x i8] c"unbinding zone %s with cdev %s failed:%d\0A\00", align 1
@.str.22 = private unnamed_addr constant [40 x i8] c"binding zone %s with cdev %s failed:%d\0A\00", align 1
@.str.13 = private unnamed_addr constant [17 x i8] c"fsl,tempmon-data\00", align 1
@.str.14 = private unnamed_addr constant [33 x i8] c"failed to get sensor regmap: %d\0A\00", align 1
@.str.15 = private unnamed_addr constant [32 x i8] c"failed to read sensor data: %d\0A\00", align 1
@.str.16 = private unnamed_addr constant [33 x i8] c"invalid sensor calibration data\0A\00", align 1
@.str.17 = private unnamed_addr constant [31 x i8] c"failed to read temp grade: %d\0A\00", align 1
@switch.table.imx_get_sensor_data = private unnamed_addr constant [4 x i8*] [i8* getelementptr inbounds ([11 x i8], [11 x i8]* @.str.18, i32 0, i32 0), i8* getelementptr inbounds ([20 x i8], [20 x i8]* @.str.19, i32 0, i32 0), i8* getelementptr inbounds ([11 x i8], [11 x i8]* @.str.20, i32 0, i32 0), i8* getelementptr inbounds ([11 x i8], [11 x i8]* @.str.21, i32 0, i32 0)], align 4
@switch.table.imx_get_sensor_data.24 = private unnamed_addr constant [4 x i32] [i32 95000, i32 105000, i32 105000, i32 125000], align 4
@.str.18 = private unnamed_addr constant [11 x i8] c"Commercial\00", align 1
@.str.19 = private unnamed_addr constant [20 x i8] c"Extended Commercial\00", align 1
@.str.20 = private unnamed_addr constant [11 x i8] c"Industrial\00", align 1
@.str.21 = private unnamed_addr constant [11 x i8] c"Automotive\00", align 1
@__this_module = dso_local global %struct.module { i32 0, %struct.list_head zeroinitializer, [60 x i8] c"im_thermal_drv\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", %struct.module_kobject zeroinitializer, %struct.module_attribute* null, i8* null, i8* null, %struct.kobject* null, %struct.kernel_symbol* null, i32* null, i32 0, %struct.mutex zeroinitializer, %struct.kernel_param* null, i32 0, i32 0, %struct.kernel_symbol* null, i32* null, i8 0, %struct.kernel_symbol* null, i32* null, i32 0, i32 0, %struct.exception_table_entry* null, i32 ()* @init_module, [36 x i8] undef, %struct.module_layout zeroinitializer, %struct.module_layout zeroinitializer, %struct.mod_arch_specific zeroinitializer, i32 0, i32 0, %struct.list_head zeroinitializer, %struct.bug_entry* null, %struct.mod_kallsyms* null, %struct.mod_kallsyms zeroinitializer, %struct.module_sect_attrs* null, %struct.module_notes_attrs* null, i8* null, i8* null, i32 0, %struct.list_head zeroinitializer, %struct.list_head zeroinitializer, void ()* @cleanup_module, %union.anon.2 zeroinitializer, [52 x i8] undef }, section ".gnu.linkonce.this_module", align 64, !dbg !4055
@__UNIQUE_ID_alias10 = internal constant [32 x i8] c"alias=of:N*T*Cfsl,imx6q-tempmon\00", section ".modinfo", align 1, !dbg !4081
@__UNIQUE_ID_alias11 = internal constant [34 x i8] c"alias=of:N*T*Cfsl,imx6q-tempmonC*\00", section ".modinfo", align 1, !dbg !4084
@__UNIQUE_ID_alias12 = internal constant [33 x i8] c"alias=of:N*T*Cfsl,imx6sx-tempmon\00", section ".modinfo", align 1, !dbg !4089
@__UNIQUE_ID_alias13 = internal constant [35 x i8] c"alias=of:N*T*Cfsl,imx6sx-tempmonC*\00", section ".modinfo", align 1, !dbg !4094
@__UNIQUE_ID_alias14 = internal constant [32 x i8] c"alias=of:N*T*Cfsl,imx7d-tempmon\00", section ".modinfo", align 1, !dbg !4099
@__UNIQUE_ID_alias15 = internal constant [34 x i8] c"alias=of:N*T*Cfsl,imx7d-tempmonC*\00", section ".modinfo", align 1, !dbg !4101
@__UNIQUE_ID_name9 = internal constant [20 x i8] c"name=im_thermal_drv\00", section ".modinfo", align 1, !dbg !4065
@__UNIQUE_ID_srcversion16 = internal constant [35 x i8] c"srcversion=292D03B3E88ACE57F7F3667\00", section ".modinfo", align 1, !dbg !4103
@__UNIQUE_ID_vermagic8 = internal constant [64 x i8] c"vermagic=4.14.98 SMP preempt mod_unload modversions ARMv7 p2v8 \00", section ".modinfo", align 1, !dbg !4061
@____versions = internal constant [38 x %struct.modversion_info] [%struct.modversion_info { i32 0, [60 x i8] c"clk_unprepare\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"disable_irq\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"msleep\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"clk_enable\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"of_device_get_match_data\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"disable_irq_nosync\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"cpufreq_cpu_get\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"clk_disable\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"mutex_unlock\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"regmap_read\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"__platform_driver_register\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"__aeabi_uidiv\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"dev_err\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"__mutex_init\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"cpufreq_cooling_unregister\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"thermal_zone_device_register\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"mutex_lock\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"cpufreq_cooling_register\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"register_busfreq_notifier\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"__do_div64\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"thermal_zone_bind_cooling_device\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"_dev_info\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"usleep_range\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"syscon_regmap_lookup_by_phandle\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"clk_prepare\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"devm_clk_get\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"cpufreq_cpu_put\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"thermal_zone_unbind_cooling_device\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"enable_irq\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"thermal_zone_device_update\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"__aeabi_unwind_cpp_pr0\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"unregister_busfreq_notifier\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"platform_get_irq\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"platform_driver_unregister\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"devm_kmalloc\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"devm_request_threaded_irq\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"regmap_write\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }, %struct.modversion_info { i32 0, [60 x i8] c"thermal_zone_device_unregister\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }], section "__versions", align 4, !dbg !4068
@__module_depends = internal constant [9 x i8] c"depends=\00", section ".modinfo", align 1, !dbg !4078

@__mod_of__of_imx_thermal_match_device_table = dso_local alias [4 x %struct.of_device_id], [4 x %struct.of_device_id]* @of_imx_thermal_match

; Function Attrs: nounwind uwtable
define dso_local arm_aapcscc i32 @init_module() #0 section ".init.text" !dbg !4617 {
  %1 = call arm_aapcscc i32 @__platform_driver_register(%struct.platform_driver* nonnull @imx_thermal, %struct.module* nonnull @__this_module) #6, !dbg !4618
  ret i32 %1, !dbg !4618
}

declare dso_local arm_aapcscc i32 @__platform_driver_register(%struct.platform_driver*, %struct.module*) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @imx_thermal_probe(%struct.platform_device* %0) #0 !dbg !4006 {
  %2 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.platform_device* %0, metadata !4008, metadata !DIExpression()), !dbg !4619
  %3 = bitcast i32* %2 to i8*, !dbg !4620
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %3) #7, !dbg !4620
  %4 = getelementptr inbounds %struct.platform_device, %struct.platform_device* %0, i32 0, i32 3, !dbg !4621
  call void @llvm.dbg.value(metadata %struct.device* %4, metadata !4622, metadata !DIExpression()) #7, !dbg !4629
  call void @llvm.dbg.value(metadata i32 92, metadata !4627, metadata !DIExpression()) #7, !dbg !4629
  call void @llvm.dbg.value(metadata i32 20971712, metadata !4628, metadata !DIExpression()) #7, !dbg !4629
  %5 = call arm_aapcscc noalias i8* @devm_kmalloc(%struct.device* %4, i32 92, i32 21004480) #6, !dbg !4631
  %6 = bitcast i8* %5 to %struct.imx_thermal_data*, !dbg !4632
  call void @llvm.dbg.value(metadata %struct.imx_thermal_data* %6, metadata !4009, metadata !DIExpression()), !dbg !4619
  %7 = icmp eq i8* %5, null, !dbg !4633
  br i1 %7, label %220, label %8, !dbg !4635

8:                                                ; preds = %1
  store i8* %5, i8** bitcast (%struct.imx_thermal_data** @imx_thermal_data to i8**), align 4, !dbg !4636
  %9 = getelementptr inbounds %struct.platform_device, %struct.platform_device* %0, i32 0, i32 3, i32 23, !dbg !4637
  %10 = load %struct.device_node*, %struct.device_node** %9, align 4, !dbg !4637
  %11 = call arm_aapcscc %struct.regmap* @syscon_regmap_lookup_by_phandle(%struct.device_node* %10, i8* getelementptr inbounds ([12 x i8], [12 x i8]* @.str.1, i32 0, i32 0)) #6, !dbg !4638
  call void @llvm.dbg.value(metadata %struct.regmap* %11, metadata !4034, metadata !DIExpression()), !dbg !4619
  call void @llvm.dbg.value(metadata %struct.regmap* %11, metadata !4639, metadata !DIExpression()), !dbg !4645
  %12 = icmp ugt %struct.regmap* %11, inttoptr (i32 -4096 to %struct.regmap*), !dbg !4648
  br i1 %12, label %13, label %15, !dbg !4649

13:                                               ; preds = %8
  %14 = ptrtoint %struct.regmap* %11 to i32, !dbg !4650
  call void @llvm.dbg.value(metadata i32 %14, metadata !4639, metadata !DIExpression()), !dbg !4645
  call void @llvm.dbg.value(metadata i32 %14, metadata !4655, metadata !DIExpression()), !dbg !4658
  call void @llvm.dbg.value(metadata i32 %14, metadata !4036, metadata !DIExpression()), !dbg !4619
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %4, i8* getelementptr inbounds ([34 x i8], [34 x i8]* @.str.2, i32 0, i32 0), i32 %14) #6, !dbg !4659
  br label %220, !dbg !4660

15:                                               ; preds = %8
  %16 = getelementptr inbounds i8, i8* %5, i32 20, !dbg !4661
  %17 = bitcast i8* %16 to %struct.regmap**, !dbg !4661
  store %struct.regmap* %11, %struct.regmap** %17, align 4, !dbg !4662
  %18 = call arm_aapcscc i8* @of_device_get_match_data(%struct.device* %4) #6, !dbg !4663
  %19 = getelementptr inbounds i8, i8* %5, i32 84, !dbg !4664
  %20 = bitcast i8* %19 to %struct.thermal_soc_data**, !dbg !4664
  %21 = bitcast i8* %19 to i8**, !dbg !4665
  store i8* %18, i8** %21, align 4, !dbg !4665
  %22 = icmp eq i8* %18, null, !dbg !4666
  br i1 %22, label %23, label %24, !dbg !4668

23:                                               ; preds = %15
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %4, i8* getelementptr inbounds ([23 x i8], [23 x i8]* @.str.3, i32 0, i32 0)) #6, !dbg !4669
  br label %220, !dbg !4671

24:                                               ; preds = %15
  %25 = getelementptr inbounds i8, i8* %18, i32 76, !dbg !4672
  %26 = bitcast i8* %25 to i32*, !dbg !4672
  %27 = load i32, i32* %26, align 4, !dbg !4672
  %28 = icmp eq i32 %27, 2, !dbg !4674
  br i1 %28, label %29, label %32, !dbg !4675

29:                                               ; preds = %24
  %30 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %11, i32 360, i32 939524096) #6, !dbg !4676
  %31 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %11, i32 660, i32 4095) #6, !dbg !4678
  br label %32, !dbg !4679

32:                                               ; preds = %29, %24
  %33 = call arm_aapcscc i32 @platform_get_irq(%struct.platform_device* %0, i32 0) #6, !dbg !4680
  %34 = getelementptr inbounds i8, i8* %5, i32 56, !dbg !4681
  %35 = bitcast i8* %34 to i32*, !dbg !4681
  store i32 %33, i32* %35, align 4, !dbg !4682
  %36 = icmp slt i32 %33, 0, !dbg !4683
  br i1 %36, label %220, label %37, !dbg !4685

37:                                               ; preds = %32
  call void @llvm.dbg.value(metadata %struct.platform_device* %0, metadata !4686, metadata !DIExpression()), !dbg !4692
  call void @llvm.dbg.value(metadata i8* %5, metadata !4691, metadata !DIExpression()), !dbg !4692
  call void @llvm.dbg.value(metadata %struct.platform_device* %0, metadata !4694, metadata !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value)), !dbg !4700
  call void @llvm.dbg.value(metadata i8* %5, metadata !4699, metadata !DIExpression()), !dbg !4700
  %38 = getelementptr inbounds %struct.platform_device, %struct.platform_device* %0, i32 0, i32 3, i32 9, !dbg !4702
  store i8* %5, i8** %38, align 4, !dbg !4703
  %39 = call arm_aapcscc i32 @imx_get_sensor_data(%struct.platform_device* %0) #8, !dbg !4704
  call void @llvm.dbg.value(metadata i32 %39, metadata !4036, metadata !DIExpression()), !dbg !4619
  %40 = icmp eq i32 %39, 0, !dbg !4705
  br i1 %40, label %42, label %41, !dbg !4707

41:                                               ; preds = %37
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %4, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @.str.4, i32 0, i32 0)) #6, !dbg !4708
  br label %220, !dbg !4710

42:                                               ; preds = %37
  call void @llvm.dbg.value(metadata i32* %2, metadata !4037, metadata !DIExpression(DW_OP_deref)), !dbg !4619
  %43 = call arm_aapcscc i32 @regmap_read(%struct.regmap* %11, i32 2048, i32* nonnull %2) #6, !dbg !4711
  %44 = load i32, i32* %2, align 4, !dbg !4712
  call void @llvm.dbg.value(metadata i32 %44, metadata !4037, metadata !DIExpression()), !dbg !4619
  %45 = and i32 %44, 255, !dbg !4714
  %46 = icmp eq i32 %45, 16, !dbg !4715
  br i1 %46, label %47, label %48, !dbg !4716

47:                                               ; preds = %42
  store i1 true, i1* @skip_finish_check, align 4, !dbg !4717
  br label %48, !dbg !4718

48:                                               ; preds = %47, %42
  %49 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %20, align 4, !dbg !4719
  %50 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %49, i32 0, i32 0, !dbg !4720
  %51 = load i32, i32* %50, align 4, !dbg !4720
  %52 = add i32 %51, 8, !dbg !4721
  %53 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %49, i32 0, i32 1, !dbg !4722
  %54 = load i32, i32* %53, align 4, !dbg !4722
  %55 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %11, i32 %52, i32 %54) #6, !dbg !4723
  %56 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %20, align 4, !dbg !4724
  %57 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %56, i32 0, i32 0, !dbg !4725
  %58 = load i32, i32* %57, align 4, !dbg !4725
  %59 = add i32 %58, 8, !dbg !4726
  %60 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %56, i32 0, i32 2, !dbg !4727
  %61 = load i32, i32* %60, align 4, !dbg !4727
  %62 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %11, i32 %59, i32 %61) #6, !dbg !4728
  %63 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %20, align 4, !dbg !4729
  %64 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %63, i32 0, i32 3, !dbg !4730
  %65 = load i32, i32* %64, align 4, !dbg !4730
  %66 = add i32 %65, 8, !dbg !4731
  %67 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %63, i32 0, i32 4, !dbg !4732
  %68 = load i32, i32* %67, align 4, !dbg !4732
  %69 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %11, i32 %66, i32 %68) #6, !dbg !4733
  %70 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %20, align 4, !dbg !4734
  %71 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %70, i32 0, i32 19, !dbg !4736
  %72 = load i32, i32* %71, align 4, !dbg !4736
  %73 = icmp eq i32 %72, 3, !dbg !4737
  br i1 %73, label %76, label %74, !dbg !4738

74:                                               ; preds = %48
  %75 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %11, i32 340, i32 8) #6, !dbg !4739
  br label %76, !dbg !4739

76:                                               ; preds = %48, %74
  %77 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %20, align 4, !dbg !4740
  %78 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %77, i32 0, i32 0, !dbg !4741
  %79 = load i32, i32* %78, align 4, !dbg !4741
  %80 = add i32 %79, 4, !dbg !4742
  %81 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %77, i32 0, i32 1, !dbg !4743
  %82 = load i32, i32* %81, align 4, !dbg !4743
  %83 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %11, i32 %80, i32 %82) #6, !dbg !4744
  %84 = call arm_aapcscc %struct.cpufreq_policy* @cpufreq_cpu_get(i32 0) #6, !dbg !4745
  %85 = bitcast i8* %5 to %struct.cpufreq_policy**, !dbg !4746
  store %struct.cpufreq_policy* %84, %struct.cpufreq_policy** %85, align 4, !dbg !4747
  %86 = icmp eq %struct.cpufreq_policy* %84, null, !dbg !4748
  br i1 %86, label %220, label %87, !dbg !4750

87:                                               ; preds = %76
  %88 = call arm_aapcscc %struct.thermal_cooling_device* @cpufreq_cooling_register(%struct.cpufreq_policy* nonnull %84) #6, !dbg !4751
  %89 = getelementptr inbounds i8, i8* %5, i32 8, !dbg !4752
  %90 = bitcast i8* %89 to %struct.thermal_cooling_device**, !dbg !4753
  store %struct.thermal_cooling_device* %88, %struct.thermal_cooling_device** %90, align 4, !dbg !4754
  call void @llvm.dbg.value(metadata %struct.thermal_cooling_device* %88, metadata !4639, metadata !DIExpression()), !dbg !4755
  %91 = icmp ugt %struct.thermal_cooling_device* %88, inttoptr (i32 -4096 to %struct.thermal_cooling_device*), !dbg !4758
  br i1 %91, label %92, label %97, !dbg !4759

92:                                               ; preds = %87
  %93 = bitcast i8* %89 to i32*, !dbg !4760
  %94 = load i32, i32* %93, align 4, !dbg !4760
  call void @llvm.dbg.value(metadata i8* undef, metadata !4655, metadata !DIExpression()), !dbg !4762
  call void @llvm.dbg.value(metadata i32 %94, metadata !4036, metadata !DIExpression()), !dbg !4619
  %95 = icmp eq i32 %94, -517, !dbg !4764
  br i1 %95, label %220, label %96, !dbg !4766

96:                                               ; preds = %92
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %4, i8* getelementptr inbounds ([47 x i8], [47 x i8]* @.str.5, i32 0, i32 0), i32 %94) #6, !dbg !4767
  br label %220, !dbg !4767

97:                                               ; preds = %87
  %98 = call arm_aapcscc %struct.thermal_cooling_device* @devfreq_cooling_register() #6, !dbg !4768
  %99 = getelementptr i8, i8* %5, i32 12, !dbg !4769
  %100 = bitcast i8* %99 to %struct.thermal_cooling_device**, !dbg !4769
  store %struct.thermal_cooling_device* %98, %struct.thermal_cooling_device** %100, align 4, !dbg !4770
  call void @llvm.dbg.value(metadata %struct.thermal_cooling_device* %98, metadata !4639, metadata !DIExpression()), !dbg !4771
  %101 = icmp ugt %struct.thermal_cooling_device* %98, inttoptr (i32 -4096 to %struct.thermal_cooling_device*), !dbg !4774
  br i1 %101, label %102, label %108, !dbg !4775

102:                                              ; preds = %97
  %103 = bitcast i8* %99 to i32*, !dbg !4776
  %104 = load i32, i32* %103, align 4, !dbg !4776
  call void @llvm.dbg.value(metadata i8* undef, metadata !4655, metadata !DIExpression()), !dbg !4778
  call void @llvm.dbg.value(metadata i32 %104, metadata !4036, metadata !DIExpression()), !dbg !4619
  %105 = icmp eq i32 %104, -517, !dbg !4780
  br i1 %105, label %220, label %106, !dbg !4782

106:                                              ; preds = %102
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %4, i8* getelementptr inbounds ([47 x i8], [47 x i8]* @.str.5, i32 0, i32 0), i32 %104) #6, !dbg !4783
  %107 = load %struct.thermal_cooling_device*, %struct.thermal_cooling_device** %90, align 4, !dbg !4785
  call arm_aapcscc void @cpufreq_cooling_unregister(%struct.thermal_cooling_device* %107) #6, !dbg !4786
  br label %220, !dbg !4787

108:                                              ; preds = %97
  %109 = call arm_aapcscc %struct.clk* @devm_clk_get(%struct.device* %4, i8* null) #6, !dbg !4788
  %110 = getelementptr inbounds i8, i8* %5, i32 60, !dbg !4789
  %111 = bitcast i8* %110 to %struct.clk**, !dbg !4789
  store %struct.clk* %109, %struct.clk** %111, align 4, !dbg !4790
  call void @llvm.dbg.value(metadata %struct.clk* %109, metadata !4639, metadata !DIExpression()), !dbg !4791
  %112 = icmp ugt %struct.clk* %109, inttoptr (i32 -4096 to %struct.clk*), !dbg !4794
  br i1 %112, label %113, label %120, !dbg !4795

113:                                              ; preds = %108
  %114 = ptrtoint %struct.clk* %109 to i32, !dbg !4796
  call void @llvm.dbg.value(metadata i32 %114, metadata !4639, metadata !DIExpression()), !dbg !4791
  call void @llvm.dbg.value(metadata i32 %114, metadata !4655, metadata !DIExpression()), !dbg !4799
  call void @llvm.dbg.value(metadata i32 %114, metadata !4036, metadata !DIExpression()), !dbg !4619
  %115 = icmp eq %struct.clk* %109, inttoptr (i32 -517 to %struct.clk*), !dbg !4800
  br i1 %115, label %117, label %116, !dbg !4802

116:                                              ; preds = %113
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %4, i8* getelementptr inbounds ([31 x i8], [31 x i8]* @.str.6, i32 0, i32 0), i32 %114) #6, !dbg !4803
  br label %117, !dbg !4803

117:                                              ; preds = %113, %116
  %118 = load %struct.thermal_cooling_device*, %struct.thermal_cooling_device** %90, align 4, !dbg !4804
  call arm_aapcscc void @cpufreq_cooling_unregister(%struct.thermal_cooling_device* %118) #6, !dbg !4805
  %119 = load %struct.cpufreq_policy*, %struct.cpufreq_policy** %85, align 4, !dbg !4806
  call arm_aapcscc void @cpufreq_cpu_put(%struct.cpufreq_policy* %119) #6, !dbg !4807
  br label %220, !dbg !4808

120:                                              ; preds = %108
  call void @llvm.dbg.value(metadata %struct.clk* %109, metadata !4809, metadata !DIExpression()) #7, !dbg !4813
  %121 = call arm_aapcscc i32 @clk_prepare(%struct.clk* %109) #6, !dbg !4815
  call void @llvm.dbg.value(metadata i32 %121, metadata !4812, metadata !DIExpression()) #7, !dbg !4813
  %122 = icmp eq i32 %121, 0, !dbg !4816
  br i1 %122, label %123, label %127, !dbg !4818

123:                                              ; preds = %120
  %124 = call arm_aapcscc i32 @clk_enable(%struct.clk* %109) #6, !dbg !4819
  call void @llvm.dbg.value(metadata i32 %124, metadata !4812, metadata !DIExpression()) #7, !dbg !4813
  %125 = icmp eq i32 %124, 0, !dbg !4820
  br i1 %125, label %127, label %126, !dbg !4822

126:                                              ; preds = %123
  call arm_aapcscc void @clk_unprepare(%struct.clk* %109) #6, !dbg !4823
  br label %127, !dbg !4823

127:                                              ; preds = %120, %123, %126
  %128 = phi i32 [ %121, %120 ], [ %124, %123 ], [ %124, %126 ], !dbg !4813
  call void @llvm.dbg.value(metadata i32 %128, metadata !4036, metadata !DIExpression()), !dbg !4619
  %129 = icmp eq i32 %128, 0, !dbg !4824
  br i1 %129, label %134, label %130, !dbg !4826

130:                                              ; preds = %127
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %4, i8* getelementptr inbounds ([34 x i8], [34 x i8]* @.str.7, i32 0, i32 0), i32 %128) #6, !dbg !4827
  %131 = load %struct.thermal_cooling_device*, %struct.thermal_cooling_device** %90, align 4, !dbg !4829
  call arm_aapcscc void @cpufreq_cooling_unregister(%struct.thermal_cooling_device* %131) #6, !dbg !4830
  %132 = load %struct.thermal_cooling_device*, %struct.thermal_cooling_device** %100, align 4, !dbg !4831
  call arm_aapcscc void @devfreq_cooling_unregister(%struct.thermal_cooling_device* %132) #6, !dbg !4832
  %133 = load %struct.cpufreq_policy*, %struct.cpufreq_policy** %85, align 4, !dbg !4833
  call arm_aapcscc void @cpufreq_cpu_put(%struct.cpufreq_policy* %133) #6, !dbg !4834
  br label %220, !dbg !4835

134:                                              ; preds = %127
  %135 = getelementptr inbounds i8, i8* %5, i32 64, !dbg !4836
  %136 = bitcast i8* %135 to %struct.mutex*, !dbg !4836
  call arm_aapcscc void @__mutex_init(%struct.mutex* %136, i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.8, i32 0, i32 0), %struct.lock_class_key* nonnull @imx_thermal_probe.__key) #6, !dbg !4836
  %137 = call arm_aapcscc %struct.thermal_zone_device* @thermal_zone_device_register(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str.9, i32 0, i32 0), i32 2, i32 3, i8* nonnull %5, %struct.thermal_zone_device_ops* nonnull @imx_tz_ops, %struct.thermal_zone_params* null, i32 1000, i32 2000) #6, !dbg !4838
  %138 = getelementptr inbounds i8, i8* %5, i32 4, !dbg !4839
  %139 = bitcast i8* %138 to %struct.thermal_zone_device**, !dbg !4839
  store %struct.thermal_zone_device* %137, %struct.thermal_zone_device** %139, align 4, !dbg !4840
  call void @llvm.dbg.value(metadata %struct.thermal_zone_device* %137, metadata !4639, metadata !DIExpression()), !dbg !4841
  %140 = icmp ugt %struct.thermal_zone_device* %137, inttoptr (i32 -4096 to %struct.thermal_zone_device*), !dbg !4844
  br i1 %140, label %141, label %148, !dbg !4845

141:                                              ; preds = %134
  %142 = bitcast i8* %138 to i32*, !dbg !4846
  %143 = load i32, i32* %142, align 4, !dbg !4846
  call void @llvm.dbg.value(metadata i8* undef, metadata !4655, metadata !DIExpression()), !dbg !4848
  call void @llvm.dbg.value(metadata i32 %143, metadata !4036, metadata !DIExpression()), !dbg !4619
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %4, i8* getelementptr inbounds ([43 x i8], [43 x i8]* @.str.10, i32 0, i32 0), i32 %143) #6, !dbg !4850
  %144 = load %struct.clk*, %struct.clk** %111, align 4, !dbg !4851
  call void @llvm.dbg.value(metadata %struct.clk* %144, metadata !4852, metadata !DIExpression()) #7, !dbg !4855
  call arm_aapcscc void @clk_disable(%struct.clk* %144) #6, !dbg !4857
  call arm_aapcscc void @clk_unprepare(%struct.clk* %144) #6, !dbg !4858
  %145 = load %struct.thermal_cooling_device*, %struct.thermal_cooling_device** %90, align 4, !dbg !4859
  call arm_aapcscc void @cpufreq_cooling_unregister(%struct.thermal_cooling_device* %145) #6, !dbg !4860
  %146 = load %struct.thermal_cooling_device*, %struct.thermal_cooling_device** %100, align 4, !dbg !4861
  call arm_aapcscc void @devfreq_cooling_unregister(%struct.thermal_cooling_device* %146) #6, !dbg !4862
  %147 = load %struct.cpufreq_policy*, %struct.cpufreq_policy** %85, align 4, !dbg !4863
  call arm_aapcscc void @cpufreq_cpu_put(%struct.cpufreq_policy* %147) #6, !dbg !4864
  br label %220, !dbg !4865

148:                                              ; preds = %134
  %149 = getelementptr inbounds i8, i8* %5, i32 88, !dbg !4866
  %150 = bitcast i8* %149 to i8**, !dbg !4866
  %151 = load i8*, i8** %150, align 4, !dbg !4866
  %152 = getelementptr inbounds i8, i8* %5, i32 40, !dbg !4866
  %153 = bitcast i8* %152 to i32*, !dbg !4866
  %154 = load i32, i32* %153, align 4, !dbg !4866
  %155 = sdiv i32 %154, 1000, !dbg !4866
  %156 = getelementptr inbounds i8, i8* %5, i32 36, !dbg !4866
  %157 = bitcast i8* %156 to i32*, !dbg !4866
  %158 = load i32, i32* %157, align 4, !dbg !4866
  %159 = sdiv i32 %158, 1000, !dbg !4866
  %160 = getelementptr inbounds i8, i8* %5, i32 32, !dbg !4866
  %161 = bitcast i8* %160 to i32*, !dbg !4866
  %162 = load i32, i32* %161, align 4, !dbg !4866
  %163 = sdiv i32 %162, 1000, !dbg !4866
  call arm_aapcscc void (%struct.device*, i8*, ...) @_dev_info(%struct.device* %4, i8* getelementptr inbounds ([61 x i8], [61 x i8]* @.str.11, i32 0, i32 0), i8* %151, i32 %155, i32 %159, i32 %163) #6, !dbg !4866
  %164 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %20, align 4, !dbg !4867
  %165 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %164, i32 0, i32 3, !dbg !4868
  %166 = load i32, i32* %165, align 4, !dbg !4868
  %167 = add i32 %166, 8, !dbg !4869
  %168 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %164, i32 0, i32 4, !dbg !4870
  %169 = load i32, i32* %168, align 4, !dbg !4870
  %170 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %11, i32 %167, i32 %169) #6, !dbg !4871
  call void @llvm.dbg.value(metadata i32 3277, metadata !4035, metadata !DIExpression()), !dbg !4619
  %171 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %20, align 4, !dbg !4872
  %172 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %171, i32 0, i32 3, !dbg !4873
  %173 = load i32, i32* %172, align 4, !dbg !4873
  %174 = add i32 %173, 4, !dbg !4874
  %175 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %171, i32 0, i32 5, !dbg !4875
  %176 = load i32, i32* %175, align 4, !dbg !4875
  %177 = shl i32 3277, %176, !dbg !4876
  %178 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %11, i32 %174, i32 %177) #6, !dbg !4877
  %179 = load i32, i32* %161, align 4, !dbg !4878
  call arm_aapcscc void @imx_set_alarm_temp(%struct.imx_thermal_data* nonnull %6, i32 %179) #8, !dbg !4879
  %180 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %20, align 4, !dbg !4880
  %181 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %180, i32 0, i32 19, !dbg !4882
  %182 = load i32, i32* %181, align 4, !dbg !4882
  %183 = icmp eq i32 %182, 2, !dbg !4883
  br i1 %183, label %184, label %186, !dbg !4884

184:                                              ; preds = %148
  %185 = load i32, i32* %157, align 4, !dbg !4885
  call arm_aapcscc void @imx_set_panic_temp(%struct.imx_thermal_data* nonnull %6, i32 %185) #8, !dbg !4886
  br label %186, !dbg !4886

186:                                              ; preds = %184, %148
  %187 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %20, align 4, !dbg !4887
  %188 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %187, i32 0, i32 0, !dbg !4888
  %189 = load i32, i32* %188, align 4, !dbg !4888
  %190 = add i32 %189, 8, !dbg !4889
  %191 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %187, i32 0, i32 1, !dbg !4890
  %192 = load i32, i32* %191, align 4, !dbg !4890
  %193 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %11, i32 %190, i32 %192) #6, !dbg !4891
  %194 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %20, align 4, !dbg !4892
  %195 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %194, i32 0, i32 0, !dbg !4893
  %196 = load i32, i32* %195, align 4, !dbg !4893
  %197 = add i32 %196, 4, !dbg !4894
  %198 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %194, i32 0, i32 2, !dbg !4895
  %199 = load i32, i32* %198, align 4, !dbg !4895
  %200 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %11, i32 %197, i32 %199) #6, !dbg !4896
  %201 = getelementptr inbounds i8, i8* %5, i32 52, !dbg !4897
  store i8 1, i8* %201, align 4, !dbg !4898
  %202 = getelementptr inbounds i8, i8* %5, i32 16, !dbg !4899
  %203 = bitcast i8* %202 to i32*, !dbg !4899
  store i32 1, i32* %203, align 4, !dbg !4900
  %204 = load i32, i32* %35, align 4, !dbg !4901
  %205 = call arm_aapcscc i32 @devm_request_threaded_irq(%struct.device* %4, i32 %204, i32 (i32, i8*)* nonnull @imx_thermal_alarm_irq, i32 (i32, i8*)* nonnull @imx_thermal_alarm_irq_thread, i32 0, i8* getelementptr inbounds ([12 x i8], [12 x i8]* @.str, i32 0, i32 0), i8* nonnull %5) #6, !dbg !4902
  call void @llvm.dbg.value(metadata i32 %205, metadata !4036, metadata !DIExpression()), !dbg !4619
  %206 = icmp slt i32 %205, 0, !dbg !4903
  br i1 %206, label %207, label %213, !dbg !4905

207:                                              ; preds = %186
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %4, i8* getelementptr inbounds ([33 x i8], [33 x i8]* @.str.12, i32 0, i32 0), i32 %205) #6, !dbg !4906
  %208 = load %struct.clk*, %struct.clk** %111, align 4, !dbg !4908
  call void @llvm.dbg.value(metadata %struct.clk* %208, metadata !4852, metadata !DIExpression()) #7, !dbg !4909
  call arm_aapcscc void @clk_disable(%struct.clk* %208) #6, !dbg !4911
  call arm_aapcscc void @clk_unprepare(%struct.clk* %208) #6, !dbg !4912
  %209 = load %struct.thermal_zone_device*, %struct.thermal_zone_device** %139, align 4, !dbg !4913
  call arm_aapcscc void @thermal_zone_device_unregister(%struct.thermal_zone_device* %209) #6, !dbg !4914
  %210 = load %struct.thermal_cooling_device*, %struct.thermal_cooling_device** %90, align 4, !dbg !4915
  call arm_aapcscc void @cpufreq_cooling_unregister(%struct.thermal_cooling_device* %210) #6, !dbg !4916
  %211 = load %struct.thermal_cooling_device*, %struct.thermal_cooling_device** %100, align 4, !dbg !4917
  call arm_aapcscc void @devfreq_cooling_unregister(%struct.thermal_cooling_device* %211) #6, !dbg !4918
  %212 = load %struct.cpufreq_policy*, %struct.cpufreq_policy** %85, align 4, !dbg !4919
  call arm_aapcscc void @cpufreq_cpu_put(%struct.cpufreq_policy* %212) #6, !dbg !4920
  br label %220, !dbg !4921

213:                                              ; preds = %186
  %214 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %20, align 4, !dbg !4922
  %215 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %214, i32 0, i32 19, !dbg !4924
  %216 = load i32, i32* %215, align 4, !dbg !4924
  %217 = icmp eq i32 %216, 3, !dbg !4925
  br i1 %217, label %220, label %218, !dbg !4926

218:                                              ; preds = %213
  %219 = call arm_aapcscc i32 @register_busfreq_notifier(%struct.notifier_block* nonnull @thermal_notifier) #6, !dbg !4927
  br label %220, !dbg !4927

220:                                              ; preds = %218, %213, %106, %102, %96, %92, %76, %32, %1, %207, %141, %130, %117, %41, %23, %13
  %221 = phi i32 [ %14, %13 ], [ %39, %41 ], [ %114, %117 ], [ %128, %130 ], [ %143, %141 ], [ %205, %207 ], [ -19, %23 ], [ -12, %1 ], [ %33, %32 ], [ -517, %76 ], [ %94, %92 ], [ %94, %96 ], [ %104, %102 ], [ %104, %106 ], [ 0, %213 ], [ 0, %218 ], !dbg !4619
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %3) #7, !dbg !4928
  ret i32 %221, !dbg !4928
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @imx_thermal_remove(%struct.platform_device* nocapture readonly %0) #0 !dbg !4929 {
  call void @llvm.dbg.value(metadata %struct.platform_device* %0, metadata !4931, metadata !DIExpression()), !dbg !4934
  call void @llvm.dbg.value(metadata %struct.platform_device* %0, metadata !4935, metadata !DIExpression()), !dbg !4942
  call void @llvm.dbg.value(metadata %struct.platform_device* %0, metadata !4944, metadata !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value)), !dbg !4949
  %2 = getelementptr inbounds %struct.platform_device, %struct.platform_device* %0, i32 0, i32 3, i32 9, !dbg !4951
  %3 = load i8*, i8** %2, align 4, !dbg !4951
  call void @llvm.dbg.value(metadata i8* %3, metadata !4932, metadata !DIExpression()), !dbg !4934
  %4 = getelementptr inbounds i8, i8* %3, i32 20, !dbg !4952
  %5 = bitcast i8* %4 to %struct.regmap**, !dbg !4952
  %6 = load %struct.regmap*, %struct.regmap** %5, align 4, !dbg !4952
  call void @llvm.dbg.value(metadata %struct.regmap* %6, metadata !4933, metadata !DIExpression()), !dbg !4934
  %7 = getelementptr inbounds i8, i8* %3, i32 84, !dbg !4953
  %8 = bitcast i8* %7 to %struct.thermal_soc_data**, !dbg !4953
  %9 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %8, align 4, !dbg !4953
  %10 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %9, i32 0, i32 0, !dbg !4954
  %11 = load i32, i32* %10, align 4, !dbg !4954
  %12 = add i32 %11, 4, !dbg !4955
  %13 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %9, i32 0, i32 1, !dbg !4956
  %14 = load i32, i32* %13, align 4, !dbg !4956
  %15 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %6, i32 %12, i32 %14) #6, !dbg !4957
  %16 = getelementptr inbounds i8, i8* %3, i32 60, !dbg !4958
  %17 = bitcast i8* %16 to i8**, !dbg !4958
  %18 = load i8*, i8** %17, align 4, !dbg !4958
  call void @llvm.dbg.value(metadata i8* %18, metadata !4639, metadata !DIExpression()), !dbg !4960
  %19 = icmp ugt i8* %18, inttoptr (i32 -4096 to i8*), !dbg !4962
  br i1 %19, label %23, label %20, !dbg !4963

20:                                               ; preds = %1
  %21 = bitcast i8* %16 to %struct.clk**, !dbg !4958
  %22 = load %struct.clk*, %struct.clk** %21, align 4, !dbg !4964
  call void @llvm.dbg.value(metadata %struct.clk* %22, metadata !4852, metadata !DIExpression()) #7, !dbg !4965
  call arm_aapcscc void @clk_disable(%struct.clk* %22) #6, !dbg !4967
  call arm_aapcscc void @clk_unprepare(%struct.clk* %22) #6, !dbg !4968
  br label %23, !dbg !4969

23:                                               ; preds = %20, %1
  %24 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %8, align 4, !dbg !4970
  %25 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %24, i32 0, i32 19, !dbg !4972
  %26 = load i32, i32* %25, align 4, !dbg !4972
  %27 = icmp eq i32 %26, 3, !dbg !4973
  br i1 %27, label %30, label %28, !dbg !4974

28:                                               ; preds = %23
  %29 = call arm_aapcscc i32 @unregister_busfreq_notifier(%struct.notifier_block* nonnull @thermal_notifier) #6, !dbg !4975
  br label %30, !dbg !4975

30:                                               ; preds = %23, %28
  %31 = getelementptr inbounds i8, i8* %3, i32 4, !dbg !4976
  %32 = bitcast i8* %31 to %struct.thermal_zone_device**, !dbg !4976
  %33 = load %struct.thermal_zone_device*, %struct.thermal_zone_device** %32, align 4, !dbg !4976
  call arm_aapcscc void @thermal_zone_device_unregister(%struct.thermal_zone_device* %33) #6, !dbg !4977
  %34 = getelementptr inbounds i8, i8* %3, i32 8, !dbg !4978
  %35 = bitcast i8* %34 to %struct.thermal_cooling_device**, !dbg !4979
  %36 = load %struct.thermal_cooling_device*, %struct.thermal_cooling_device** %35, align 4, !dbg !4979
  call arm_aapcscc void @cpufreq_cooling_unregister(%struct.thermal_cooling_device* %36) #6, !dbg !4980
  %37 = getelementptr i8, i8* %3, i32 12, !dbg !4981
  %38 = bitcast i8* %37 to %struct.thermal_cooling_device**, !dbg !4981
  %39 = load %struct.thermal_cooling_device*, %struct.thermal_cooling_device** %38, align 4, !dbg !4981
  call arm_aapcscc void @devfreq_cooling_unregister(%struct.thermal_cooling_device* %39) #6, !dbg !4982
  %40 = bitcast i8* %3 to %struct.cpufreq_policy**, !dbg !4983
  %41 = load %struct.cpufreq_policy*, %struct.cpufreq_policy** %40, align 4, !dbg !4983
  call arm_aapcscc void @cpufreq_cpu_put(%struct.cpufreq_policy* %41) #6, !dbg !4984
  ret i32 0, !dbg !4985
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @imx_thermal_suspend(%struct.device* nocapture readonly %0) #0 !dbg !4986 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !4988, metadata !DIExpression()), !dbg !4991
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !4944, metadata !DIExpression()), !dbg !4992
  %2 = getelementptr inbounds %struct.device, %struct.device* %0, i32 0, i32 9, !dbg !4994
  %3 = load i8*, i8** %2, align 4, !dbg !4994
  call void @llvm.dbg.value(metadata i8* %3, metadata !4989, metadata !DIExpression()), !dbg !4991
  %4 = getelementptr inbounds i8, i8* %3, i32 20, !dbg !4995
  %5 = bitcast i8* %4 to %struct.regmap**, !dbg !4995
  %6 = load %struct.regmap*, %struct.regmap** %5, align 4, !dbg !4995
  call void @llvm.dbg.value(metadata %struct.regmap* %6, metadata !4990, metadata !DIExpression()), !dbg !4991
  %7 = getelementptr inbounds i8, i8* %3, i32 84, !dbg !4996
  %8 = bitcast i8* %7 to %struct.thermal_soc_data**, !dbg !4996
  %9 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %8, align 4, !dbg !4996
  %10 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %9, i32 0, i32 0, !dbg !4997
  %11 = load i32, i32* %10, align 4, !dbg !4997
  %12 = add i32 %11, 8, !dbg !4998
  %13 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %9, i32 0, i32 2, !dbg !4999
  %14 = load i32, i32* %13, align 4, !dbg !4999
  %15 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %6, i32 %12, i32 %14) #6, !dbg !5000
  %16 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %8, align 4, !dbg !5001
  %17 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %16, i32 0, i32 0, !dbg !5002
  %18 = load i32, i32* %17, align 4, !dbg !5002
  %19 = add i32 %18, 4, !dbg !5003
  %20 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %16, i32 0, i32 1, !dbg !5004
  %21 = load i32, i32* %20, align 4, !dbg !5004
  %22 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %6, i32 %19, i32 %21) #6, !dbg !5005
  %23 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %8, align 4, !dbg !5006
  %24 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %23, i32 0, i32 19, !dbg !5008
  %25 = load i32, i32* %24, align 4, !dbg !5008
  %26 = icmp eq i32 %25, 3, !dbg !5009
  br i1 %26, label %27, label %35, !dbg !5010

27:                                               ; preds = %1
  %28 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %23, i32 0, i32 0, !dbg !5011
  %29 = load i32, i32* %28, align 4, !dbg !5011
  %30 = call arm_aapcscc i32 @regmap_read(%struct.regmap* %6, i32 %29, i32* getelementptr inbounds ([2 x i32], [2 x i32]* @imx7_lpsr_save, i32 0, i32 0)) #6, !dbg !5013
  %31 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %8, align 4, !dbg !5014
  %32 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %31, i32 0, i32 13, !dbg !5015
  %33 = load i32, i32* %32, align 4, !dbg !5015
  %34 = call arm_aapcscc i32 @regmap_read(%struct.regmap* %6, i32 %33, i32* getelementptr inbounds ([2 x i32], [2 x i32]* @imx7_lpsr_save, i32 0, i32 1)) #6, !dbg !5016
  br label %35, !dbg !5017

35:                                               ; preds = %27, %1
  %36 = getelementptr inbounds i8, i8* %3, i32 16, !dbg !5018
  %37 = bitcast i8* %36 to i32*, !dbg !5018
  store i32 0, i32* %37, align 4, !dbg !5019
  %38 = getelementptr inbounds i8, i8* %3, i32 60, !dbg !5020
  %39 = bitcast i8* %38 to %struct.clk**, !dbg !5020
  %40 = load %struct.clk*, %struct.clk** %39, align 4, !dbg !5020
  call void @llvm.dbg.value(metadata %struct.clk* %40, metadata !4852, metadata !DIExpression()) #7, !dbg !5021
  call arm_aapcscc void @clk_disable(%struct.clk* %40) #6, !dbg !5023
  call arm_aapcscc void @clk_unprepare(%struct.clk* %40) #6, !dbg !5024
  ret i32 0, !dbg !5025
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @imx_thermal_resume(%struct.device* nocapture readonly %0) #0 !dbg !5026 {
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !5028, metadata !DIExpression()), !dbg !5032
  call void @llvm.dbg.value(metadata %struct.device* %0, metadata !4944, metadata !DIExpression()), !dbg !5033
  %2 = getelementptr inbounds %struct.device, %struct.device* %0, i32 0, i32 9, !dbg !5035
  %3 = load i8*, i8** %2, align 4, !dbg !5035
  call void @llvm.dbg.value(metadata i8* %3, metadata !5029, metadata !DIExpression()), !dbg !5032
  %4 = getelementptr inbounds i8, i8* %3, i32 20, !dbg !5036
  %5 = bitcast i8* %4 to %struct.regmap**, !dbg !5036
  %6 = load %struct.regmap*, %struct.regmap** %5, align 4, !dbg !5036
  call void @llvm.dbg.value(metadata %struct.regmap* %6, metadata !5030, metadata !DIExpression()), !dbg !5032
  %7 = getelementptr inbounds i8, i8* %3, i32 60, !dbg !5037
  %8 = bitcast i8* %7 to %struct.clk**, !dbg !5037
  %9 = load %struct.clk*, %struct.clk** %8, align 4, !dbg !5037
  call void @llvm.dbg.value(metadata %struct.clk* %9, metadata !4809, metadata !DIExpression()) #7, !dbg !5038
  %10 = call arm_aapcscc i32 @clk_prepare(%struct.clk* %9) #6, !dbg !5040
  call void @llvm.dbg.value(metadata i32 %10, metadata !4812, metadata !DIExpression()) #7, !dbg !5038
  %11 = icmp eq i32 %10, 0, !dbg !5041
  br i1 %11, label %12, label %16, !dbg !5042

12:                                               ; preds = %1
  %13 = call arm_aapcscc i32 @clk_enable(%struct.clk* %9) #6, !dbg !5043
  call void @llvm.dbg.value(metadata i32 %13, metadata !4812, metadata !DIExpression()) #7, !dbg !5038
  %14 = icmp eq i32 %13, 0, !dbg !5044
  br i1 %14, label %16, label %15, !dbg !5045

15:                                               ; preds = %12
  call arm_aapcscc void @clk_unprepare(%struct.clk* %9) #6, !dbg !5046
  br label %16, !dbg !5046

16:                                               ; preds = %1, %12, %15
  %17 = phi i32 [ %10, %1 ], [ %13, %12 ], [ %13, %15 ], !dbg !5038
  call void @llvm.dbg.value(metadata i32 %17, metadata !5031, metadata !DIExpression()), !dbg !5032
  %18 = icmp eq i32 %17, 0, !dbg !5047
  br i1 %18, label %19, label %53, !dbg !5049

19:                                               ; preds = %16
  %20 = getelementptr inbounds i8, i8* %3, i32 84, !dbg !5050
  %21 = bitcast i8* %20 to %struct.thermal_soc_data**, !dbg !5050
  %22 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %21, align 4, !dbg !5050
  %23 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %22, i32 0, i32 19, !dbg !5052
  %24 = load i32, i32* %23, align 4, !dbg !5052
  %25 = icmp eq i32 %24, 3, !dbg !5053
  br i1 %25, label %26, label %36, !dbg !5054

26:                                               ; preds = %19
  %27 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %22, i32 0, i32 0, !dbg !5055
  %28 = load i32, i32* %27, align 4, !dbg !5055
  %29 = load i32, i32* getelementptr inbounds ([2 x i32], [2 x i32]* @imx7_lpsr_save, i32 0, i32 0), align 4, !dbg !5057
  %30 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %6, i32 %28, i32 %29) #6, !dbg !5058
  %31 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %21, align 4, !dbg !5059
  %32 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %31, i32 0, i32 13, !dbg !5060
  %33 = load i32, i32* %32, align 4, !dbg !5060
  %34 = load i32, i32* getelementptr inbounds ([2 x i32], [2 x i32]* @imx7_lpsr_save, i32 0, i32 1), align 4, !dbg !5061
  %35 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %6, i32 %33, i32 %34) #6, !dbg !5062
  br label %36, !dbg !5063

36:                                               ; preds = %26, %19
  %37 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %21, align 4, !dbg !5064
  %38 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %37, i32 0, i32 0, !dbg !5065
  %39 = load i32, i32* %38, align 4, !dbg !5065
  %40 = add i32 %39, 8, !dbg !5066
  %41 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %37, i32 0, i32 1, !dbg !5067
  %42 = load i32, i32* %41, align 4, !dbg !5067
  %43 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %6, i32 %40, i32 %42) #6, !dbg !5068
  %44 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %21, align 4, !dbg !5069
  %45 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %44, i32 0, i32 0, !dbg !5070
  %46 = load i32, i32* %45, align 4, !dbg !5070
  %47 = add i32 %46, 4, !dbg !5071
  %48 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %44, i32 0, i32 2, !dbg !5072
  %49 = load i32, i32* %48, align 4, !dbg !5072
  %50 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %6, i32 %47, i32 %49) #6, !dbg !5073
  %51 = getelementptr inbounds i8, i8* %3, i32 16, !dbg !5074
  %52 = bitcast i8* %51 to i32*, !dbg !5074
  store i32 1, i32* %52, align 4, !dbg !5075
  br label %53, !dbg !5076

53:                                               ; preds = %16, %36
  %54 = phi i32 [ 0, %36 ], [ %17, %16 ], !dbg !5032
  ret i32 %54, !dbg !5077
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #2

declare !dbg !3899 dso_local arm_aapcscc i32 @clk_prepare(%struct.clk*) local_unnamed_addr #1

declare !dbg !3902 dso_local arm_aapcscc i32 @clk_enable(%struct.clk*) local_unnamed_addr #1

declare !dbg !3903 dso_local arm_aapcscc void @clk_unprepare(%struct.clk*) local_unnamed_addr #1

declare !dbg !3526 dso_local arm_aapcscc i32 @regmap_write(%struct.regmap*, i32, i32) local_unnamed_addr #1

declare !dbg !3573 dso_local arm_aapcscc i32 @regmap_read(%struct.regmap*, i32, i32*) local_unnamed_addr #1

declare !dbg !3929 dso_local arm_aapcscc void @clk_disable(%struct.clk*) local_unnamed_addr #1

declare !dbg !3931 dso_local arm_aapcscc i32 @unregister_busfreq_notifier(%struct.notifier_block*) local_unnamed_addr #1

declare !dbg !3878 dso_local arm_aapcscc void @thermal_zone_device_unregister(%struct.thermal_zone_device*) local_unnamed_addr #1

declare !dbg !3859 dso_local arm_aapcscc void @cpufreq_cooling_unregister(%struct.thermal_cooling_device*) local_unnamed_addr #1

declare !dbg !3866 dso_local arm_aapcscc void @devfreq_cooling_unregister(%struct.thermal_cooling_device*) local_unnamed_addr #1

declare !dbg !3865 dso_local arm_aapcscc void @cpufreq_cpu_put(%struct.cpufreq_policy*) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @thermal_notifier_event(%struct.notifier_block* nocapture readnone %0, i32 %1, i8* nocapture readnone %2) #0 !dbg !5078 {
  call void @llvm.dbg.value(metadata %struct.notifier_block* %0, metadata !5080, metadata !DIExpression()), !dbg !5085
  call void @llvm.dbg.value(metadata i32 %1, metadata !5081, metadata !DIExpression()), !dbg !5085
  call void @llvm.dbg.value(metadata i8* %2, metadata !5082, metadata !DIExpression()), !dbg !5085
  %4 = load %struct.imx_thermal_data*, %struct.imx_thermal_data** @imx_thermal_data, align 4, !dbg !5086
  %5 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %4, i32 0, i32 16, !dbg !5087
  %6 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %5, align 4, !dbg !5087
  call void @llvm.dbg.value(metadata %struct.thermal_soc_data* %6, metadata !5083, metadata !DIExpression()), !dbg !5085
  %7 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %4, i32 0, i32 4, !dbg !5088
  %8 = load %struct.regmap*, %struct.regmap** %7, align 4, !dbg !5088
  call void @llvm.dbg.value(metadata %struct.regmap* %8, metadata !5084, metadata !DIExpression()), !dbg !5085
  %9 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %4, i32 0, i32 15, !dbg !5089
  call arm_aapcscc void @mutex_lock(%struct.mutex* %9) #6, !dbg !5090
  switch i32 %1, label %55 [
    i32 0, label %10
    i32 1, label %29
  ], !dbg !5091

10:                                               ; preds = %3
  %11 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %6, i32 0, i32 0, !dbg !5092
  %12 = load i32, i32* %11, align 4, !dbg !5092
  %13 = add i32 %12, 8, !dbg !5094
  %14 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %6, i32 0, i32 2, !dbg !5095
  %15 = load i32, i32* %14, align 4, !dbg !5095
  %16 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %8, i32 %13, i32 %15) #6, !dbg !5096
  %17 = load i32, i32* %11, align 4, !dbg !5097
  %18 = add i32 %17, 4, !dbg !5098
  %19 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %6, i32 0, i32 1, !dbg !5099
  %20 = load i32, i32* %19, align 4, !dbg !5099
  %21 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %8, i32 %18, i32 %20) #6, !dbg !5100
  %22 = load %struct.imx_thermal_data*, %struct.imx_thermal_data** @imx_thermal_data, align 4, !dbg !5101
  %23 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %22, i32 0, i32 3, !dbg !5102
  store i32 0, i32* %23, align 4, !dbg !5103
  %24 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %22, i32 0, i32 13, !dbg !5104
  %25 = load i32, i32* %24, align 4, !dbg !5104
  call arm_aapcscc void @disable_irq(i32 %25) #6, !dbg !5105
  %26 = load %struct.imx_thermal_data*, %struct.imx_thermal_data** @imx_thermal_data, align 4, !dbg !5106
  %27 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %26, i32 0, i32 14, !dbg !5107
  %28 = load %struct.clk*, %struct.clk** %27, align 4, !dbg !5107
  call void @llvm.dbg.value(metadata %struct.clk* %28, metadata !4852, metadata !DIExpression()) #7, !dbg !5108
  call arm_aapcscc void @clk_disable(%struct.clk* %28) #6, !dbg !5110
  call arm_aapcscc void @clk_unprepare(%struct.clk* %28) #6, !dbg !5111
  br label %55, !dbg !5112

29:                                               ; preds = %3
  %30 = load %struct.imx_thermal_data*, %struct.imx_thermal_data** @imx_thermal_data, align 4, !dbg !5113
  %31 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %30, i32 0, i32 14, !dbg !5114
  %32 = load %struct.clk*, %struct.clk** %31, align 4, !dbg !5114
  call void @llvm.dbg.value(metadata %struct.clk* %32, metadata !4809, metadata !DIExpression()) #7, !dbg !5115
  %33 = call arm_aapcscc i32 @clk_prepare(%struct.clk* %32) #6, !dbg !5117
  call void @llvm.dbg.value(metadata i32 %33, metadata !4812, metadata !DIExpression()) #7, !dbg !5115
  %34 = icmp eq i32 %33, 0, !dbg !5118
  br i1 %34, label %35, label %39, !dbg !5119

35:                                               ; preds = %29
  %36 = call arm_aapcscc i32 @clk_enable(%struct.clk* %32) #6, !dbg !5120
  call void @llvm.dbg.value(metadata i32 %36, metadata !4812, metadata !DIExpression()) #7, !dbg !5115
  %37 = icmp eq i32 %36, 0, !dbg !5121
  br i1 %37, label %39, label %38, !dbg !5122

38:                                               ; preds = %35
  call arm_aapcscc void @clk_unprepare(%struct.clk* %32) #6, !dbg !5123
  br label %39, !dbg !5123

39:                                               ; preds = %29, %35, %38
  %40 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %6, i32 0, i32 0, !dbg !5124
  %41 = load i32, i32* %40, align 4, !dbg !5124
  %42 = add i32 %41, 8, !dbg !5125
  %43 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %6, i32 0, i32 1, !dbg !5126
  %44 = load i32, i32* %43, align 4, !dbg !5126
  %45 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %8, i32 %42, i32 %44) #6, !dbg !5127
  %46 = load i32, i32* %40, align 4, !dbg !5128
  %47 = add i32 %46, 4, !dbg !5129
  %48 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %6, i32 0, i32 2, !dbg !5130
  %49 = load i32, i32* %48, align 4, !dbg !5130
  %50 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %8, i32 %47, i32 %49) #6, !dbg !5131
  %51 = load %struct.imx_thermal_data*, %struct.imx_thermal_data** @imx_thermal_data, align 4, !dbg !5132
  %52 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %51, i32 0, i32 3, !dbg !5133
  store i32 1, i32* %52, align 4, !dbg !5134
  %53 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %51, i32 0, i32 13, !dbg !5135
  %54 = load i32, i32* %53, align 4, !dbg !5135
  call arm_aapcscc void @enable_irq(i32 %54) #6, !dbg !5136
  br label %55, !dbg !5137

55:                                               ; preds = %3, %39, %10
  %56 = load %struct.imx_thermal_data*, %struct.imx_thermal_data** @imx_thermal_data, align 4, !dbg !5138
  %57 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %56, i32 0, i32 15, !dbg !5139
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %57) #6, !dbg !5140
  ret i32 1, !dbg !5141
}

declare !dbg !3912 dso_local arm_aapcscc void @mutex_lock(%struct.mutex*) local_unnamed_addr #1

declare !dbg !3925 dso_local arm_aapcscc void @disable_irq(i32) local_unnamed_addr #1

declare !dbg !3924 dso_local arm_aapcscc void @enable_irq(i32) local_unnamed_addr #1

declare !dbg !3923 dso_local arm_aapcscc void @mutex_unlock(%struct.mutex*) local_unnamed_addr #1

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #3

declare !dbg !3894 dso_local arm_aapcscc noalias i8* @devm_kmalloc(%struct.device*, i32, i32) local_unnamed_addr #1

declare !dbg !145 dso_local arm_aapcscc %struct.regmap* @syscon_regmap_lookup_by_phandle(%struct.device_node*, i8*) local_unnamed_addr #1

declare !dbg !3138 dso_local arm_aapcscc void @dev_err(%struct.device*, i8*, ...) local_unnamed_addr #1

declare !dbg !3522 dso_local arm_aapcscc i8* @of_device_get_match_data(%struct.device*) local_unnamed_addr #1

declare !dbg !3530 dso_local arm_aapcscc i32 @platform_get_irq(%struct.platform_device*, i32) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @imx_get_sensor_data(%struct.platform_device* %0) unnamed_addr #0 !dbg !5142 {
  %2 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.platform_device* %0, metadata !5144, metadata !DIExpression()), !dbg !5149
  call void @llvm.dbg.value(metadata %struct.platform_device* %0, metadata !4935, metadata !DIExpression()), !dbg !5150
  call void @llvm.dbg.value(metadata %struct.platform_device* %0, metadata !4944, metadata !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value)), !dbg !5152
  %3 = getelementptr inbounds %struct.platform_device, %struct.platform_device* %0, i32 0, i32 3, i32 9, !dbg !5154
  %4 = load i8*, i8** %3, align 4, !dbg !5154
  call void @llvm.dbg.value(metadata i8* %4, metadata !5145, metadata !DIExpression()), !dbg !5149
  %5 = bitcast i32* %2 to i8*, !dbg !5155
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %5) #7, !dbg !5155
  %6 = getelementptr inbounds %struct.platform_device, %struct.platform_device* %0, i32 0, i32 3, !dbg !5156
  %7 = getelementptr inbounds %struct.platform_device, %struct.platform_device* %0, i32 0, i32 3, i32 23, !dbg !5157
  %8 = load %struct.device_node*, %struct.device_node** %7, align 4, !dbg !5157
  %9 = call arm_aapcscc %struct.regmap* @syscon_regmap_lookup_by_phandle(%struct.device_node* %8, i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str.13, i32 0, i32 0)) #6, !dbg !5158
  call void @llvm.dbg.value(metadata %struct.regmap* %9, metadata !5146, metadata !DIExpression()), !dbg !5149
  call void @llvm.dbg.value(metadata %struct.regmap* %9, metadata !4639, metadata !DIExpression()), !dbg !5159
  %10 = icmp ugt %struct.regmap* %9, inttoptr (i32 -4096 to %struct.regmap*), !dbg !5162
  br i1 %10, label %11, label %13, !dbg !5163

11:                                               ; preds = %1
  %12 = ptrtoint %struct.regmap* %9 to i32, !dbg !5164
  call void @llvm.dbg.value(metadata i32 %12, metadata !4639, metadata !DIExpression()), !dbg !5159
  call void @llvm.dbg.value(metadata i32 %12, metadata !4655, metadata !DIExpression()), !dbg !5167
  call void @llvm.dbg.value(metadata i32 %12, metadata !5147, metadata !DIExpression()), !dbg !5149
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %6, i8* getelementptr inbounds ([33 x i8], [33 x i8]* @.str.14, i32 0, i32 0), i32 %12) #6, !dbg !5168
  br label %86, !dbg !5169

13:                                               ; preds = %1
  %14 = getelementptr inbounds i8, i8* %4, i32 84, !dbg !5170
  %15 = bitcast i8* %14 to %struct.thermal_soc_data**, !dbg !5170
  %16 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %15, align 4, !dbg !5170
  %17 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %16, i32 0, i32 19, !dbg !5172
  %18 = load i32, i32* %17, align 4, !dbg !5172
  %19 = icmp eq i32 %18, 3, !dbg !5173
  call void @llvm.dbg.value(metadata i32* %2, metadata !5148, metadata !DIExpression(DW_OP_deref)), !dbg !5149
  %20 = select i1 %19, i32 1264, i32 1248, !dbg !5174
  %21 = call arm_aapcscc i32 @regmap_read(%struct.regmap* %9, i32 %20, i32* nonnull %2) #6, !dbg !5175
  call void @llvm.dbg.value(metadata i32 %21, metadata !5147, metadata !DIExpression()), !dbg !5149
  %22 = icmp eq i32 %21, 0, !dbg !5176
  br i1 %22, label %24, label %23, !dbg !5178

23:                                               ; preds = %13
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %6, i8* getelementptr inbounds ([32 x i8], [32 x i8]* @.str.15, i32 0, i32 0), i32 %21) #6, !dbg !5179
  br label %86, !dbg !5181

24:                                               ; preds = %13
  %25 = load i32, i32* %2, align 4, !dbg !5182
  call void @llvm.dbg.value(metadata i32 %25, metadata !5148, metadata !DIExpression()), !dbg !5149
  %26 = add i32 %25, 1, !dbg !5184
  %27 = icmp ult i32 %26, 2, !dbg !5184
  br i1 %27, label %28, label %29, !dbg !5184

28:                                               ; preds = %24
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %6, i8* getelementptr inbounds ([33 x i8], [33 x i8]* @.str.16, i32 0, i32 0)) #6, !dbg !5185
  br label %86, !dbg !5187

29:                                               ; preds = %24
  %30 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %15, align 4, !dbg !5188
  %31 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %30, i32 0, i32 19, !dbg !5190
  %32 = load i32, i32* %31, align 4, !dbg !5190
  %33 = icmp eq i32 %32, 3, !dbg !5191
  br i1 %33, label %34, label %37, !dbg !5192

34:                                               ; preds = %29
  call void @llvm.dbg.value(metadata i8* %4, metadata !5193, metadata !DIExpression()), !dbg !5199
  call void @llvm.dbg.value(metadata i32 %25, metadata !5198, metadata !DIExpression()), !dbg !5199
  %35 = lshr i32 %25, 9, !dbg !5201
  %36 = and i32 %35, 511, !dbg !5202
  br label %56, !dbg !5203

37:                                               ; preds = %29
  call void @llvm.dbg.value(metadata i8* %4, metadata !5204, metadata !DIExpression()) #7, !dbg !5253
  call void @llvm.dbg.value(metadata i32 %25, metadata !5207, metadata !DIExpression()) #7, !dbg !5253
  %38 = lshr i32 %25, 20, !dbg !5255
  call void @llvm.dbg.value(metadata i32 %38, metadata !5210, metadata !DIExpression()) #7, !dbg !5253
  call void @llvm.dbg.value(metadata i32 %25, metadata !5211, metadata !DIExpression(DW_OP_constu, 1048320, DW_OP_and, DW_OP_constu, 8, DW_OP_shr, DW_OP_stack_value)) #7, !dbg !5253
  call void @llvm.dbg.value(metadata i32 %25, metadata !5209, metadata !DIExpression(DW_OP_constu, 255, DW_OP_and, DW_OP_stack_value)) #7, !dbg !5253
  call void @llvm.dbg.value(metadata i32 25, metadata !5208, metadata !DIExpression()) #7, !dbg !5253
  call void @llvm.dbg.value(metadata i64 10000000000, metadata !5212, metadata !DIExpression()) #7, !dbg !5253
  %39 = mul nuw nsw i32 %38, 15423, !dbg !5256
  %40 = add nsw i32 %39, -4148468, !dbg !5256
  call void @llvm.dbg.value(metadata i32 %40, metadata !5213, metadata !DIExpression()) #7, !dbg !5257
  call void @llvm.dbg.value(metadata i32 %40, metadata !5258, metadata !DIExpression()) #7, !dbg !5264
  call void @llvm.dbg.value(metadata i32 %40, metadata !5266, metadata !DIExpression()) #7, !dbg !5277
  call void @llvm.dbg.value(metadata i32 %40, metadata !5273, metadata !DIExpression()) #7, !dbg !5277
  call void @llvm.dbg.value(metadata i64 10000000000, metadata !5274, metadata !DIExpression()) #7, !dbg !5277
  %41 = call { i32, i64 } asm ".ifnc $0,r1; .ifnc $0r1,fpr11; .ifnc $0r1,r11fp; .ifnc $0r1,ipr12; .ifnc $0r1,r12ip; .err; .endif; .endif; .endif; .endif; .endif\0A\09.ifnc $1,r2; .ifnc $1r2,fpr11; .ifnc $1r2,r11fp; .ifnc $1r2,ipr12; .ifnc $1r2,r12ip; .err; .endif; .endif; .endif; .endif; .endif\0A\09.ifnc $2,r0; .ifnc $2r0,fpr11; .ifnc $2r0,r11fp; .ifnc $2r0,ipr12; .ifnc $2r0,r12ip; .err; .endif; .endif; .endif; .endif; .endif\0A\09.ifnc $3,r4; .ifnc $3r4,fpr11; .ifnc $3r4,r11fp; .ifnc $3r4,ipr12; .ifnc $3r4,r12ip; .err; .endif; .endif; .endif; .endif; .endif\0A\09bl\09__do_div64", "={r1},={r2},{r0},{r4},~{r12},~{lr},~{cc}"(i64 10000000000, i32 %40) #9, !dbg !5280, !srcloc !5281
  %42 = extractvalue { i32, i64 } %41, 1, !dbg !5280
  call void @llvm.dbg.value(metadata i32 undef, metadata !5276, metadata !DIExpression()) #7, !dbg !5277
  call void @llvm.dbg.value(metadata i64 %42, metadata !5275, metadata !DIExpression()) #7, !dbg !5277
  call void @llvm.dbg.value(metadata i32 undef, metadata !5215, metadata !DIExpression()) #7, !dbg !5257
  %43 = trunc i64 %42 to i32
  call void @llvm.dbg.value(metadata i64 undef, metadata !5212, metadata !DIExpression()) #7, !dbg !5253
  %44 = getelementptr inbounds i8, i8* %4, i32 24, !dbg !5282
  %45 = bitcast i8* %44 to i32*, !dbg !5282
  store i32 %43, i32* %45, align 4, !dbg !5283
  call void @llvm.dbg.value(metadata i32 1000, metadata !5233, metadata !DIExpression()) #7, !dbg !5284
  call void @llvm.dbg.value(metadata i32 1000, metadata !5258, metadata !DIExpression()) #7, !dbg !5285
  call void @llvm.dbg.value(metadata i64 3580661, metadata !5212, metadata !DIExpression()) #7, !dbg !5253
  call void @llvm.dbg.value(metadata i64 3580661, metadata !5240, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value)) #7, !dbg !5287
  call void @llvm.dbg.value(metadata i64 -617, metadata !5243, metadata !DIExpression()) #7, !dbg !5288
  call void @llvm.dbg.value(metadata i64 4294967296, metadata !5244, metadata !DIExpression()) #7, !dbg !5288
  call void @llvm.dbg.value(metadata i64 18446744073709551, metadata !5241, metadata !DIExpression()) #7, !dbg !5288
  call void @llvm.dbg.value(metadata i32 1, metadata !5248, metadata !DIExpression()) #7, !dbg !5288
  call void @llvm.dbg.value(metadata i32 512, metadata !5247, metadata !DIExpression()) #7, !dbg !5288
  call void @llvm.dbg.value(metadata i64 3580661, metadata !5246, metadata !DIExpression()) #7, !dbg !5288
  call void @llvm.dbg.value(metadata i64 -9002011107970261189, metadata !5245, metadata !DIExpression()) #7, !dbg !5288
  call void @llvm.dbg.value(metadata i64 -9002011107970261189, metadata !5289, metadata !DIExpression()) #7, !dbg !5298
  call void @llvm.dbg.value(metadata i64 3580661, metadata !5294, metadata !DIExpression()) #7, !dbg !5298
  call void @llvm.dbg.value(metadata i1 true, metadata !5295, metadata !DIExpression()) #7, !dbg !5298
  call void @llvm.dbg.value(metadata i32 0, metadata !5297, metadata !DIExpression()) #7, !dbg !5298
  %46 = call { i64, i32 } asm "umull\09${0:Q}, ${0:R}, ${2:Q}, ${3:Q}\0A\09cmn\09${0:Q}, ${2:Q}\0A\09adcs\09${0:R}, ${0:R}, ${2:R}\0A\09adc\09${0:Q}, $1, #0", "=&r,=&{r12},r,r,1,~{cc}"(i64 -9002011107970261189, i64 3580661, i32 0) #9, !dbg !5300, !srcloc !5304
  %47 = extractvalue { i64, i32 } %46, 0, !dbg !5300
  %48 = extractvalue { i64, i32 } %46, 1, !dbg !5300
  call void @llvm.dbg.value(metadata i32 %48, metadata !5297, metadata !DIExpression()) #7, !dbg !5298
  call void @llvm.dbg.value(metadata i64 %47, metadata !5296, metadata !DIExpression()) #7, !dbg !5298
  %49 = call { i64, i32 } asm "umlal\09${0:R}, ${0:Q}, ${2:R}, ${3:Q}\0A\09umlal\09${0:R}, $1, ${2:Q}, ${3:R}\0A\09mov\09${0:R}, #0\0A\09adds\09${0:Q}, $1, ${0:Q}\0A\09adc\09${0:R}, ${0:R}, #0\0A\09umlal\09${0:Q}, ${0:R}, ${2:R}, ${3:R}", "=&r,=&{r12},r,r,0,1,~{cc}"(i64 -9002011107970261189, i64 3580661, i64 %47, i32 %48) #9, !dbg !5305, !srcloc !5308
  %50 = extractvalue { i64, i32 } %49, 0, !dbg !5305
  call void @llvm.dbg.value(metadata i32 undef, metadata !5297, metadata !DIExpression()) #7, !dbg !5298
  call void @llvm.dbg.value(metadata i64 %50, metadata !5296, metadata !DIExpression()) #7, !dbg !5298
  call void @llvm.dbg.value(metadata i64 %50, metadata !5241, metadata !DIExpression(DW_OP_constu, 9, DW_OP_shr, DW_OP_stack_value)) #7, !dbg !5288
  call void @llvm.dbg.value(metadata i64 %50, metadata !5212, metadata !DIExpression(DW_OP_constu, 9, DW_OP_shr, DW_OP_stack_value)) #7, !dbg !5253
  call void @llvm.dbg.value(metadata i64 %50, metadata !5236, metadata !DIExpression(DW_OP_constu, 9, DW_OP_shr, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value)) #7, !dbg !5287
  call void @llvm.dbg.value(metadata i32 undef, metadata !5235, metadata !DIExpression()) #7, !dbg !5284
  %51 = lshr i64 %50, 9, !dbg !5309
  %52 = mul i32 %38, %43, !dbg !5310
  %53 = add i32 %52, 25000, !dbg !5311
  call void @llvm.dbg.value(metadata i64 %51, metadata !5212, metadata !DIExpression()) #7, !dbg !5253
  %54 = trunc i64 %51 to i32, !dbg !5312
  %55 = add i32 %53, %54, !dbg !5312
  br label %56

56:                                               ; preds = %37, %34
  %57 = phi i32 [ 28, %37 ], [ 24, %34 ]
  %58 = phi i32 [ %55, %37 ], [ %36, %34 ]
  %59 = getelementptr inbounds i8, i8* %4, i32 %57, !dbg !5313
  %60 = bitcast i8* %59 to i32*, !dbg !5313
  store i32 %58, i32* %60, align 4, !dbg !5313
  %61 = load i32, i32* %31, align 4, !dbg !5314
  %62 = icmp eq i32 %61, 3, !dbg !5316
  call void @llvm.dbg.value(metadata i32* %2, metadata !5148, metadata !DIExpression(DW_OP_deref)), !dbg !5149
  %63 = select i1 %62, i32 1088, i32 1152, !dbg !5317
  %64 = call arm_aapcscc i32 @regmap_read(%struct.regmap* %9, i32 %63, i32* nonnull %2) #6, !dbg !5318
  call void @llvm.dbg.value(metadata i32 %64, metadata !5147, metadata !DIExpression()), !dbg !5149
  %65 = icmp eq i32 %64, 0, !dbg !5319
  br i1 %65, label %67, label %66, !dbg !5321

66:                                               ; preds = %56
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %6, i8* getelementptr inbounds ([31 x i8], [31 x i8]* @.str.17, i32 0, i32 0), i32 %64) #6, !dbg !5322
  br label %86, !dbg !5324

67:                                               ; preds = %56
  %68 = load i32, i32* %2, align 4, !dbg !5325
  call void @llvm.dbg.value(metadata i32 %68, metadata !5148, metadata !DIExpression()), !dbg !5149
  %69 = lshr i32 %68, 6, !dbg !5326
  %70 = and i32 %69, 3, !dbg !5327
  %71 = getelementptr inbounds [4 x i8*], [4 x i8*]* @switch.table.imx_get_sensor_data, i32 0, i32 %70, !dbg !5328
  %72 = bitcast i8** %71 to i32*, !dbg !5328
  %73 = load i32, i32* %72, align 4, !dbg !5328
  %74 = getelementptr inbounds [4 x i32], [4 x i32]* @switch.table.imx_get_sensor_data.24, i32 0, i32 %70, !dbg !5328
  %75 = load i32, i32* %74, align 4, !dbg !5328
  %76 = getelementptr inbounds i8, i8* %4, i32 88, !dbg !5329
  %77 = bitcast i8* %76 to i32*, !dbg !5329
  store i32 %73, i32* %77, align 4, !dbg !5329
  %78 = getelementptr inbounds i8, i8* %4, i32 40, !dbg !5329
  %79 = bitcast i8* %78 to i32*, !dbg !5329
  store i32 %75, i32* %79, align 4, !dbg !5329
  %80 = add i32 %75, -5000, !dbg !5331
  %81 = getelementptr inbounds i8, i8* %4, i32 36, !dbg !5332
  %82 = bitcast i8* %81 to i32*, !dbg !5332
  store i32 %80, i32* %82, align 4, !dbg !5333
  %83 = add i32 %75, -10000, !dbg !5334
  %84 = getelementptr inbounds i8, i8* %4, i32 32, !dbg !5335
  %85 = bitcast i8* %84 to i32*, !dbg !5335
  store i32 %83, i32* %85, align 4, !dbg !5336
  br label %86, !dbg !5337

86:                                               ; preds = %67, %66, %28, %23, %11
  %87 = phi i32 [ %12, %11 ], [ %21, %23 ], [ -22, %28 ], [ %64, %66 ], [ 0, %67 ], !dbg !5149
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %5) #7, !dbg !5338
  ret i32 %87, !dbg !5338
}

declare !dbg !3576 dso_local arm_aapcscc %struct.cpufreq_policy* @cpufreq_cpu_get(i32) local_unnamed_addr #1

declare !dbg !3665 dso_local arm_aapcscc %struct.thermal_cooling_device* @cpufreq_cooling_register(%struct.cpufreq_policy*) local_unnamed_addr #1

declare !dbg !3855 dso_local arm_aapcscc %struct.thermal_cooling_device* @devfreq_cooling_register() local_unnamed_addr #1

declare !dbg !3862 dso_local arm_aapcscc %struct.clk* @devm_clk_get(%struct.device*, i8*) local_unnamed_addr #1

declare dso_local arm_aapcscc void @__mutex_init(%struct.mutex*, i8*, %struct.lock_class_key*) local_unnamed_addr #1

declare !dbg !3867 dso_local arm_aapcscc %struct.thermal_zone_device* @thermal_zone_device_register(i8*, i32, i32, i8*, %struct.thermal_zone_device_ops*, %struct.thermal_zone_params*, i32, i32) local_unnamed_addr #1

declare !dbg !3870 dso_local arm_aapcscc void @_dev_info(%struct.device*, i8*, ...) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc void @imx_set_alarm_temp(%struct.imx_thermal_data* nocapture %0, i32 %1) unnamed_addr #0 !dbg !5339 {
  call void @llvm.dbg.value(metadata %struct.imx_thermal_data* %0, metadata !5343, metadata !DIExpression()), !dbg !5348
  call void @llvm.dbg.value(metadata i32 %1, metadata !5344, metadata !DIExpression()), !dbg !5348
  %3 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %0, i32 0, i32 16, !dbg !5349
  %4 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %3, align 4, !dbg !5349
  call void @llvm.dbg.value(metadata %struct.thermal_soc_data* %4, metadata !5345, metadata !DIExpression()), !dbg !5348
  %5 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %0, i32 0, i32 4, !dbg !5350
  %6 = load %struct.regmap*, %struct.regmap** %5, align 4, !dbg !5350
  call void @llvm.dbg.value(metadata %struct.regmap* %6, metadata !5346, metadata !DIExpression()), !dbg !5348
  %7 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %0, i32 0, i32 10, !dbg !5351
  store i32 %1, i32* %7, align 4, !dbg !5352
  %8 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %4, i32 0, i32 19, !dbg !5353
  %9 = load i32, i32* %8, align 4, !dbg !5353
  %10 = icmp eq i32 %9, 3, !dbg !5355
  br i1 %10, label %11, label %17, !dbg !5356

11:                                               ; preds = %2
  %12 = sdiv i32 %1, 1000, !dbg !5357
  %13 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %0, i32 0, i32 5, !dbg !5358
  %14 = load i32, i32* %13, align 4, !dbg !5358
  %15 = add nsw i32 %12, -25, !dbg !5359
  %16 = add i32 %15, %14, !dbg !5360
  call void @llvm.dbg.value(metadata i32 %16, metadata !5347, metadata !DIExpression()), !dbg !5348
  br label %24, !dbg !5361

17:                                               ; preds = %2
  %18 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %0, i32 0, i32 6, !dbg !5362
  %19 = load i32, i32* %18, align 4, !dbg !5362
  %20 = sub i32 %19, %1, !dbg !5363
  %21 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %0, i32 0, i32 5, !dbg !5364
  %22 = load i32, i32* %21, align 4, !dbg !5364
  %23 = udiv i32 %20, %22, !dbg !5365
  call void @llvm.dbg.value(metadata i32 %23, metadata !5347, metadata !DIExpression()), !dbg !5348
  br label %24

24:                                               ; preds = %17, %11
  %25 = phi i32 [ %16, %11 ], [ %23, %17 ], !dbg !5366
  call void @llvm.dbg.value(metadata i32 %25, metadata !5347, metadata !DIExpression()), !dbg !5348
  %26 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %4, i32 0, i32 13, !dbg !5367
  %27 = load i32, i32* %26, align 4, !dbg !5367
  %28 = add i32 %27, 8, !dbg !5368
  %29 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %4, i32 0, i32 14, !dbg !5369
  %30 = load i32, i32* %29, align 4, !dbg !5369
  %31 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %6, i32 %28, i32 %30) #6, !dbg !5370
  %32 = load i32, i32* %26, align 4, !dbg !5371
  %33 = add i32 %32, 4, !dbg !5372
  %34 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %4, i32 0, i32 15, !dbg !5373
  %35 = load i32, i32* %34, align 4, !dbg !5373
  %36 = shl i32 %25, %35, !dbg !5374
  %37 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %6, i32 %33, i32 %36) #6, !dbg !5375
  ret void, !dbg !5376
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc void @imx_set_panic_temp(%struct.imx_thermal_data* nocapture readonly %0, i32 %1) unnamed_addr #0 !dbg !5377 {
  call void @llvm.dbg.value(metadata %struct.imx_thermal_data* %0, metadata !5379, metadata !DIExpression()), !dbg !5384
  call void @llvm.dbg.value(metadata i32 %1, metadata !5380, metadata !DIExpression()), !dbg !5384
  %3 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %0, i32 0, i32 16, !dbg !5385
  %4 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %3, align 4, !dbg !5385
  call void @llvm.dbg.value(metadata %struct.thermal_soc_data* %4, metadata !5381, metadata !DIExpression()), !dbg !5384
  %5 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %0, i32 0, i32 4, !dbg !5386
  %6 = load %struct.regmap*, %struct.regmap** %5, align 4, !dbg !5386
  call void @llvm.dbg.value(metadata %struct.regmap* %6, metadata !5382, metadata !DIExpression()), !dbg !5384
  %7 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %4, i32 0, i32 19, !dbg !5387
  %8 = load i32, i32* %7, align 4, !dbg !5387
  %9 = icmp eq i32 %8, 3, !dbg !5389
  br i1 %9, label %10, label %16, !dbg !5390

10:                                               ; preds = %2
  %11 = sdiv i32 %1, 1000, !dbg !5391
  %12 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %0, i32 0, i32 5, !dbg !5392
  %13 = load i32, i32* %12, align 4, !dbg !5392
  %14 = add nsw i32 %11, -25, !dbg !5393
  %15 = add i32 %14, %13, !dbg !5394
  call void @llvm.dbg.value(metadata i32 %15, metadata !5383, metadata !DIExpression()), !dbg !5384
  br label %23, !dbg !5395

16:                                               ; preds = %2
  %17 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %0, i32 0, i32 6, !dbg !5396
  %18 = load i32, i32* %17, align 4, !dbg !5396
  %19 = sub i32 %18, %1, !dbg !5397
  %20 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %0, i32 0, i32 5, !dbg !5398
  %21 = load i32, i32* %20, align 4, !dbg !5398
  %22 = udiv i32 %19, %21, !dbg !5399
  call void @llvm.dbg.value(metadata i32 %22, metadata !5383, metadata !DIExpression()), !dbg !5384
  br label %23

23:                                               ; preds = %16, %10
  %24 = phi i32 [ %15, %10 ], [ %22, %16 ], !dbg !5400
  call void @llvm.dbg.value(metadata i32 %24, metadata !5383, metadata !DIExpression()), !dbg !5384
  %25 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %4, i32 0, i32 10, !dbg !5401
  %26 = load i32, i32* %25, align 4, !dbg !5401
  %27 = add i32 %26, 8, !dbg !5402
  %28 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %4, i32 0, i32 11, !dbg !5403
  %29 = load i32, i32* %28, align 4, !dbg !5403
  %30 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %6, i32 %27, i32 %29) #6, !dbg !5404
  %31 = load i32, i32* %25, align 4, !dbg !5405
  %32 = add i32 %31, 4, !dbg !5406
  %33 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %4, i32 0, i32 12, !dbg !5407
  %34 = load i32, i32* %33, align 4, !dbg !5407
  %35 = shl i32 %24, %34, !dbg !5408
  %36 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %6, i32 %32, i32 %35) #6, !dbg !5409
  ret void, !dbg !5410
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @imx_thermal_alarm_irq(i32 %0, i8* nocapture %1) #0 !dbg !5411 {
  call void @llvm.dbg.value(metadata i32 %0, metadata !5416, metadata !DIExpression()), !dbg !5419
  call void @llvm.dbg.value(metadata i8* %1, metadata !5417, metadata !DIExpression()), !dbg !5419
  call void @llvm.dbg.value(metadata i8* %1, metadata !5418, metadata !DIExpression()), !dbg !5419
  call arm_aapcscc void @disable_irq_nosync(i32 %0) #6, !dbg !5420
  %3 = getelementptr inbounds i8, i8* %1, i32 52, !dbg !5421
  store i8 0, i8* %3, align 4, !dbg !5422
  ret i32 2, !dbg !5423
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @imx_thermal_alarm_irq_thread(i32 %0, i8* nocapture readonly %1) #0 !dbg !5424 {
  call void @llvm.dbg.value(metadata i32 %0, metadata !5426, metadata !DIExpression()), !dbg !5429
  call void @llvm.dbg.value(metadata i8* %1, metadata !5427, metadata !DIExpression()), !dbg !5429
  call void @llvm.dbg.value(metadata i8* %1, metadata !5428, metadata !DIExpression()), !dbg !5429
  %3 = getelementptr inbounds i8, i8* %1, i32 4, !dbg !5430
  %4 = bitcast i8* %3 to %struct.thermal_zone_device**, !dbg !5430
  %5 = load %struct.thermal_zone_device*, %struct.thermal_zone_device** %4, align 4, !dbg !5430
  call arm_aapcscc void @thermal_zone_device_update(%struct.thermal_zone_device* %5, i32 0) #6, !dbg !5431
  ret i32 1, !dbg !5432
}

declare !dbg !3871 dso_local arm_aapcscc i32 @devm_request_threaded_irq(%struct.device*, i32, i32 (i32, i8*)*, i32 (i32, i8*)*, i32, i8*, i8*) local_unnamed_addr #1

declare !dbg !3879 dso_local arm_aapcscc i32 @register_busfreq_notifier(%struct.notifier_block*) local_unnamed_addr #1

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #3

declare !dbg !3926 dso_local arm_aapcscc void @thermal_zone_device_update(%struct.thermal_zone_device*, i32) local_unnamed_addr #1

declare !dbg !3930 dso_local arm_aapcscc void @disable_irq_nosync(i32) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @imx_bind(%struct.thermal_zone_device* %0, %struct.thermal_cooling_device* %1) #0 !dbg !5433 {
  call void @llvm.dbg.value(metadata %struct.thermal_zone_device* %0, metadata !5435, metadata !DIExpression()), !dbg !5438
  call void @llvm.dbg.value(metadata %struct.thermal_cooling_device* %1, metadata !5436, metadata !DIExpression()), !dbg !5438
  %3 = call arm_aapcscc i32 @thermal_zone_bind_cooling_device(%struct.thermal_zone_device* %0, i32 0, %struct.thermal_cooling_device* %1, i32 -1, i32 -1, i32 0) #6, !dbg !5439
  call void @llvm.dbg.value(metadata i32 %3, metadata !5437, metadata !DIExpression()), !dbg !5438
  %4 = icmp eq i32 %3, 0, !dbg !5440
  br i1 %4, label %9, label %5, !dbg !5442

5:                                                ; preds = %2
  %6 = getelementptr inbounds %struct.thermal_zone_device, %struct.thermal_zone_device* %0, i32 0, i32 2, !dbg !5443
  %7 = getelementptr inbounds %struct.thermal_zone_device, %struct.thermal_zone_device* %0, i32 0, i32 1, i32 0, !dbg !5445
  %8 = getelementptr inbounds %struct.thermal_cooling_device, %struct.thermal_cooling_device* %1, i32 0, i32 1, i32 0, !dbg !5446
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %6, i8* getelementptr inbounds ([40 x i8], [40 x i8]* @.str.22, i32 0, i32 0), i8* %7, i8* %8, i32 %3) #6, !dbg !5447
  br label %9, !dbg !5448

9:                                                ; preds = %2, %5
  %10 = phi i32 [ %3, %5 ], [ 0, %2 ], !dbg !5438
  ret i32 %10, !dbg !5449
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @imx_unbind(%struct.thermal_zone_device* %0, %struct.thermal_cooling_device* %1) #0 !dbg !5450 {
  call void @llvm.dbg.value(metadata %struct.thermal_zone_device* %0, metadata !5452, metadata !DIExpression()), !dbg !5455
  call void @llvm.dbg.value(metadata %struct.thermal_cooling_device* %1, metadata !5453, metadata !DIExpression()), !dbg !5455
  %3 = call arm_aapcscc i32 @thermal_zone_unbind_cooling_device(%struct.thermal_zone_device* %0, i32 0, %struct.thermal_cooling_device* %1) #6, !dbg !5456
  call void @llvm.dbg.value(metadata i32 %3, metadata !5454, metadata !DIExpression()), !dbg !5455
  %4 = icmp eq i32 %3, 0, !dbg !5457
  br i1 %4, label %9, label %5, !dbg !5459

5:                                                ; preds = %2
  %6 = getelementptr inbounds %struct.thermal_zone_device, %struct.thermal_zone_device* %0, i32 0, i32 2, !dbg !5460
  %7 = getelementptr inbounds %struct.thermal_zone_device, %struct.thermal_zone_device* %0, i32 0, i32 1, i32 0, !dbg !5462
  %8 = getelementptr inbounds %struct.thermal_cooling_device, %struct.thermal_cooling_device* %1, i32 0, i32 1, i32 0, !dbg !5463
  call arm_aapcscc void (%struct.device*, i8*, ...) @dev_err(%struct.device* %6, i8* getelementptr inbounds ([42 x i8], [42 x i8]* @.str.23, i32 0, i32 0), i8* %7, i8* %8, i32 %3) #6, !dbg !5464
  br label %9, !dbg !5465

9:                                                ; preds = %2, %5
  %10 = phi i32 [ %3, %5 ], [ 0, %2 ], !dbg !5455
  ret i32 %10, !dbg !5466
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @imx_get_temp(%struct.thermal_zone_device* nocapture readonly %0, i32* nocapture %1) #0 !dbg !5467 {
  %3 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.thermal_zone_device* %0, metadata !5469, metadata !DIExpression()), !dbg !5477
  call void @llvm.dbg.value(metadata i32* %1, metadata !5470, metadata !DIExpression()), !dbg !5477
  %4 = getelementptr inbounds %struct.thermal_zone_device, %struct.thermal_zone_device* %0, i32 0, i32 7, !dbg !5478
  %5 = bitcast i8** %4 to %struct.imx_thermal_data**, !dbg !5478
  %6 = load %struct.imx_thermal_data*, %struct.imx_thermal_data** %5, align 8, !dbg !5478
  call void @llvm.dbg.value(metadata %struct.imx_thermal_data* %6, metadata !5471, metadata !DIExpression()), !dbg !5477
  %7 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 16, !dbg !5479
  %8 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %7, align 4, !dbg !5479
  call void @llvm.dbg.value(metadata %struct.thermal_soc_data* %8, metadata !5472, metadata !DIExpression()), !dbg !5477
  %9 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 4, !dbg !5480
  %10 = load %struct.regmap*, %struct.regmap** %9, align 4, !dbg !5480
  call void @llvm.dbg.value(metadata %struct.regmap* %10, metadata !5473, metadata !DIExpression()), !dbg !5477
  %11 = bitcast i32* %3 to i8*, !dbg !5481
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %11) #7, !dbg !5481
  %12 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 15, !dbg !5482
  call arm_aapcscc void @mutex_lock(%struct.mutex* %12) #6, !dbg !5483
  %13 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 3, !dbg !5484
  %14 = load i32, i32* %13, align 4, !dbg !5484
  %15 = icmp eq i32 %14, 1, !dbg !5486
  br i1 %15, label %16, label %25, !dbg !5487

16:                                               ; preds = %2
  %17 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %8, i32 0, i32 6, !dbg !5488
  %18 = load i32, i32* %17, align 4, !dbg !5488
  call void @llvm.dbg.value(metadata i32* %3, metadata !5476, metadata !DIExpression(DW_OP_deref)), !dbg !5477
  %19 = call arm_aapcscc i32 @regmap_read(%struct.regmap* %10, i32 %18, i32* nonnull %3) #6, !dbg !5490
  %20 = load i32, i32* %3, align 4, !dbg !5491
  call void @llvm.dbg.value(metadata i32 %20, metadata !5476, metadata !DIExpression()), !dbg !5477
  %21 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %8, i32 0, i32 9, !dbg !5492
  %22 = load i32, i32* %21, align 4, !dbg !5492
  %23 = and i32 %22, %20, !dbg !5493
  %24 = icmp eq i32 %23, 0, !dbg !5494
  call void @llvm.dbg.value(metadata i8 undef, metadata !5475, metadata !DIExpression()), !dbg !5477
  br i1 %24, label %46, label %59, !dbg !5495

25:                                               ; preds = %2
  %26 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 14, !dbg !5496
  %27 = load %struct.clk*, %struct.clk** %26, align 4, !dbg !5496
  call void @llvm.dbg.value(metadata %struct.clk* %27, metadata !4809, metadata !DIExpression()) #7, !dbg !5498
  %28 = call arm_aapcscc i32 @clk_prepare(%struct.clk* %27) #6, !dbg !5500
  call void @llvm.dbg.value(metadata i32 %28, metadata !4812, metadata !DIExpression()) #7, !dbg !5498
  %29 = icmp eq i32 %28, 0, !dbg !5501
  br i1 %29, label %30, label %34, !dbg !5502

30:                                               ; preds = %25
  %31 = call arm_aapcscc i32 @clk_enable(%struct.clk* %27) #6, !dbg !5503
  call void @llvm.dbg.value(metadata i32 %31, metadata !4812, metadata !DIExpression()) #7, !dbg !5498
  %32 = icmp eq i32 %31, 0, !dbg !5504
  br i1 %32, label %34, label %33, !dbg !5505

33:                                               ; preds = %30
  call arm_aapcscc void @clk_unprepare(%struct.clk* %27) #6, !dbg !5506
  br label %34, !dbg !5506

34:                                               ; preds = %25, %30, %33
  %35 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %8, i32 0, i32 0, !dbg !5507
  %36 = load i32, i32* %35, align 4, !dbg !5507
  %37 = add i32 %36, 8, !dbg !5508
  %38 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %8, i32 0, i32 1, !dbg !5509
  %39 = load i32, i32* %38, align 4, !dbg !5509
  %40 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %10, i32 %37, i32 %39) #6, !dbg !5510
  %41 = load i32, i32* %35, align 4, !dbg !5511
  %42 = add i32 %41, 4, !dbg !5512
  %43 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %8, i32 0, i32 2, !dbg !5513
  %44 = load i32, i32* %43, align 4, !dbg !5513
  %45 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %10, i32 %42, i32 %44) #6, !dbg !5514
  call void @llvm.dbg.value(metadata i8 undef, metadata !5475, metadata !DIExpression()), !dbg !5477
  br label %46, !dbg !5495

46:                                               ; preds = %34, %16
  %47 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %7, align 4, !dbg !5515
  %48 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %47, i32 0, i32 19, !dbg !5519
  %49 = load i32, i32* %48, align 4, !dbg !5519
  %50 = icmp eq i32 %49, 3, !dbg !5520
  %51 = load i1, i1* @skip_finish_check, align 4, !dbg !5521
  %52 = and i1 %50, %51, !dbg !5522
  br i1 %52, label %53, label %54, !dbg !5522

53:                                               ; preds = %46
  call arm_aapcscc void @msleep(i32 20) #6, !dbg !5523
  br label %55, !dbg !5523

54:                                               ; preds = %46
  call arm_aapcscc void @usleep_range(i32 20, i32 50) #6, !dbg !5524
  br label %55

55:                                               ; preds = %54, %53
  %56 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %8, i32 0, i32 6, !dbg !5525
  %57 = load i32, i32* %56, align 4, !dbg !5525
  call void @llvm.dbg.value(metadata i32* %3, metadata !5476, metadata !DIExpression(DW_OP_deref)), !dbg !5477
  %58 = call arm_aapcscc i32 @regmap_read(%struct.regmap* %10, i32 %57, i32* nonnull %3) #6, !dbg !5526
  br label %59, !dbg !5527

59:                                               ; preds = %55, %16
  %60 = load i32, i32* %13, align 4, !dbg !5528
  %61 = icmp eq i32 %60, 1, !dbg !5530
  br i1 %61, label %76, label %62, !dbg !5531

62:                                               ; preds = %59
  %63 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %8, i32 0, i32 0, !dbg !5532
  %64 = load i32, i32* %63, align 4, !dbg !5532
  %65 = add i32 %64, 8, !dbg !5534
  %66 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %8, i32 0, i32 2, !dbg !5535
  %67 = load i32, i32* %66, align 4, !dbg !5535
  %68 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %10, i32 %65, i32 %67) #6, !dbg !5536
  %69 = load i32, i32* %63, align 4, !dbg !5537
  %70 = add i32 %69, 4, !dbg !5538
  %71 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %8, i32 0, i32 1, !dbg !5539
  %72 = load i32, i32* %71, align 4, !dbg !5539
  %73 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %10, i32 %70, i32 %72) #6, !dbg !5540
  %74 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 14, !dbg !5541
  %75 = load %struct.clk*, %struct.clk** %74, align 4, !dbg !5541
  call void @llvm.dbg.value(metadata %struct.clk* %75, metadata !4852, metadata !DIExpression()) #7, !dbg !5542
  call arm_aapcscc void @clk_disable(%struct.clk* %75) #6, !dbg !5544
  call arm_aapcscc void @clk_unprepare(%struct.clk* %75) #6, !dbg !5545
  br label %76, !dbg !5546

76:                                               ; preds = %59, %62
  %77 = load i1, i1* @skip_finish_check, align 4, !dbg !5547
  br i1 %77, label %84, label %78, !dbg !5549

78:                                               ; preds = %76
  %79 = load i32, i32* %3, align 4, !dbg !5550
  call void @llvm.dbg.value(metadata i32 %79, metadata !5476, metadata !DIExpression()), !dbg !5477
  %80 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %8, i32 0, i32 9, !dbg !5551
  %81 = load i32, i32* %80, align 4, !dbg !5551
  %82 = and i32 %81, %79, !dbg !5552
  %83 = icmp eq i32 %82, 0, !dbg !5553
  br i1 %83, label %157, label %84, !dbg !5554

84:                                               ; preds = %78, %76
  %85 = load i32, i32* %3, align 4, !dbg !5555
  call void @llvm.dbg.value(metadata i32 %85, metadata !5476, metadata !DIExpression()), !dbg !5477
  %86 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %8, i32 0, i32 7, !dbg !5556
  %87 = load i32, i32* %86, align 4, !dbg !5556
  %88 = and i32 %87, %85, !dbg !5557
  %89 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %8, i32 0, i32 8, !dbg !5558
  %90 = load i32, i32* %89, align 4, !dbg !5558
  %91 = lshr i32 %88, %90, !dbg !5559
  call void @llvm.dbg.value(metadata i32 %91, metadata !5474, metadata !DIExpression()), !dbg !5477
  %92 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 6, !dbg !5560
  %93 = load i32, i32* %92, align 4, !dbg !5560
  %94 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 5, !dbg !5561
  %95 = load i32, i32* %94, align 4, !dbg !5561
  %96 = mul i32 %95, %91, !dbg !5562
  %97 = sub i32 %93, %96, !dbg !5563
  store i32 %97, i32* %1, align 4, !dbg !5564
  %98 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %7, align 4, !dbg !5565
  %99 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %98, i32 0, i32 19, !dbg !5567
  %100 = load i32, i32* %99, align 4, !dbg !5567
  %101 = icmp eq i32 %100, 3, !dbg !5568
  br i1 %101, label %102, label %107, !dbg !5569

102:                                              ; preds = %84
  %103 = load i32, i32* %94, align 4, !dbg !5570
  %104 = sub i32 %91, %103, !dbg !5571
  %105 = mul i32 %104, 1000, !dbg !5572
  %106 = add i32 %105, 25000, !dbg !5572
  br label %112, !dbg !5573

107:                                              ; preds = %84
  %108 = load i32, i32* %92, align 4, !dbg !5574
  %109 = load i32, i32* %94, align 4, !dbg !5575
  %110 = mul i32 %109, %91, !dbg !5576
  %111 = sub i32 %108, %110, !dbg !5577
  br label %112

112:                                              ; preds = %107, %102
  %113 = phi i32 [ %111, %107 ], [ %106, %102 ], !dbg !5578
  store i32 %113, i32* %1, align 4, !dbg !5578
  %114 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %7, align 4, !dbg !5579
  %115 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %114, i32 0, i32 19, !dbg !5581
  %116 = load i32, i32* %115, align 4, !dbg !5581
  %117 = icmp eq i32 %116, 1, !dbg !5582
  br i1 %117, label %118, label %139, !dbg !5583

118:                                              ; preds = %112
  %119 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 10, !dbg !5584
  %120 = load i32, i32* %119, align 4, !dbg !5584
  %121 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 7, !dbg !5587
  %122 = load i32, i32* %121, align 4, !dbg !5587
  %123 = icmp ne i32 %120, %122, !dbg !5588
  %124 = icmp slt i32 %113, %122, !dbg !5589
  %125 = or i1 %123, %124, !dbg !5590
  br i1 %125, label %129, label %126, !dbg !5590

126:                                              ; preds = %118
  %127 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 8, !dbg !5591
  %128 = load i32, i32* %127, align 4, !dbg !5591
  call arm_aapcscc void @imx_set_alarm_temp(%struct.imx_thermal_data* %6, i32 %128) #8, !dbg !5592
  br label %129, !dbg !5592

129:                                              ; preds = %118, %126
  %130 = load i32, i32* %119, align 4, !dbg !5593
  %131 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 8, !dbg !5595
  %132 = load i32, i32* %131, align 4, !dbg !5595
  %133 = icmp eq i32 %130, %132, !dbg !5596
  br i1 %133, label %134, label %139, !dbg !5597

134:                                              ; preds = %129
  %135 = load i32, i32* %1, align 4, !dbg !5598
  %136 = load i32, i32* %121, align 4, !dbg !5599
  %137 = icmp slt i32 %135, %136, !dbg !5600
  br i1 %137, label %138, label %139, !dbg !5601

138:                                              ; preds = %134
  call arm_aapcscc void @imx_set_alarm_temp(%struct.imx_thermal_data* %6, i32 %136) #8, !dbg !5602
  br label %139, !dbg !5604

139:                                              ; preds = %129, %134, %138, %112
  %140 = load i32, i32* %1, align 4, !dbg !5605
  %141 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 11, !dbg !5607
  %142 = load i32, i32* %141, align 4, !dbg !5607
  %143 = icmp eq i32 %140, %142, !dbg !5608
  br i1 %143, label %145, label %144, !dbg !5609

144:                                              ; preds = %139
  store i32 %140, i32* %141, align 4, !dbg !5610
  br label %145, !dbg !5612

145:                                              ; preds = %139, %144
  %146 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 12, !dbg !5613
  %147 = load i8, i8* %146, align 4, !dbg !5613, !range !5615
  %148 = icmp eq i8 %147, 0, !dbg !5613
  br i1 %148, label %149, label %157, !dbg !5616

149:                                              ; preds = %145
  %150 = load i32, i32* %1, align 4, !dbg !5617
  %151 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 10, !dbg !5618
  %152 = load i32, i32* %151, align 4, !dbg !5618
  %153 = icmp slt i32 %150, %152, !dbg !5619
  br i1 %153, label %154, label %157, !dbg !5620

154:                                              ; preds = %149
  store i8 1, i8* %146, align 4, !dbg !5621
  %155 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 13, !dbg !5623
  %156 = load i32, i32* %155, align 4, !dbg !5623
  call arm_aapcscc void @enable_irq(i32 %156) #6, !dbg !5624
  br label %157, !dbg !5625

157:                                              ; preds = %149, %154, %145, %78
  %158 = phi i32 [ -11, %78 ], [ 0, %145 ], [ 0, %154 ], [ 0, %149 ], !dbg !5477
  call arm_aapcscc void @mutex_unlock(%struct.mutex* %12) #6, !dbg !5477
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %11) #7, !dbg !5626
  ret i32 %158, !dbg !5626
}

; Function Attrs: nofree norecurse nounwind uwtable
define internal arm_aapcscc i32 @imx_get_mode(%struct.thermal_zone_device* nocapture readonly %0, i32* nocapture %1) #4 !dbg !5627 {
  call void @llvm.dbg.value(metadata %struct.thermal_zone_device* %0, metadata !5629, metadata !DIExpression()), !dbg !5632
  call void @llvm.dbg.value(metadata i32* %1, metadata !5630, metadata !DIExpression()), !dbg !5632
  %3 = getelementptr inbounds %struct.thermal_zone_device, %struct.thermal_zone_device* %0, i32 0, i32 7, !dbg !5633
  %4 = bitcast i8** %3 to %struct.imx_thermal_data**, !dbg !5633
  %5 = load %struct.imx_thermal_data*, %struct.imx_thermal_data** %4, align 8, !dbg !5633
  call void @llvm.dbg.value(metadata %struct.imx_thermal_data* %5, metadata !5631, metadata !DIExpression()), !dbg !5632
  %6 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %5, i32 0, i32 3, !dbg !5634
  %7 = load i32, i32* %6, align 4, !dbg !5634
  store i32 %7, i32* %1, align 4, !dbg !5635
  ret i32 0, !dbg !5636
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @imx_set_mode(%struct.thermal_zone_device* %0, i32 %1) #0 !dbg !5637 {
  call void @llvm.dbg.value(metadata %struct.thermal_zone_device* %0, metadata !5639, metadata !DIExpression()), !dbg !5644
  call void @llvm.dbg.value(metadata i32 %1, metadata !5640, metadata !DIExpression()), !dbg !5644
  %3 = getelementptr inbounds %struct.thermal_zone_device, %struct.thermal_zone_device* %0, i32 0, i32 7, !dbg !5645
  %4 = bitcast i8** %3 to %struct.imx_thermal_data**, !dbg !5645
  %5 = load %struct.imx_thermal_data*, %struct.imx_thermal_data** %4, align 8, !dbg !5645
  call void @llvm.dbg.value(metadata %struct.imx_thermal_data* %5, metadata !5641, metadata !DIExpression()), !dbg !5644
  %6 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %5, i32 0, i32 16, !dbg !5646
  %7 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %6, align 4, !dbg !5646
  call void @llvm.dbg.value(metadata %struct.thermal_soc_data* %7, metadata !5642, metadata !DIExpression()), !dbg !5644
  %8 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %5, i32 0, i32 4, !dbg !5647
  %9 = load %struct.regmap*, %struct.regmap** %8, align 4, !dbg !5647
  call void @llvm.dbg.value(metadata %struct.regmap* %9, metadata !5643, metadata !DIExpression()), !dbg !5644
  %10 = icmp eq i32 %1, 1, !dbg !5648
  br i1 %10, label %11, label %31, !dbg !5650

11:                                               ; preds = %2
  %12 = getelementptr inbounds %struct.thermal_zone_device, %struct.thermal_zone_device* %0, i32 0, i32 11, !dbg !5651
  store i32 2000, i32* %12, align 8, !dbg !5653
  %13 = getelementptr inbounds %struct.thermal_zone_device, %struct.thermal_zone_device* %0, i32 0, i32 10, !dbg !5654
  store i32 1000, i32* %13, align 4, !dbg !5655
  %14 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %7, i32 0, i32 0, !dbg !5656
  %15 = load i32, i32* %14, align 4, !dbg !5656
  %16 = add i32 %15, 8, !dbg !5657
  %17 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %7, i32 0, i32 1, !dbg !5658
  %18 = load i32, i32* %17, align 4, !dbg !5658
  %19 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %9, i32 %16, i32 %18) #6, !dbg !5659
  %20 = load i32, i32* %14, align 4, !dbg !5660
  %21 = add i32 %20, 4, !dbg !5661
  %22 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %7, i32 0, i32 2, !dbg !5662
  %23 = load i32, i32* %22, align 4, !dbg !5662
  %24 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %9, i32 %21, i32 %23) #6, !dbg !5663
  %25 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %5, i32 0, i32 12, !dbg !5664
  %26 = load i8, i8* %25, align 4, !dbg !5664, !range !5615
  %27 = icmp eq i8 %26, 0, !dbg !5664
  br i1 %27, label %28, label %51, !dbg !5666

28:                                               ; preds = %11
  store i8 1, i8* %25, align 4, !dbg !5667
  %29 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %5, i32 0, i32 13, !dbg !5669
  %30 = load i32, i32* %29, align 4, !dbg !5669
  call arm_aapcscc void @enable_irq(i32 %30) #6, !dbg !5670
  br label %51, !dbg !5671

31:                                               ; preds = %2
  %32 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %7, i32 0, i32 0, !dbg !5672
  %33 = load i32, i32* %32, align 4, !dbg !5672
  %34 = add i32 %33, 8, !dbg !5674
  %35 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %7, i32 0, i32 2, !dbg !5675
  %36 = load i32, i32* %35, align 4, !dbg !5675
  %37 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %9, i32 %34, i32 %36) #6, !dbg !5676
  %38 = load i32, i32* %32, align 4, !dbg !5677
  %39 = add i32 %38, 4, !dbg !5678
  %40 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %7, i32 0, i32 1, !dbg !5679
  %41 = load i32, i32* %40, align 4, !dbg !5679
  %42 = call arm_aapcscc i32 @regmap_write(%struct.regmap* %9, i32 %39, i32 %41) #6, !dbg !5680
  %43 = getelementptr inbounds %struct.thermal_zone_device, %struct.thermal_zone_device* %0, i32 0, i32 11, !dbg !5681
  store i32 0, i32* %43, align 8, !dbg !5682
  %44 = getelementptr inbounds %struct.thermal_zone_device, %struct.thermal_zone_device* %0, i32 0, i32 10, !dbg !5683
  store i32 0, i32* %44, align 4, !dbg !5684
  %45 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %5, i32 0, i32 12, !dbg !5685
  %46 = load i8, i8* %45, align 4, !dbg !5685, !range !5615
  %47 = icmp eq i8 %46, 0, !dbg !5685
  br i1 %47, label %51, label %48, !dbg !5687

48:                                               ; preds = %31
  %49 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %5, i32 0, i32 13, !dbg !5688
  %50 = load i32, i32* %49, align 4, !dbg !5688
  call arm_aapcscc void @disable_irq(i32 %50) #6, !dbg !5690
  store i8 0, i8* %45, align 4, !dbg !5691
  br label %51, !dbg !5692

51:                                               ; preds = %11, %31, %48, %28
  %52 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %5, i32 0, i32 3, !dbg !5693
  store i32 %1, i32* %52, align 4, !dbg !5694
  call arm_aapcscc void @thermal_zone_device_update(%struct.thermal_zone_device* %0, i32 0) #6, !dbg !5695
  ret i32 0, !dbg !5696
}

; Function Attrs: nofree norecurse nounwind uwtable writeonly
define internal arm_aapcscc i32 @imx_get_trip_type(%struct.thermal_zone_device* nocapture readnone %0, i32 %1, i32* nocapture %2) #5 !dbg !5697 {
  call void @llvm.dbg.value(metadata %struct.thermal_zone_device* %0, metadata !5699, metadata !DIExpression()), !dbg !5702
  call void @llvm.dbg.value(metadata i32 %1, metadata !5700, metadata !DIExpression()), !dbg !5702
  call void @llvm.dbg.value(metadata i32* %2, metadata !5701, metadata !DIExpression()), !dbg !5702
  %4 = icmp eq i32 %1, 0, !dbg !5703
  %5 = select i1 %4, i32 1, i32 3, !dbg !5704
  store i32 %5, i32* %2, align 4, !dbg !5705
  ret i32 0, !dbg !5706
}

; Function Attrs: nofree norecurse nounwind uwtable
define internal arm_aapcscc i32 @imx_get_trip_temp(%struct.thermal_zone_device* nocapture readonly %0, i32 %1, i32* nocapture %2) #4 !dbg !5707 {
  call void @llvm.dbg.value(metadata %struct.thermal_zone_device* %0, metadata !5709, metadata !DIExpression()), !dbg !5713
  call void @llvm.dbg.value(metadata i32 %1, metadata !5710, metadata !DIExpression()), !dbg !5713
  call void @llvm.dbg.value(metadata i32* %2, metadata !5711, metadata !DIExpression()), !dbg !5713
  %4 = getelementptr inbounds %struct.thermal_zone_device, %struct.thermal_zone_device* %0, i32 0, i32 7, !dbg !5714
  %5 = bitcast i8** %4 to %struct.imx_thermal_data**, !dbg !5714
  %6 = load %struct.imx_thermal_data*, %struct.imx_thermal_data** %5, align 8, !dbg !5714
  call void @llvm.dbg.value(metadata %struct.imx_thermal_data* %6, metadata !5712, metadata !DIExpression()), !dbg !5713
  %7 = icmp eq i32 %1, 0, !dbg !5715
  %8 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 7, !dbg !5716
  %9 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 8, !dbg !5716
  %10 = select i1 %7, i32* %8, i32* %9, !dbg !5716
  %11 = load i32, i32* %10, align 4, !dbg !5716
  store i32 %11, i32* %2, align 4, !dbg !5717
  ret i32 0, !dbg !5718
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @imx_set_trip_temp(%struct.thermal_zone_device* nocapture readonly %0, i32 %1, i32 %2) #0 !dbg !5719 {
  call void @llvm.dbg.value(metadata %struct.thermal_zone_device* %0, metadata !5721, metadata !DIExpression()), !dbg !5725
  call void @llvm.dbg.value(metadata i32 %1, metadata !5722, metadata !DIExpression()), !dbg !5725
  call void @llvm.dbg.value(metadata i32 %2, metadata !5723, metadata !DIExpression()), !dbg !5725
  %4 = getelementptr inbounds %struct.thermal_zone_device, %struct.thermal_zone_device* %0, i32 0, i32 7, !dbg !5726
  %5 = bitcast i8** %4 to %struct.imx_thermal_data**, !dbg !5726
  %6 = load %struct.imx_thermal_data*, %struct.imx_thermal_data** %5, align 8, !dbg !5726
  call void @llvm.dbg.value(metadata %struct.imx_thermal_data* %6, metadata !5724, metadata !DIExpression()), !dbg !5725
  switch i32 %1, label %24 [
    i32 1, label %7
    i32 0, label %17
  ], !dbg !5727

7:                                                ; preds = %3
  %8 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 8, !dbg !5728
  store i32 %2, i32* %8, align 4, !dbg !5731
  %9 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 16, !dbg !5732
  %10 = load %struct.thermal_soc_data*, %struct.thermal_soc_data** %9, align 4, !dbg !5732
  %11 = getelementptr inbounds %struct.thermal_soc_data, %struct.thermal_soc_data* %10, i32 0, i32 19, !dbg !5734
  %12 = load i32, i32* %11, align 4, !dbg !5734
  %13 = icmp eq i32 %12, 2, !dbg !5735
  br i1 %13, label %14, label %15, !dbg !5736

14:                                               ; preds = %7
  call arm_aapcscc void @imx_set_panic_temp(%struct.imx_thermal_data* %6, i32 %2) #8, !dbg !5737
  br label %15, !dbg !5737

15:                                               ; preds = %7, %14
  %16 = icmp eq i32 %1, 0, !dbg !5738
  br i1 %16, label %17, label %24, !dbg !5740

17:                                               ; preds = %3, %15
  %18 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 9, !dbg !5741
  %19 = load i32, i32* %18, align 4, !dbg !5741
  %20 = add i32 %19, -10000, !dbg !5744
  %21 = icmp slt i32 %20, %2, !dbg !5745
  br i1 %21, label %24, label %22, !dbg !5746

22:                                               ; preds = %17
  %23 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %6, i32 0, i32 7, !dbg !5747
  store i32 %2, i32* %23, align 4, !dbg !5748
  call arm_aapcscc void @imx_set_alarm_temp(%struct.imx_thermal_data* %6, i32 %2) #8, !dbg !5749
  br label %24, !dbg !5750

24:                                               ; preds = %15, %22, %3, %17
  %25 = phi i32 [ -22, %17 ], [ 0, %3 ], [ 0, %22 ], [ 0, %15 ], !dbg !5725
  ret i32 %25, !dbg !5751
}

; Function Attrs: nofree norecurse nounwind uwtable
define internal arm_aapcscc i32 @imx_get_crit_temp(%struct.thermal_zone_device* nocapture readonly %0, i32* nocapture %1) #4 !dbg !5752 {
  call void @llvm.dbg.value(metadata %struct.thermal_zone_device* %0, metadata !5754, metadata !DIExpression()), !dbg !5757
  call void @llvm.dbg.value(metadata i32* %1, metadata !5755, metadata !DIExpression()), !dbg !5757
  %3 = getelementptr inbounds %struct.thermal_zone_device, %struct.thermal_zone_device* %0, i32 0, i32 7, !dbg !5758
  %4 = bitcast i8** %3 to %struct.imx_thermal_data**, !dbg !5758
  %5 = load %struct.imx_thermal_data*, %struct.imx_thermal_data** %4, align 8, !dbg !5758
  call void @llvm.dbg.value(metadata %struct.imx_thermal_data* %5, metadata !5756, metadata !DIExpression()), !dbg !5757
  %6 = getelementptr inbounds %struct.imx_thermal_data, %struct.imx_thermal_data* %5, i32 0, i32 8, !dbg !5759
  %7 = load i32, i32* %6, align 4, !dbg !5759
  store i32 %7, i32* %1, align 4, !dbg !5760
  ret i32 0, !dbg !5761
}

; Function Attrs: nounwind uwtable
define internal arm_aapcscc i32 @imx_get_trend(%struct.thermal_zone_device* nocapture readonly %0, i32 %1, i32* nocapture %2) #0 !dbg !5762 {
  %4 = alloca i32, align 4
  call void @llvm.dbg.value(metadata %struct.thermal_zone_device* %0, metadata !5764, metadata !DIExpression()), !dbg !5769
  call void @llvm.dbg.value(metadata i32 %1, metadata !5765, metadata !DIExpression()), !dbg !5769
  call void @llvm.dbg.value(metadata i32* %2, metadata !5766, metadata !DIExpression()), !dbg !5769
  %5 = bitcast i32* %4 to i8*, !dbg !5770
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %5) #7, !dbg !5770
  call void @llvm.dbg.value(metadata i32* %4, metadata !5768, metadata !DIExpression(DW_OP_deref)), !dbg !5769
  %6 = call arm_aapcscc i32 @imx_get_trip_temp(%struct.thermal_zone_device* %0, i32 %1, i32* nonnull %4) #8, !dbg !5771
  call void @llvm.dbg.value(metadata i32 0, metadata !5767, metadata !DIExpression()), !dbg !5769
  %7 = getelementptr inbounds %struct.thermal_zone_device, %struct.thermal_zone_device* %0, i32 0, i32 12, !dbg !5772
  %8 = load i32, i32* %7, align 4, !dbg !5772
  %9 = load i32, i32* %4, align 4, !dbg !5774
  call void @llvm.dbg.value(metadata i32 %9, metadata !5768, metadata !DIExpression()), !dbg !5769
  %10 = add i32 %9, -10000, !dbg !5775
  %11 = icmp slt i32 %8, %10, !dbg !5776
  %12 = select i1 %11, i32 4, i32 3, !dbg !5777
  store i32 %12, i32* %2, align 4, !dbg !5778
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %5) #7, !dbg !5779
  ret i32 0, !dbg !5779
}

declare !dbg !3916 dso_local arm_aapcscc void @msleep(i32) local_unnamed_addr #1

declare !dbg !3920 dso_local arm_aapcscc void @usleep_range(i32, i32) local_unnamed_addr #1

declare !dbg !3909 dso_local arm_aapcscc i32 @thermal_zone_unbind_cooling_device(%struct.thermal_zone_device*, i32, %struct.thermal_cooling_device*) local_unnamed_addr #1

declare !dbg !3906 dso_local arm_aapcscc i32 @thermal_zone_bind_cooling_device(%struct.thermal_zone_device*, i32, %struct.thermal_cooling_device*, i32, i32, i32) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local arm_aapcscc void @cleanup_module() #0 section ".exit.text" !dbg !5780 {
  call arm_aapcscc void @platform_driver_unregister(%struct.platform_driver* nonnull @imx_thermal) #6, !dbg !5781
  ret void, !dbg !5781
}

declare !dbg !3932 dso_local arm_aapcscc void @platform_driver_unregister(%struct.platform_driver*) local_unnamed_addr #1

attributes #0 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-builtin-bcmp" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "null-pointer-is-valid"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+soft-float,-crypto,-d32,-dotprod,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fp64,-fpregs,-fullfp16,-mve,-mve.fp,-neon,-thumb-mode,-vfp2,-vfp2sp,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" "unsafe-fp-math"="false" "use-soft-float"="true" }
attributes #1 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-builtin-bcmp" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "null-pointer-is-valid"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+soft-float,-crypto,-d32,-dotprod,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fp64,-fpregs,-fullfp16,-mve,-mve.fp,-neon,-thumb-mode,-vfp2,-vfp2sp,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" "unsafe-fp-math"="false" "use-soft-float"="true" }
attributes #2 = { nounwind readnone speculatable willreturn }
attributes #3 = { argmemonly nounwind willreturn }
attributes #4 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-builtin-bcmp" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "null-pointer-is-valid"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+soft-float,-crypto,-d32,-dotprod,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fp64,-fpregs,-fullfp16,-mve,-mve.fp,-neon,-thumb-mode,-vfp2,-vfp2sp,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" "unsafe-fp-math"="false" "use-soft-float"="true" }
attributes #5 = { nofree norecurse nounwind uwtable writeonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-builtin-bcmp" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "null-pointer-is-valid"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+soft-float,-crypto,-d32,-dotprod,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fp64,-fpregs,-fullfp16,-mve,-mve.fp,-neon,-thumb-mode,-vfp2,-vfp2sp,-vfp3,-vfp3d16,-vfp3d16sp,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" "unsafe-fp-math"="false" "use-soft-float"="true" }
attributes #6 = { nounwind "no-builtin-bcmp" }
attributes #7 = { nounwind }
attributes #8 = { "no-builtin-bcmp" }
attributes #9 = { nounwind readnone }

!llvm.dbg.cu = !{!2, !4057}
!llvm.ident = !{!4612, !4612}
!llvm.module.flags = !{!4613, !4614, !4615, !4616}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_alias23", scope: !2, file: !126, line: 1038, type: !4051, isLocal: true, isDefinition: true, align: 8)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "clang version 10.0.1 ", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !142, globals: !3955, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/home/swb/pdg/arm_drivers/imx_thermal.c", directory: "/home/swb/ldr-linux")
!4 = !{!5, !12, !19, !25, !30, !35, !44, !51, !57, !65, !71, !77, !85, !91, !97, !102, !108, !115, !125, !131, !136}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "kobj_ns_type", file: !6, line: 27, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "./include/linux/kobject_ns.h", directory: "/home/swb/ldr-linux")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11}
!9 = !DIEnumerator(name: "KOBJ_NS_TYPE_NONE", value: 0, isUnsigned: true)
!10 = !DIEnumerator(name: "KOBJ_NS_TYPE_NET", value: 1, isUnsigned: true)
!11 = !DIEnumerator(name: "KOBJ_NS_TYPES", value: 2, isUnsigned: true)
!12 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "module_state", file: !13, line: 277, baseType: !7, size: 32, elements: !14)
!13 = !DIFile(filename: "./include/linux/module.h", directory: "/home/swb/ldr-linux")
!14 = !{!15, !16, !17, !18}
!15 = !DIEnumerator(name: "MODULE_STATE_LIVE", value: 0, isUnsigned: true)
!16 = !DIEnumerator(name: "MODULE_STATE_COMING", value: 1, isUnsigned: true)
!17 = !DIEnumerator(name: "MODULE_STATE_GOING", value: 2, isUnsigned: true)
!18 = !DIEnumerator(name: "MODULE_STATE_UNFORMED", value: 3, isUnsigned: true)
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
!91 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "cpufreq_table_sorting", file: !92, line: 39, baseType: !7, size: 32, elements: !93)
!92 = !DIFile(filename: "./include/linux/cpufreq.h", directory: "/home/swb/ldr-linux")
!93 = !{!94, !95, !96}
!94 = !DIEnumerator(name: "CPUFREQ_TABLE_UNSORTED", value: 0, isUnsigned: true)
!95 = !DIEnumerator(name: "CPUFREQ_TABLE_SORTED_ASCENDING", value: 1, isUnsigned: true)
!96 = !DIEnumerator(name: "CPUFREQ_TABLE_SORTED_DESCENDING", value: 2, isUnsigned: true)
!97 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "thermal_device_mode", file: !98, line: 76, baseType: !7, size: 32, elements: !99)
!98 = !DIFile(filename: "./include/linux/thermal.h", directory: "/home/swb/ldr-linux")
!99 = !{!100, !101}
!100 = !DIEnumerator(name: "THERMAL_DEVICE_DISABLED", value: 0, isUnsigned: true)
!101 = !DIEnumerator(name: "THERMAL_DEVICE_ENABLED", value: 1, isUnsigned: true)
!102 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "thermal_trip_type", file: !98, line: 81, baseType: !7, size: 32, elements: !103)
!103 = !{!104, !105, !106, !107}
!104 = !DIEnumerator(name: "THERMAL_TRIP_ACTIVE", value: 0, isUnsigned: true)
!105 = !DIEnumerator(name: "THERMAL_TRIP_PASSIVE", value: 1, isUnsigned: true)
!106 = !DIEnumerator(name: "THERMAL_TRIP_HOT", value: 2, isUnsigned: true)
!107 = !DIEnumerator(name: "THERMAL_TRIP_CRITICAL", value: 3, isUnsigned: true)
!108 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "thermal_trend", file: !98, line: 88, baseType: !7, size: 32, elements: !109)
!109 = !{!110, !111, !112, !113, !114}
!110 = !DIEnumerator(name: "THERMAL_TREND_STABLE", value: 0, isUnsigned: true)
!111 = !DIEnumerator(name: "THERMAL_TREND_RAISING", value: 1, isUnsigned: true)
!112 = !DIEnumerator(name: "THERMAL_TREND_DROPPING", value: 2, isUnsigned: true)
!113 = !DIEnumerator(name: "THERMAL_TREND_RAISE_FULL", value: 3, isUnsigned: true)
!114 = !DIEnumerator(name: "THERMAL_TREND_DROP_FULL", value: 4, isUnsigned: true)
!115 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "thermal_notify_event", file: !98, line: 97, baseType: !7, size: 32, elements: !116)
!116 = !{!117, !118, !119, !120, !121, !122, !123, !124}
!117 = !DIEnumerator(name: "THERMAL_EVENT_UNSPECIFIED", value: 0, isUnsigned: true)
!118 = !DIEnumerator(name: "THERMAL_EVENT_TEMP_SAMPLE", value: 1, isUnsigned: true)
!119 = !DIEnumerator(name: "THERMAL_TRIP_VIOLATED", value: 2, isUnsigned: true)
!120 = !DIEnumerator(name: "THERMAL_TRIP_CHANGED", value: 3, isUnsigned: true)
!121 = !DIEnumerator(name: "THERMAL_DEVICE_DOWN", value: 4, isUnsigned: true)
!122 = !DIEnumerator(name: "THERMAL_DEVICE_UP", value: 5, isUnsigned: true)
!123 = !DIEnumerator(name: "THERMAL_DEVICE_POWER_CAPABILITY_CHANGED", value: 6, isUnsigned: true)
!124 = !DIEnumerator(name: "THERMAL_TABLE_CHANGED", value: 7, isUnsigned: true)
!125 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "imx_thermal_trip", file: !126, line: 91, baseType: !7, size: 32, elements: !127)
!126 = !DIFile(filename: "pdg/arm_drivers/imx_thermal.c", directory: "/home/swb")
!127 = !{!128, !129, !130}
!128 = !DIEnumerator(name: "IMX_TRIP_PASSIVE", value: 0, isUnsigned: true)
!129 = !DIEnumerator(name: "IMX_TRIP_CRITICAL", value: 1, isUnsigned: true)
!130 = !DIEnumerator(name: "IMX_TRIP_NUM", value: 2, isUnsigned: true)
!131 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !132, line: 10, baseType: !7, size: 32, elements: !133)
!132 = !DIFile(filename: "./include/linux/stddef.h", directory: "/home/swb/ldr-linux")
!133 = !{!134, !135}
!134 = !DIEnumerator(name: "false", value: 0, isUnsigned: true)
!135 = !DIEnumerator(name: "true", value: 1, isUnsigned: true)
!136 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "irqreturn", file: !137, line: 11, baseType: !7, size: 32, elements: !138)
!137 = !DIFile(filename: "./include/linux/irqreturn.h", directory: "/home/swb/ldr-linux")
!138 = !{!139, !140, !141}
!139 = !DIEnumerator(name: "IRQ_NONE", value: 0, isUnsigned: true)
!140 = !DIEnumerator(name: "IRQ_HANDLED", value: 1, isUnsigned: true)
!141 = !DIEnumerator(name: "IRQ_WAKE_THREAD", value: 2, isUnsigned: true)
!142 = !{!143, !145, !3138, !3522, !3526, !3530, !3573, !3576, !3665, !3855, !3859, !3862, !3865, !3866, !3867, !3870, !3871, !3878, !3879, !3894, !259, !199, !462, !3447, !3897, !481, !3899, !3902, !3903, !163, !3906, !3909, !3912, !3916, !3920, !3923, !3924, !3925, !3926, !3929, !3930, !3931, !3932}
!143 = !DIDerivedType(tag: DW_TAG_typedef, name: "gfp_t", file: !144, line: 158, baseType: !7)
!144 = !DIFile(filename: "./include/linux/types.h", directory: "/home/swb/ldr-linux")
!145 = !DISubprogram(name: "syscon_regmap_lookup_by_phandle", scope: !146, file: !146, line: 27, type: !147, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!146 = !DIFile(filename: "./include/linux/mfd/syscon.h", directory: "/home/swb/ldr-linux")
!147 = !DISubroutineType(types: !148)
!148 = !{!149, !152, !157}
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 32)
!150 = !DICompositeType(tag: DW_TAG_structure_type, name: "regmap", file: !151, line: 42, flags: DIFlagFwdDecl)
!151 = !DIFile(filename: "./include/linux/regulator/consumer.h", directory: "/home/swb/ldr-linux")
!152 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !153, size: 32)
!153 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_node", file: !154, line: 49, size: 704, elements: !155)
!154 = !DIFile(filename: "./include/linux/of.h", directory: "/home/swb/ldr-linux")
!155 = !{!156, !160, !161, !165, !166, !249, !3131, !3132, !3133, !3134, !3135, !3136, !3137}
!156 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !153, file: !154, line: 50, baseType: !157, size: 32)
!157 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !158, size: 32)
!158 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !159)
!159 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !153, file: !154, line: 51, baseType: !157, size: 32, offset: 32)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "phandle", scope: !153, file: !154, line: 52, baseType: !162, size: 32, offset: 64)
!162 = !DIDerivedType(tag: DW_TAG_typedef, name: "phandle", file: !154, line: 32, baseType: !163)
!163 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !164, line: 23, baseType: !7)
!164 = !DIFile(filename: "./include/asm-generic/int-ll64.h", directory: "/home/swb/ldr-linux")
!165 = !DIDerivedType(tag: DW_TAG_member, name: "full_name", scope: !153, file: !154, line: 53, baseType: !157, size: 32, offset: 96)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "fwnode", scope: !153, file: !154, line: 54, baseType: !167, size: 64, offset: 128)
!167 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fwnode_handle", file: !168, line: 19, size: 64, elements: !169)
!168 = !DIFile(filename: "./include/linux/fwnode.h", directory: "/home/swb/ldr-linux")
!169 = !{!170, !172}
!170 = !DIDerivedType(tag: DW_TAG_member, name: "secondary", scope: !167, file: !168, line: 20, baseType: !171, size: 32)
!171 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !167, size: 32)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !167, file: !168, line: 21, baseType: !173, size: 32, offset: 32)
!173 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !174, size: 32)
!174 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !175)
!175 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fwnode_operations", file: !168, line: 70, size: 448, elements: !176)
!176 = !{!177, !181, !182, !190, !194, !203, !208, !212, !216, !220, !233, !234, !235, !239}
!177 = !DIDerivedType(tag: DW_TAG_member, name: "get", scope: !175, file: !168, line: 71, baseType: !178, size: 32)
!178 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !179, size: 32)
!179 = !DISubroutineType(types: !180)
!180 = !{null, !171}
!181 = !DIDerivedType(tag: DW_TAG_member, name: "put", scope: !175, file: !168, line: 72, baseType: !178, size: 32, offset: 32)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "device_is_available", scope: !175, file: !168, line: 73, baseType: !183, size: 32, offset: 64)
!183 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !184, size: 32)
!184 = !DISubroutineType(types: !185)
!185 = !{!186, !188}
!186 = !DIDerivedType(tag: DW_TAG_typedef, name: "bool", file: !144, line: 30, baseType: !187)
!187 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !189, size: 32)
!189 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !167)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "property_present", scope: !175, file: !168, line: 74, baseType: !191, size: 32, offset: 96)
!191 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !192, size: 32)
!192 = !DISubroutineType(types: !193)
!193 = !{!186, !188, !157}
!194 = !DIDerivedType(tag: DW_TAG_member, name: "property_read_int_array", scope: !175, file: !168, line: 76, baseType: !195, size: 32, offset: 128)
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !196, size: 32)
!196 = !DISubroutineType(types: !197)
!197 = !{!198, !188, !157, !7, !199, !200}
!198 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!200 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !144, line: 55, baseType: !201)
!201 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_size_t", file: !202, line: 68, baseType: !7)
!202 = !DIFile(filename: "./include/uapi/asm-generic/posix_types.h", directory: "/home/swb/ldr-linux")
!203 = !DIDerivedType(tag: DW_TAG_member, name: "property_read_string_array", scope: !175, file: !168, line: 81, baseType: !204, size: 32, offset: 160)
!204 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !205, size: 32)
!205 = !DISubroutineType(types: !206)
!206 = !{!198, !188, !157, !207, !200}
!207 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !157, size: 32)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "get_parent", scope: !175, file: !168, line: 84, baseType: !209, size: 32, offset: 192)
!209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !210, size: 32)
!210 = !DISubroutineType(types: !211)
!211 = !{!171, !188}
!212 = !DIDerivedType(tag: DW_TAG_member, name: "get_next_child_node", scope: !175, file: !168, line: 86, baseType: !213, size: 32, offset: 224)
!213 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !214, size: 32)
!214 = !DISubroutineType(types: !215)
!215 = !{!171, !188, !171}
!216 = !DIDerivedType(tag: DW_TAG_member, name: "get_named_child_node", scope: !175, file: !168, line: 89, baseType: !217, size: 32, offset: 256)
!217 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !218, size: 32)
!218 = !DISubroutineType(types: !219)
!219 = !{!171, !188, !157}
!220 = !DIDerivedType(tag: DW_TAG_member, name: "get_reference_args", scope: !175, file: !168, line: 91, baseType: !221, size: 32, offset: 288)
!221 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !222, size: 32)
!222 = !DISubroutineType(types: !223)
!223 = !{!198, !188, !157, !157, !7, !7, !224}
!224 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !225, size: 32)
!225 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fwnode_reference_args", file: !168, line: 44, size: 320, elements: !226)
!226 = !{!227, !228, !229}
!227 = !DIDerivedType(tag: DW_TAG_member, name: "fwnode", scope: !225, file: !168, line: 45, baseType: !171, size: 32)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "nargs", scope: !225, file: !168, line: 46, baseType: !7, size: 32, offset: 32)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !225, file: !168, line: 47, baseType: !230, size: 256, offset: 64)
!230 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 256, elements: !231)
!231 = !{!232}
!232 = !DISubrange(count: 8)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "graph_get_next_endpoint", scope: !175, file: !168, line: 96, baseType: !213, size: 32, offset: 320)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "graph_get_remote_endpoint", scope: !175, file: !168, line: 99, baseType: !209, size: 32, offset: 352)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "graph_get_port_parent", scope: !175, file: !168, line: 101, baseType: !236, size: 32, offset: 384)
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !237, size: 32)
!237 = !DISubroutineType(types: !238)
!238 = !{!171, !171}
!239 = !DIDerivedType(tag: DW_TAG_member, name: "graph_parse_endpoint", scope: !175, file: !168, line: 102, baseType: !240, size: 32, offset: 416)
!240 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !241, size: 32)
!241 = !DISubroutineType(types: !242)
!242 = !{!198, !188, !243}
!243 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !244, size: 32)
!244 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fwnode_endpoint", file: !168, line: 30, size: 96, elements: !245)
!245 = !{!246, !247, !248}
!246 = !DIDerivedType(tag: DW_TAG_member, name: "port", scope: !244, file: !168, line: 31, baseType: !7, size: 32)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !244, file: !168, line: 32, baseType: !7, size: 32, offset: 32)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "local_fwnode", scope: !244, file: !168, line: 33, baseType: !188, size: 32, offset: 64)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "properties", scope: !153, file: !154, line: 56, baseType: !250, size: 32, offset: 192)
!250 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !251, size: 32)
!251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "property", file: !154, line: 35, size: 416, elements: !252)
!252 = !{!253, !255, !256, !257, !258, !260, !261}
!253 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !251, file: !154, line: 36, baseType: !254, size: 32)
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !159, size: 32)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !251, file: !154, line: 37, baseType: !198, size: 32, offset: 32)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !251, file: !154, line: 38, baseType: !199, size: 32, offset: 64)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !251, file: !154, line: 39, baseType: !250, size: 32, offset: 96)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !251, file: !154, line: 40, baseType: !259, size: 32, offset: 128)
!259 = !DIBasicType(name: "long unsigned int", size: 32, encoding: DW_ATE_unsigned)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "unique_id", scope: !251, file: !154, line: 41, baseType: !7, size: 32, offset: 160)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !251, file: !154, line: 42, baseType: !262, size: 224, offset: 192)
!262 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bin_attribute", file: !263, line: 162, size: 224, elements: !264)
!263 = !DIFile(filename: "./include/linux/sysfs.h", directory: "/home/swb/ldr-linux")
!264 = !{!265, !272, !273, !274, !3126, !3127}
!265 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !262, file: !263, line: 163, baseType: !266, size: 64)
!266 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "attribute", file: !263, line: 30, size: 64, elements: !267)
!267 = !{!268, !269}
!268 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !266, file: !263, line: 31, baseType: !157, size: 32)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !266, file: !263, line: 32, baseType: !270, size: 16, offset: 32)
!270 = !DIDerivedType(tag: DW_TAG_typedef, name: "umode_t", file: !144, line: 19, baseType: !271)
!271 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !262, file: !263, line: 164, baseType: !200, size: 32, offset: 64)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !262, file: !263, line: 165, baseType: !199, size: 32, offset: 96)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "read", scope: !262, file: !263, line: 166, baseType: !275, size: 32, offset: 128)
!275 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !276, size: 32)
!276 = !DISubroutineType(types: !277)
!277 = !{!278, !280, !590, !3125, !254, !452, !200}
!278 = !DIDerivedType(tag: DW_TAG_typedef, name: "ssize_t", file: !144, line: 60, baseType: !279)
!279 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_ssize_t", file: !202, line: 69, baseType: !198)
!280 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !281, size: 32)
!281 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file", file: !36, line: 854, size: 1408, align: 32, elements: !282)
!282 = !{!283, !301, !3082, !3083, !3084, !3085, !3086, !3087, !3088, !3089, !3090, !3091, !3109, !3110, !3119, !3120, !3121, !3122, !3123, !3124}
!283 = !DIDerivedType(tag: DW_TAG_member, name: "f_u", scope: !281, file: !36, line: 858, baseType: !284, size: 64)
!284 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !281, file: !36, line: 855, size: 64, elements: !285)
!285 = !{!286, !292}
!286 = !DIDerivedType(tag: DW_TAG_member, name: "fu_llist", scope: !284, file: !36, line: 856, baseType: !287, size: 32)
!287 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "llist_node", file: !288, line: 70, size: 32, elements: !289)
!288 = !DIFile(filename: "./include/linux/llist.h", directory: "/home/swb/ldr-linux")
!289 = !{!290}
!290 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !287, file: !288, line: 71, baseType: !291, size: 32)
!291 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !287, size: 32)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "fu_rcuhead", scope: !284, file: !36, line: 857, baseType: !293, size: 64, align: 32)
!293 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "callback_head", file: !144, line: 223, size: 64, align: 32, elements: !294)
!294 = !{!295, !297}
!295 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !293, file: !144, line: 224, baseType: !296, size: 32)
!296 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !293, size: 32)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "func", scope: !293, file: !144, line: 225, baseType: !298, size: 32, offset: 32)
!298 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !299, size: 32)
!299 = !DISubroutineType(types: !300)
!300 = !{null, !296}
!301 = !DIDerivedType(tag: DW_TAG_member, name: "f_path", scope: !281, file: !36, line: 859, baseType: !302, size: 64, offset: 64)
!302 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "path", file: !303, line: 8, size: 64, elements: !304)
!303 = !DIFile(filename: "./include/linux/path.h", directory: "/home/swb/ldr-linux")
!304 = !{!305, !309}
!305 = !DIDerivedType(tag: DW_TAG_member, name: "mnt", scope: !302, file: !303, line: 9, baseType: !306, size: 32)
!306 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !307, size: 32)
!307 = !DICompositeType(tag: DW_TAG_structure_type, name: "vfsmount", file: !308, line: 18, flags: DIFlagFwdDecl)
!308 = !DIFile(filename: "./include/linux/dcache.h", directory: "/home/swb/ldr-linux")
!309 = !DIDerivedType(tag: DW_TAG_member, name: "dentry", scope: !302, file: !303, line: 10, baseType: !310, size: 32, offset: 32)
!310 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !311, size: 32)
!311 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dentry", file: !308, line: 90, size: 1088, elements: !312)
!312 = !{!313, !314, !320, !328, !329, !347, !3047, !3051, !3064, !3065, !3066, !3067, !3068, !3074, !3075, !3076}
!313 = !DIDerivedType(tag: DW_TAG_member, name: "d_flags", scope: !311, file: !308, line: 92, baseType: !7, size: 32)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "d_seq", scope: !311, file: !308, line: 93, baseType: !315, size: 32, offset: 32)
!315 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqcount_t", file: !316, line: 53, baseType: !317)
!316 = !DIFile(filename: "./include/linux/seqlock.h", directory: "/home/swb/ldr-linux")
!317 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seqcount", file: !316, line: 48, size: 32, elements: !318)
!318 = !{!319}
!319 = !DIDerivedType(tag: DW_TAG_member, name: "sequence", scope: !317, file: !316, line: 49, baseType: !7, size: 32)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "d_hash", scope: !311, file: !308, line: 94, baseType: !321, size: 64, offset: 64)
!321 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hlist_bl_node", file: !322, line: 38, size: 64, elements: !323)
!322 = !DIFile(filename: "./include/linux/list_bl.h", directory: "/home/swb/ldr-linux")
!323 = !{!324, !326}
!324 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !321, file: !322, line: 39, baseType: !325, size: 32)
!325 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !321, size: 32)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "pprev", scope: !321, file: !322, line: 39, baseType: !327, size: 32, offset: 32)
!327 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !325, size: 32)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "d_parent", scope: !311, file: !308, line: 95, baseType: !310, size: 32, offset: 128)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "d_name", scope: !311, file: !308, line: 96, baseType: !330, size: 128, offset: 192)
!330 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "qstr", file: !308, line: 47, size: 128, elements: !331)
!331 = !{!332, !343}
!332 = !DIDerivedType(tag: DW_TAG_member, scope: !330, file: !308, line: 48, baseType: !333, size: 64)
!333 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !330, file: !308, line: 48, size: 64, elements: !334)
!334 = !{!335, !340}
!335 = !DIDerivedType(tag: DW_TAG_member, scope: !333, file: !308, line: 49, baseType: !336, size: 64)
!336 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !333, file: !308, line: 49, size: 64, elements: !337)
!337 = !{!338, !339}
!338 = !DIDerivedType(tag: DW_TAG_member, name: "hash", scope: !336, file: !308, line: 50, baseType: !163, size: 32)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !336, file: !308, line: 50, baseType: !163, size: 32, offset: 32)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "hash_len", scope: !333, file: !308, line: 52, baseType: !341, size: 64)
!341 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !164, line: 26, baseType: !342)
!342 = !DIBasicType(name: "long long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !330, file: !308, line: 54, baseType: !344, size: 32, offset: 64)
!344 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !345, size: 32)
!345 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !346)
!346 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "d_inode", scope: !311, file: !308, line: 97, baseType: !348, size: 32, offset: 320)
!348 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !349, size: 32)
!349 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "inode", file: !36, line: 572, size: 2752, elements: !350)
!350 = !{!351, !352, !353, !361, !368, !369, !372, !373, !542, !2767, !2768, !2769, !2775, !2776, !2777, !2778, !2779, !2780, !2781, !2782, !2783, !2784, !2785, !2786, !2787, !2788, !2789, !2790, !2791, !2792, !2793, !2794, !2795, !2800, !2801, !2802, !2803, !2804, !3021, !3029, !3030, !3031, !3041, !3042, !3043, !3046}
!351 = !DIDerivedType(tag: DW_TAG_member, name: "i_mode", scope: !349, file: !36, line: 573, baseType: !270, size: 16)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "i_opflags", scope: !349, file: !36, line: 574, baseType: !271, size: 16, offset: 16)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "i_uid", scope: !349, file: !36, line: 575, baseType: !354, size: 32, offset: 32)
!354 = !DIDerivedType(tag: DW_TAG_typedef, name: "kuid_t", file: !355, line: 23, baseType: !356)
!355 = !DIFile(filename: "./include/linux/uidgid.h", directory: "/home/swb/ldr-linux")
!356 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !355, line: 21, size: 32, elements: !357)
!357 = !{!358}
!358 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !356, file: !355, line: 22, baseType: !359, size: 32)
!359 = !DIDerivedType(tag: DW_TAG_typedef, name: "uid_t", file: !144, line: 32, baseType: !360)
!360 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_uid32_t", file: !202, line: 49, baseType: !7)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "i_gid", scope: !349, file: !36, line: 576, baseType: !362, size: 32, offset: 64)
!362 = !DIDerivedType(tag: DW_TAG_typedef, name: "kgid_t", file: !355, line: 28, baseType: !363)
!363 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !355, line: 26, size: 32, elements: !364)
!364 = !{!365}
!365 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !363, file: !355, line: 27, baseType: !366, size: 32)
!366 = !DIDerivedType(tag: DW_TAG_typedef, name: "gid_t", file: !144, line: 33, baseType: !367)
!367 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_gid32_t", file: !202, line: 50, baseType: !7)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "i_flags", scope: !349, file: !36, line: 577, baseType: !7, size: 32, offset: 96)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "i_acl", scope: !349, file: !36, line: 580, baseType: !370, size: 32, offset: 128)
!370 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !371, size: 32)
!371 = !DICompositeType(tag: DW_TAG_structure_type, name: "posix_acl", file: !36, line: 543, flags: DIFlagFwdDecl)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "i_default_acl", scope: !349, file: !36, line: 581, baseType: !370, size: 32, offset: 160)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "i_op", scope: !349, file: !36, line: 584, baseType: !374, size: 32, offset: 192)
!374 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !375, size: 32)
!375 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !376)
!376 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "inode_operations", file: !36, line: 1735, size: 1024, align: 512, elements: !377)
!377 = !{!378, !382, !395, !399, !403, !407, !411, !415, !419, !423, !427, !428, !436, !440, !467, !495, !499, !527, !532, !537, !538}
!378 = !DIDerivedType(tag: DW_TAG_member, name: "lookup", scope: !376, file: !36, line: 1736, baseType: !379, size: 32)
!379 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !380, size: 32)
!380 = !DISubroutineType(types: !381)
!381 = !{!310, !348, !310, !7}
!382 = !DIDerivedType(tag: DW_TAG_member, name: "get_link", scope: !376, file: !36, line: 1737, baseType: !383, size: 32, offset: 32)
!383 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !384, size: 32)
!384 = !DISubroutineType(types: !385)
!385 = !{!157, !310, !348, !386}
!386 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !387, size: 32)
!387 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "delayed_call", file: !388, line: 10, size: 64, elements: !389)
!388 = !DIFile(filename: "./include/linux/delayed_call.h", directory: "/home/swb/ldr-linux")
!389 = !{!390, !394}
!390 = !DIDerivedType(tag: DW_TAG_member, name: "fn", scope: !387, file: !388, line: 11, baseType: !391, size: 32)
!391 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !392, size: 32)
!392 = !DISubroutineType(types: !393)
!393 = !{null, !199}
!394 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !387, file: !388, line: 12, baseType: !199, size: 32, offset: 32)
!395 = !DIDerivedType(tag: DW_TAG_member, name: "permission", scope: !376, file: !36, line: 1738, baseType: !396, size: 32, offset: 64)
!396 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !397, size: 32)
!397 = !DISubroutineType(types: !398)
!398 = !{!198, !348, !198}
!399 = !DIDerivedType(tag: DW_TAG_member, name: "get_acl", scope: !376, file: !36, line: 1739, baseType: !400, size: 32, offset: 96)
!400 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !401, size: 32)
!401 = !DISubroutineType(types: !402)
!402 = !{!370, !348, !198}
!403 = !DIDerivedType(tag: DW_TAG_member, name: "readlink", scope: !376, file: !36, line: 1741, baseType: !404, size: 32, offset: 128)
!404 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !405, size: 32)
!405 = !DISubroutineType(types: !406)
!406 = !{!198, !310, !254, !198}
!407 = !DIDerivedType(tag: DW_TAG_member, name: "create", scope: !376, file: !36, line: 1743, baseType: !408, size: 32, offset: 160)
!408 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !409, size: 32)
!409 = !DISubroutineType(types: !410)
!410 = !{!198, !348, !310, !270, !186}
!411 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !376, file: !36, line: 1744, baseType: !412, size: 32, offset: 192)
!412 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !413, size: 32)
!413 = !DISubroutineType(types: !414)
!414 = !{!198, !310, !348, !310}
!415 = !DIDerivedType(tag: DW_TAG_member, name: "unlink", scope: !376, file: !36, line: 1745, baseType: !416, size: 32, offset: 224)
!416 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !417, size: 32)
!417 = !DISubroutineType(types: !418)
!418 = !{!198, !348, !310}
!419 = !DIDerivedType(tag: DW_TAG_member, name: "symlink", scope: !376, file: !36, line: 1746, baseType: !420, size: 32, offset: 256)
!420 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !421, size: 32)
!421 = !DISubroutineType(types: !422)
!422 = !{!198, !348, !310, !157}
!423 = !DIDerivedType(tag: DW_TAG_member, name: "mkdir", scope: !376, file: !36, line: 1747, baseType: !424, size: 32, offset: 288)
!424 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !425, size: 32)
!425 = !DISubroutineType(types: !426)
!426 = !{!198, !348, !310, !270}
!427 = !DIDerivedType(tag: DW_TAG_member, name: "rmdir", scope: !376, file: !36, line: 1748, baseType: !416, size: 32, offset: 320)
!428 = !DIDerivedType(tag: DW_TAG_member, name: "mknod", scope: !376, file: !36, line: 1749, baseType: !429, size: 32, offset: 352)
!429 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !430, size: 32)
!430 = !DISubroutineType(types: !431)
!431 = !{!198, !348, !310, !270, !432}
!432 = !DIDerivedType(tag: DW_TAG_typedef, name: "dev_t", file: !144, line: 16, baseType: !433)
!433 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_dev_t", file: !144, line: 13, baseType: !434)
!434 = !DIDerivedType(tag: DW_TAG_typedef, name: "__u32", file: !435, line: 27, baseType: !7)
!435 = !DIFile(filename: "./include/uapi/asm-generic/int-ll64.h", directory: "/home/swb/ldr-linux")
!436 = !DIDerivedType(tag: DW_TAG_member, name: "rename", scope: !376, file: !36, line: 1750, baseType: !437, size: 32, offset: 384)
!437 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !438, size: 32)
!438 = !DISubroutineType(types: !439)
!439 = !{!198, !348, !310, !348, !310, !7}
!440 = !DIDerivedType(tag: DW_TAG_member, name: "setattr", scope: !376, file: !36, line: 1752, baseType: !441, size: 32, offset: 416)
!441 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !442, size: 32)
!442 = !DISubroutineType(types: !443)
!443 = !{!198, !310, !444}
!444 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !445, size: 32)
!445 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "iattr", file: !36, line: 204, size: 448, elements: !446)
!446 = !{!447, !448, !449, !450, !451, !455, !464, !465, !466}
!447 = !DIDerivedType(tag: DW_TAG_member, name: "ia_valid", scope: !445, file: !36, line: 205, baseType: !7, size: 32)
!448 = !DIDerivedType(tag: DW_TAG_member, name: "ia_mode", scope: !445, file: !36, line: 206, baseType: !270, size: 16, offset: 32)
!449 = !DIDerivedType(tag: DW_TAG_member, name: "ia_uid", scope: !445, file: !36, line: 207, baseType: !354, size: 32, offset: 64)
!450 = !DIDerivedType(tag: DW_TAG_member, name: "ia_gid", scope: !445, file: !36, line: 208, baseType: !362, size: 32, offset: 96)
!451 = !DIDerivedType(tag: DW_TAG_member, name: "ia_size", scope: !445, file: !36, line: 209, baseType: !452, size: 64, offset: 128)
!452 = !DIDerivedType(tag: DW_TAG_typedef, name: "loff_t", file: !144, line: 46, baseType: !453)
!453 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_loff_t", file: !202, line: 88, baseType: !454)
!454 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!455 = !DIDerivedType(tag: DW_TAG_member, name: "ia_atime", scope: !445, file: !36, line: 210, baseType: !456, size: 64, offset: 192)
!456 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timespec", file: !457, line: 10, size: 64, elements: !458)
!457 = !DIFile(filename: "./include/uapi/linux/time.h", directory: "/home/swb/ldr-linux")
!458 = !{!459, !463}
!459 = !DIDerivedType(tag: DW_TAG_member, name: "tv_sec", scope: !456, file: !457, line: 11, baseType: !460, size: 32)
!460 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_time_t", file: !202, line: 89, baseType: !461)
!461 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_long_t", file: !202, line: 15, baseType: !462)
!462 = !DIBasicType(name: "long int", size: 32, encoding: DW_ATE_signed)
!463 = !DIDerivedType(tag: DW_TAG_member, name: "tv_nsec", scope: !456, file: !457, line: 12, baseType: !462, size: 32, offset: 32)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "ia_mtime", scope: !445, file: !36, line: 211, baseType: !456, size: 64, offset: 256)
!465 = !DIDerivedType(tag: DW_TAG_member, name: "ia_ctime", scope: !445, file: !36, line: 212, baseType: !456, size: 64, offset: 320)
!466 = !DIDerivedType(tag: DW_TAG_member, name: "ia_file", scope: !445, file: !36, line: 219, baseType: !280, size: 32, offset: 384)
!467 = !DIDerivedType(tag: DW_TAG_member, name: "getattr", scope: !376, file: !36, line: 1753, baseType: !468, size: 32, offset: 448)
!468 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !469, size: 32)
!469 = !DISubroutineType(types: !470)
!470 = !{!198, !471, !473, !163, !7}
!471 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !472, size: 32)
!472 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !302)
!473 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !474, size: 32)
!474 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kstat", file: !475, line: 24, size: 832, elements: !476)
!475 = !DIFile(filename: "./include/linux/stat.h", directory: "/home/swb/ldr-linux")
!476 = !{!477, !478, !479, !480, !482, !483, !484, !485, !486, !487, !488, !489, !490, !491, !492, !493, !494}
!477 = !DIDerivedType(tag: DW_TAG_member, name: "result_mask", scope: !474, file: !475, line: 25, baseType: !163, size: 32)
!478 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !474, file: !475, line: 26, baseType: !270, size: 16, offset: 32)
!479 = !DIDerivedType(tag: DW_TAG_member, name: "nlink", scope: !474, file: !475, line: 27, baseType: !7, size: 32, offset: 64)
!480 = !DIDerivedType(tag: DW_TAG_member, name: "blksize", scope: !474, file: !475, line: 28, baseType: !481, size: 32, offset: 96)
!481 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !144, line: 109, baseType: !434)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "attributes", scope: !474, file: !475, line: 29, baseType: !341, size: 64, offset: 128)
!483 = !DIDerivedType(tag: DW_TAG_member, name: "attributes_mask", scope: !474, file: !475, line: 30, baseType: !341, size: 64, offset: 192)
!484 = !DIDerivedType(tag: DW_TAG_member, name: "ino", scope: !474, file: !475, line: 38, baseType: !341, size: 64, offset: 256)
!485 = !DIDerivedType(tag: DW_TAG_member, name: "dev", scope: !474, file: !475, line: 39, baseType: !432, size: 32, offset: 320)
!486 = !DIDerivedType(tag: DW_TAG_member, name: "rdev", scope: !474, file: !475, line: 40, baseType: !432, size: 32, offset: 352)
!487 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !474, file: !475, line: 41, baseType: !354, size: 32, offset: 384)
!488 = !DIDerivedType(tag: DW_TAG_member, name: "gid", scope: !474, file: !475, line: 42, baseType: !362, size: 32, offset: 416)
!489 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !474, file: !475, line: 43, baseType: !452, size: 64, offset: 448)
!490 = !DIDerivedType(tag: DW_TAG_member, name: "atime", scope: !474, file: !475, line: 44, baseType: !456, size: 64, offset: 512)
!491 = !DIDerivedType(tag: DW_TAG_member, name: "mtime", scope: !474, file: !475, line: 45, baseType: !456, size: 64, offset: 576)
!492 = !DIDerivedType(tag: DW_TAG_member, name: "ctime", scope: !474, file: !475, line: 46, baseType: !456, size: 64, offset: 640)
!493 = !DIDerivedType(tag: DW_TAG_member, name: "btime", scope: !474, file: !475, line: 47, baseType: !456, size: 64, offset: 704)
!494 = !DIDerivedType(tag: DW_TAG_member, name: "blocks", scope: !474, file: !475, line: 48, baseType: !341, size: 64, offset: 768)
!495 = !DIDerivedType(tag: DW_TAG_member, name: "listxattr", scope: !376, file: !36, line: 1754, baseType: !496, size: 32, offset: 480)
!496 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !497, size: 32)
!497 = !DISubroutineType(types: !498)
!498 = !{!278, !310, !254, !200}
!499 = !DIDerivedType(tag: DW_TAG_member, name: "fiemap", scope: !376, file: !36, line: 1755, baseType: !500, size: 32, offset: 512)
!500 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !501, size: 32)
!501 = !DISubroutineType(types: !502)
!502 = !{!198, !348, !503, !341, !341}
!503 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !504, size: 32)
!504 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fiemap_extent_info", file: !36, line: 1623, size: 128, elements: !505)
!505 = !{!506, !507, !508, !509}
!506 = !DIDerivedType(tag: DW_TAG_member, name: "fi_flags", scope: !504, file: !36, line: 1624, baseType: !7, size: 32)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "fi_extents_mapped", scope: !504, file: !36, line: 1625, baseType: !7, size: 32, offset: 32)
!508 = !DIDerivedType(tag: DW_TAG_member, name: "fi_extents_max", scope: !504, file: !36, line: 1626, baseType: !7, size: 32, offset: 64)
!509 = !DIDerivedType(tag: DW_TAG_member, name: "fi_extents_start", scope: !504, file: !36, line: 1627, baseType: !510, size: 32, offset: 96)
!510 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !511, size: 32)
!511 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fiemap_extent", file: !512, line: 17, size: 448, elements: !513)
!512 = !DIFile(filename: "./include/uapi/linux/fiemap.h", directory: "/home/swb/ldr-linux")
!513 = !{!514, !516, !517, !518, !522, !523}
!514 = !DIDerivedType(tag: DW_TAG_member, name: "fe_logical", scope: !511, file: !512, line: 18, baseType: !515, size: 64)
!515 = !DIDerivedType(tag: DW_TAG_typedef, name: "__u64", file: !435, line: 31, baseType: !342)
!516 = !DIDerivedType(tag: DW_TAG_member, name: "fe_physical", scope: !511, file: !512, line: 20, baseType: !515, size: 64, offset: 64)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "fe_length", scope: !511, file: !512, line: 22, baseType: !515, size: 64, offset: 128)
!518 = !DIDerivedType(tag: DW_TAG_member, name: "fe_reserved64", scope: !511, file: !512, line: 23, baseType: !519, size: 128, offset: 192)
!519 = !DICompositeType(tag: DW_TAG_array_type, baseType: !515, size: 128, elements: !520)
!520 = !{!521}
!521 = !DISubrange(count: 2)
!522 = !DIDerivedType(tag: DW_TAG_member, name: "fe_flags", scope: !511, file: !512, line: 24, baseType: !434, size: 32, offset: 320)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "fe_reserved", scope: !511, file: !512, line: 25, baseType: !524, size: 96, offset: 352)
!524 = !DICompositeType(tag: DW_TAG_array_type, baseType: !434, size: 96, elements: !525)
!525 = !{!526}
!526 = !DISubrange(count: 3)
!527 = !DIDerivedType(tag: DW_TAG_member, name: "update_time", scope: !376, file: !36, line: 1757, baseType: !528, size: 32, offset: 544)
!528 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !529, size: 32)
!529 = !DISubroutineType(types: !530)
!530 = !{!198, !348, !531, !198}
!531 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !456, size: 32)
!532 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_open", scope: !376, file: !36, line: 1758, baseType: !533, size: 32, offset: 576)
!533 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !534, size: 32)
!534 = !DISubroutineType(types: !535)
!535 = !{!198, !348, !310, !280, !7, !270, !536}
!536 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !198, size: 32)
!537 = !DIDerivedType(tag: DW_TAG_member, name: "tmpfile", scope: !376, file: !36, line: 1761, baseType: !424, size: 32, offset: 608)
!538 = !DIDerivedType(tag: DW_TAG_member, name: "set_acl", scope: !376, file: !36, line: 1762, baseType: !539, size: 32, offset: 640)
!539 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !540, size: 32)
!540 = !DISubroutineType(types: !541)
!541 = !{!198, !348, !370, !198}
!542 = !DIDerivedType(tag: DW_TAG_member, name: "i_sb", scope: !349, file: !36, line: 585, baseType: !543, size: 32, offset: 224)
!543 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !544, size: 32)
!544 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "super_block", file: !36, line: 1340, size: 7680, elements: !545)
!545 = !{!546, !552, !553, !554, !555, !556, !2250, !2381, !2421, !2504, !2508, !2509, !2510, !2511, !2512, !2513, !2514, !2515, !2520, !2524, !2528, !2529, !2562, !2563, !2566, !2567, !2568, !2609, !2636, !2638, !2646, !2647, !2648, !2650, !2651, !2652, !2653, !2712, !2713, !2728, !2729, !2730, !2733, !2734, !2735, !2758, !2759, !2760, !2761, !2762, !2763, !2764, !2765, !2766}
!546 = !DIDerivedType(tag: DW_TAG_member, name: "s_list", scope: !544, file: !36, line: 1341, baseType: !547, size: 64)
!547 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_head", file: !144, line: 185, size: 64, elements: !548)
!548 = !{!549, !551}
!549 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !547, file: !144, line: 186, baseType: !550, size: 32)
!550 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !547, size: 32)
!551 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !547, file: !144, line: 186, baseType: !550, size: 32, offset: 32)
!552 = !DIDerivedType(tag: DW_TAG_member, name: "s_dev", scope: !544, file: !36, line: 1342, baseType: !432, size: 32, offset: 64)
!553 = !DIDerivedType(tag: DW_TAG_member, name: "s_blocksize_bits", scope: !544, file: !36, line: 1343, baseType: !346, size: 8, offset: 96)
!554 = !DIDerivedType(tag: DW_TAG_member, name: "s_blocksize", scope: !544, file: !36, line: 1344, baseType: !259, size: 32, offset: 128)
!555 = !DIDerivedType(tag: DW_TAG_member, name: "s_maxbytes", scope: !544, file: !36, line: 1345, baseType: !452, size: 64, offset: 192)
!556 = !DIDerivedType(tag: DW_TAG_member, name: "s_type", scope: !544, file: !36, line: 1346, baseType: !557, size: 32, offset: 256)
!557 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !558, size: 32)
!558 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_system_type", file: !36, line: 2073, size: 224, elements: !559)
!559 = !{!560, !561, !562, !566, !570, !2238, !2239, !2240, !2243, !2244, !2245, !2247, !2248, !2249}
!560 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !558, file: !36, line: 2074, baseType: !157, size: 32)
!561 = !DIDerivedType(tag: DW_TAG_member, name: "fs_flags", scope: !558, file: !36, line: 2075, baseType: !198, size: 32, offset: 32)
!562 = !DIDerivedType(tag: DW_TAG_member, name: "mount", scope: !558, file: !36, line: 2081, baseType: !563, size: 32, offset: 64)
!563 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !564, size: 32)
!564 = !DISubroutineType(types: !565)
!565 = !{!310, !557, !198, !157, !199}
!566 = !DIDerivedType(tag: DW_TAG_member, name: "kill_sb", scope: !558, file: !36, line: 2083, baseType: !567, size: 32, offset: 96)
!567 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !568, size: 32)
!568 = !DISubroutineType(types: !569)
!569 = !{null, !543}
!570 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !558, file: !36, line: 2084, baseType: !571, size: 32, offset: 128)
!571 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !572, size: 32)
!572 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module", file: !13, line: 328, size: 4096, align: 512, elements: !573)
!573 = !{!574, !575, !576, !580, !2050, !2076, !2077, !2078, !2079, !2087, !2091, !2092, !2093, !2145, !2146, !2147, !2148, !2149, !2150, !2151, !2152, !2153, !2154, !2157, !2161, !2179, !2180, !2190, !2191, !2192, !2193, !2200, !2221, !2222, !2225, !2228, !2229, !2230, !2231, !2232, !2233, !2237}
!574 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !572, file: !13, line: 329, baseType: !12, size: 32)
!575 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !572, file: !13, line: 332, baseType: !547, size: 64, offset: 32)
!576 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !572, file: !13, line: 335, baseType: !577, size: 480, offset: 96)
!577 = !DICompositeType(tag: DW_TAG_array_type, baseType: !159, size: 480, elements: !578)
!578 = !{!579}
!579 = !DISubrange(count: 60)
!580 = !DIDerivedType(tag: DW_TAG_member, name: "mkobj", scope: !572, file: !13, line: 338, baseType: !581, size: 416, offset: 576)
!581 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_kobject", file: !13, line: 42, size: 416, elements: !582)
!582 = !{!583, !2044, !2045, !2046, !2049}
!583 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !581, file: !13, line: 43, baseType: !584, size: 288)
!584 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobject", file: !585, line: 65, size: 288, elements: !586)
!585 = !DIFile(filename: "./include/linux/kobject.h", directory: "/home/swb/ldr-linux")
!586 = !{!587, !588, !589, !591, !658, !716, !2034, !2039, !2040, !2041, !2042, !2043}
!587 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !584, file: !585, line: 66, baseType: !157, size: 32)
!588 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !584, file: !585, line: 67, baseType: !547, size: 64, offset: 32)
!589 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !584, file: !585, line: 68, baseType: !590, size: 32, offset: 96)
!590 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !584, size: 32)
!591 = !DIDerivedType(tag: DW_TAG_member, name: "kset", scope: !584, file: !585, line: 69, baseType: !592, size: 32, offset: 128)
!592 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !593, size: 32)
!593 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kset", file: !585, line: 189, size: 416, elements: !594)
!594 = !{!595, !596, !622, !623}
!595 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !593, file: !585, line: 190, baseType: !547, size: 64)
!596 = !DIDerivedType(tag: DW_TAG_member, name: "list_lock", scope: !593, file: !585, line: 191, baseType: !597, size: 32, offset: 64)
!597 = !DIDerivedType(tag: DW_TAG_typedef, name: "spinlock_t", file: !598, line: 76, baseType: !599)
!598 = !DIFile(filename: "./include/linux/spinlock_types.h", directory: "/home/swb/ldr-linux")
!599 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "spinlock", file: !598, line: 64, size: 32, elements: !600)
!600 = !{!601}
!601 = !DIDerivedType(tag: DW_TAG_member, scope: !599, file: !598, line: 65, baseType: !602, size: 32)
!602 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !599, file: !598, line: 65, size: 32, elements: !603)
!603 = !{!604}
!604 = !DIDerivedType(tag: DW_TAG_member, name: "rlock", scope: !602, file: !598, line: 66, baseType: !605, size: 32)
!605 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "raw_spinlock", file: !598, line: 20, size: 32, elements: !606)
!606 = !{!607}
!607 = !DIDerivedType(tag: DW_TAG_member, name: "raw_lock", scope: !605, file: !598, line: 21, baseType: !608, size: 32)
!608 = !DIDerivedType(tag: DW_TAG_typedef, name: "arch_spinlock_t", file: !609, line: 24, baseType: !610)
!609 = !DIFile(filename: "./arch/arm/include/asm/spinlock_types.h", directory: "/home/swb/ldr-linux")
!610 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !609, line: 11, size: 32, elements: !611)
!611 = !{!612}
!612 = !DIDerivedType(tag: DW_TAG_member, scope: !610, file: !609, line: 12, baseType: !613, size: 32)
!613 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !610, file: !609, line: 12, size: 32, elements: !614)
!614 = !{!615, !616}
!615 = !DIDerivedType(tag: DW_TAG_member, name: "slock", scope: !613, file: !609, line: 13, baseType: !163, size: 32)
!616 = !DIDerivedType(tag: DW_TAG_member, name: "tickets", scope: !613, file: !609, line: 22, baseType: !617, size: 32)
!617 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__raw_tickets", file: !609, line: 14, size: 32, elements: !618)
!618 = !{!619, !621}
!619 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !617, file: !609, line: 19, baseType: !620, size: 16)
!620 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !164, line: 20, baseType: !271)
!621 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !617, file: !609, line: 20, baseType: !620, size: 16, offset: 16)
!622 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !593, file: !585, line: 192, baseType: !584, size: 288, offset: 96)
!623 = !DIDerivedType(tag: DW_TAG_member, name: "uevent_ops", scope: !593, file: !585, line: 193, baseType: !624, size: 32, offset: 384)
!624 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !625, size: 32)
!625 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !626)
!626 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kset_uevent_ops", file: !585, line: 153, size: 96, elements: !627)
!627 = !{!628, !633, !638}
!628 = !DIDerivedType(tag: DW_TAG_member, name: "filter", scope: !626, file: !585, line: 154, baseType: !629, size: 32)
!629 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !630)
!630 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !631, size: 32)
!631 = !DISubroutineType(types: !632)
!632 = !{!198, !592, !590}
!633 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !626, file: !585, line: 155, baseType: !634, size: 32, offset: 32)
!634 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !635)
!635 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !636, size: 32)
!636 = !DISubroutineType(types: !637)
!637 = !{!157, !592, !590}
!638 = !DIDerivedType(tag: DW_TAG_member, name: "uevent", scope: !626, file: !585, line: 156, baseType: !639, size: 32, offset: 64)
!639 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !640)
!640 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !641, size: 32)
!641 = !DISubroutineType(types: !642)
!642 = !{!198, !592, !590, !643}
!643 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !644, size: 32)
!644 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_uevent_env", file: !585, line: 145, size: 17568, elements: !645)
!645 = !{!646, !648, !652, !653, !657}
!646 = !DIDerivedType(tag: DW_TAG_member, name: "argv", scope: !644, file: !585, line: 146, baseType: !647, size: 96)
!647 = !DICompositeType(tag: DW_TAG_array_type, baseType: !254, size: 96, elements: !525)
!648 = !DIDerivedType(tag: DW_TAG_member, name: "envp", scope: !644, file: !585, line: 147, baseType: !649, size: 1024, offset: 96)
!649 = !DICompositeType(tag: DW_TAG_array_type, baseType: !254, size: 1024, elements: !650)
!650 = !{!651}
!651 = !DISubrange(count: 32)
!652 = !DIDerivedType(tag: DW_TAG_member, name: "envp_idx", scope: !644, file: !585, line: 148, baseType: !198, size: 32, offset: 1120)
!653 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !644, file: !585, line: 149, baseType: !654, size: 16384, offset: 1152)
!654 = !DICompositeType(tag: DW_TAG_array_type, baseType: !159, size: 16384, elements: !655)
!655 = !{!656}
!656 = !DISubrange(count: 2048)
!657 = !DIDerivedType(tag: DW_TAG_member, name: "buflen", scope: !644, file: !585, line: 150, baseType: !198, size: 32, offset: 17536)
!658 = !DIDerivedType(tag: DW_TAG_member, name: "ktype", scope: !584, file: !585, line: 70, baseType: !659, size: 32, offset: 160)
!659 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !660, size: 32)
!660 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_type", file: !585, line: 137, size: 160, elements: !661)
!661 = !{!662, !666, !680, !682, !712}
!662 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !660, file: !585, line: 138, baseType: !663, size: 32)
!663 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !664, size: 32)
!664 = !DISubroutineType(types: !665)
!665 = !{null, !590}
!666 = !DIDerivedType(tag: DW_TAG_member, name: "sysfs_ops", scope: !660, file: !585, line: 139, baseType: !667, size: 32, offset: 32)
!667 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !668, size: 32)
!668 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !669)
!669 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sysfs_ops", file: !263, line: 216, size: 64, elements: !670)
!670 = !{!671, !676}
!671 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !669, file: !263, line: 217, baseType: !672, size: 32)
!672 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !673, size: 32)
!673 = !DISubroutineType(types: !674)
!674 = !{!278, !590, !675, !254}
!675 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !266, size: 32)
!676 = !DIDerivedType(tag: DW_TAG_member, name: "store", scope: !669, file: !263, line: 218, baseType: !677, size: 32, offset: 32)
!677 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !678, size: 32)
!678 = !DISubroutineType(types: !679)
!679 = !{!278, !590, !675, !157, !200}
!680 = !DIDerivedType(tag: DW_TAG_member, name: "default_attrs", scope: !660, file: !585, line: 140, baseType: !681, size: 32, offset: 64)
!681 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !675, size: 32)
!682 = !DIDerivedType(tag: DW_TAG_member, name: "child_ns_type", scope: !660, file: !585, line: 141, baseType: !683, size: 32, offset: 96)
!683 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !684, size: 32)
!684 = !DISubroutineType(types: !685)
!685 = !{!686, !590}
!686 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !687, size: 32)
!687 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !688)
!688 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_ns_type_operations", file: !6, line: 40, size: 192, elements: !689)
!689 = !{!690, !691, !695, !699, !707, !711}
!690 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !688, file: !6, line: 41, baseType: !5, size: 32)
!691 = !DIDerivedType(tag: DW_TAG_member, name: "current_may_mount", scope: !688, file: !6, line: 42, baseType: !692, size: 32, offset: 32)
!692 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !693, size: 32)
!693 = !DISubroutineType(types: !694)
!694 = !{!186}
!695 = !DIDerivedType(tag: DW_TAG_member, name: "grab_current_ns", scope: !688, file: !6, line: 43, baseType: !696, size: 32, offset: 64)
!696 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !697, size: 32)
!697 = !DISubroutineType(types: !698)
!698 = !{!199}
!699 = !DIDerivedType(tag: DW_TAG_member, name: "netlink_ns", scope: !688, file: !6, line: 44, baseType: !700, size: 32, offset: 96)
!700 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !701, size: 32)
!701 = !DISubroutineType(types: !702)
!702 = !{!703, !705}
!703 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !704, size: 32)
!704 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!705 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !706, size: 32)
!706 = !DICompositeType(tag: DW_TAG_structure_type, name: "sock", file: !6, line: 20, flags: DIFlagFwdDecl)
!707 = !DIDerivedType(tag: DW_TAG_member, name: "initial_ns", scope: !688, file: !6, line: 45, baseType: !708, size: 32, offset: 128)
!708 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !709, size: 32)
!709 = !DISubroutineType(types: !710)
!710 = !{!703}
!711 = !DIDerivedType(tag: DW_TAG_member, name: "drop_ns", scope: !688, file: !6, line: 46, baseType: !391, size: 32, offset: 160)
!712 = !DIDerivedType(tag: DW_TAG_member, name: "namespace", scope: !660, file: !585, line: 142, baseType: !713, size: 32, offset: 128)
!713 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !714, size: 32)
!714 = !DISubroutineType(types: !715)
!715 = !{!703, !590}
!716 = !DIDerivedType(tag: DW_TAG_member, name: "sd", scope: !584, file: !585, line: 71, baseType: !717, size: 32, offset: 192)
!717 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !718, size: 32)
!718 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_node", file: !719, line: 128, size: 704, elements: !720)
!719 = !DIFile(filename: "./include/linux/kernfs.h", directory: "/home/swb/ldr-linux")
!720 = !{!721, !726, !727, !728, !729, !737, !738, !739, !2019, !2020, !2029, !2030, !2031}
!721 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !718, file: !719, line: 129, baseType: !722, size: 32)
!722 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_t", file: !144, line: 177, baseType: !723)
!723 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !144, line: 175, size: 32, elements: !724)
!724 = !{!725}
!725 = !DIDerivedType(tag: DW_TAG_member, name: "counter", scope: !723, file: !144, line: 176, baseType: !198, size: 32)
!726 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !718, file: !719, line: 130, baseType: !722, size: 32, offset: 32)
!727 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !718, file: !719, line: 140, baseType: !717, size: 32, offset: 64)
!728 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !718, file: !719, line: 141, baseType: !157, size: 32, offset: 96)
!729 = !DIDerivedType(tag: DW_TAG_member, name: "rb", scope: !718, file: !719, line: 143, baseType: !730, size: 96, align: 32, offset: 128)
!730 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rb_node", file: !731, line: 36, size: 96, align: 32, elements: !732)
!731 = !DIFile(filename: "./include/linux/rbtree.h", directory: "/home/swb/ldr-linux")
!732 = !{!733, !734, !736}
!733 = !DIDerivedType(tag: DW_TAG_member, name: "__rb_parent_color", scope: !730, file: !731, line: 37, baseType: !259, size: 32)
!734 = !DIDerivedType(tag: DW_TAG_member, name: "rb_right", scope: !730, file: !731, line: 38, baseType: !735, size: 32, offset: 32)
!735 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !730, size: 32)
!736 = !DIDerivedType(tag: DW_TAG_member, name: "rb_left", scope: !730, file: !731, line: 39, baseType: !735, size: 32, offset: 64)
!737 = !DIDerivedType(tag: DW_TAG_member, name: "ns", scope: !718, file: !719, line: 145, baseType: !703, size: 32, offset: 224)
!738 = !DIDerivedType(tag: DW_TAG_member, name: "hash", scope: !718, file: !719, line: 146, baseType: !7, size: 32, offset: 256)
!739 = !DIDerivedType(tag: DW_TAG_member, scope: !718, file: !719, line: 147, baseType: !740, size: 192, offset: 320)
!740 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !718, file: !719, line: 147, size: 192, elements: !741)
!741 = !{!742, !879, !883}
!742 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !740, file: !719, line: 148, baseType: !743, size: 96)
!743 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_dir", file: !719, line: 81, size: 96, elements: !744)
!744 = !{!745, !746, !750}
!745 = !DIDerivedType(tag: DW_TAG_member, name: "subdirs", scope: !743, file: !719, line: 82, baseType: !259, size: 32)
!746 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !743, file: !719, line: 84, baseType: !747, size: 32, offset: 32)
!747 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rb_root", file: !731, line: 43, size: 32, elements: !748)
!748 = !{!749}
!749 = !DIDerivedType(tag: DW_TAG_member, name: "rb_node", scope: !747, file: !731, line: 44, baseType: !735, size: 32)
!750 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !743, file: !719, line: 90, baseType: !751, size: 32, offset: 64)
!751 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !752, size: 32)
!752 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_root", file: !719, line: 181, size: 384, elements: !753)
!753 = !{!754, !755, !756, !789, !790, !871, !872}
!754 = !DIDerivedType(tag: DW_TAG_member, name: "kn", scope: !752, file: !719, line: 183, baseType: !717, size: 32)
!755 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !752, file: !719, line: 184, baseType: !7, size: 32, offset: 32)
!756 = !DIDerivedType(tag: DW_TAG_member, name: "ino_idr", scope: !752, file: !719, line: 187, baseType: !757, size: 96, offset: 64)
!757 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "idr", file: !758, line: 19, size: 96, elements: !759)
!758 = !DIFile(filename: "./include/linux/idr.h", directory: "/home/swb/ldr-linux")
!759 = !{!760, !788}
!760 = !DIDerivedType(tag: DW_TAG_member, name: "idr_rt", scope: !757, file: !758, line: 20, baseType: !761, size: 64)
!761 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "radix_tree_root", file: !762, line: 112, size: 64, elements: !763)
!762 = !DIFile(filename: "./include/linux/radix-tree.h", directory: "/home/swb/ldr-linux")
!763 = !{!764, !765}
!764 = !DIDerivedType(tag: DW_TAG_member, name: "gfp_mask", scope: !761, file: !762, line: 113, baseType: !143, size: 32)
!765 = !DIDerivedType(tag: DW_TAG_member, name: "rnode", scope: !761, file: !762, line: 114, baseType: !766, size: 32, offset: 32)
!766 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !767, size: 32)
!767 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "radix_tree_node", file: !762, line: 93, size: 2400, elements: !768)
!768 = !{!769, !770, !771, !772, !773, !774, !776, !781, !785}
!769 = !DIDerivedType(tag: DW_TAG_member, name: "shift", scope: !767, file: !762, line: 94, baseType: !346, size: 8)
!770 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !767, file: !762, line: 95, baseType: !346, size: 8, offset: 8)
!771 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !767, file: !762, line: 96, baseType: !346, size: 8, offset: 16)
!772 = !DIDerivedType(tag: DW_TAG_member, name: "exceptional", scope: !767, file: !762, line: 97, baseType: !346, size: 8, offset: 24)
!773 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !767, file: !762, line: 98, baseType: !766, size: 32, offset: 32)
!774 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !767, file: !762, line: 99, baseType: !775, size: 32, offset: 64)
!775 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !761, size: 32)
!776 = !DIDerivedType(tag: DW_TAG_member, scope: !767, file: !762, line: 100, baseType: !777, size: 64, offset: 96)
!777 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !767, file: !762, line: 100, size: 64, elements: !778)
!778 = !{!779, !780}
!779 = !DIDerivedType(tag: DW_TAG_member, name: "private_list", scope: !777, file: !762, line: 101, baseType: !547, size: 64)
!780 = !DIDerivedType(tag: DW_TAG_member, name: "callback_head", scope: !777, file: !762, line: 102, baseType: !293, size: 64, align: 32)
!781 = !DIDerivedType(tag: DW_TAG_member, name: "slots", scope: !767, file: !762, line: 104, baseType: !782, size: 2048, offset: 160)
!782 = !DICompositeType(tag: DW_TAG_array_type, baseType: !199, size: 2048, elements: !783)
!783 = !{!784}
!784 = !DISubrange(count: 64)
!785 = !DIDerivedType(tag: DW_TAG_member, name: "tags", scope: !767, file: !762, line: 105, baseType: !786, size: 192, offset: 2208)
!786 = !DICompositeType(tag: DW_TAG_array_type, baseType: !259, size: 192, elements: !787)
!787 = !{!526, !521}
!788 = !DIDerivedType(tag: DW_TAG_member, name: "idr_next", scope: !757, file: !758, line: 21, baseType: !7, size: 32, offset: 64)
!789 = !DIDerivedType(tag: DW_TAG_member, name: "next_generation", scope: !752, file: !719, line: 188, baseType: !163, size: 32, offset: 160)
!790 = !DIDerivedType(tag: DW_TAG_member, name: "syscall_ops", scope: !752, file: !719, line: 189, baseType: !791, size: 32, offset: 192)
!791 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !792, size: 32)
!792 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_syscall_ops", file: !719, line: 168, size: 192, elements: !793)
!793 = !{!794, !798, !855, !859, !863, !867}
!794 = !DIDerivedType(tag: DW_TAG_member, name: "remount_fs", scope: !792, file: !719, line: 169, baseType: !795, size: 32)
!795 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !796, size: 32)
!796 = !DISubroutineType(types: !797)
!797 = !{!198, !751, !536, !254}
!798 = !DIDerivedType(tag: DW_TAG_member, name: "show_options", scope: !792, file: !719, line: 170, baseType: !799, size: 32, offset: 32)
!799 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !800, size: 32)
!800 = !DISubroutineType(types: !801)
!801 = !{!198, !802, !751}
!802 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !803, size: 32)
!803 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seq_file", file: !804, line: 16, size: 704, elements: !805)
!804 = !DIFile(filename: "./include/linux/seq_file.h", directory: "/home/swb/ldr-linux")
!805 = !{!806, !807, !808, !809, !810, !811, !812, !813, !814, !828, !850, !851, !854}
!806 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !803, file: !804, line: 17, baseType: !254, size: 32)
!807 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !803, file: !804, line: 18, baseType: !200, size: 32, offset: 32)
!808 = !DIDerivedType(tag: DW_TAG_member, name: "from", scope: !803, file: !804, line: 19, baseType: !200, size: 32, offset: 64)
!809 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !803, file: !804, line: 20, baseType: !200, size: 32, offset: 96)
!810 = !DIDerivedType(tag: DW_TAG_member, name: "pad_until", scope: !803, file: !804, line: 21, baseType: !200, size: 32, offset: 128)
!811 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !803, file: !804, line: 22, baseType: !452, size: 64, offset: 192)
!812 = !DIDerivedType(tag: DW_TAG_member, name: "read_pos", scope: !803, file: !804, line: 23, baseType: !452, size: 64, offset: 256)
!813 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !803, file: !804, line: 24, baseType: !341, size: 64, offset: 320)
!814 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !803, file: !804, line: 25, baseType: !815, size: 160, offset: 384)
!815 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mutex", file: !816, line: 54, size: 160, elements: !817)
!816 = !DIFile(filename: "./include/linux/mutex.h", directory: "/home/swb/ldr-linux")
!817 = !{!818, !821, !822, !827}
!818 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !815, file: !816, line: 55, baseType: !819, size: 32)
!819 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_long_t", file: !820, line: 31, baseType: !722)
!820 = !DIFile(filename: "./include/asm-generic/atomic-long.h", directory: "/home/swb/ldr-linux")
!821 = !DIDerivedType(tag: DW_TAG_member, name: "wait_lock", scope: !815, file: !816, line: 56, baseType: !597, size: 32, offset: 32)
!822 = !DIDerivedType(tag: DW_TAG_member, name: "osq", scope: !815, file: !816, line: 58, baseType: !823, size: 32, offset: 64)
!823 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "optimistic_spin_queue", file: !824, line: 15, size: 32, elements: !825)
!824 = !DIFile(filename: "./include/linux/osq_lock.h", directory: "/home/swb/ldr-linux")
!825 = !{!826}
!826 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !823, file: !824, line: 20, baseType: !722, size: 32)
!827 = !DIDerivedType(tag: DW_TAG_member, name: "wait_list", scope: !815, file: !816, line: 60, baseType: !547, size: 64, offset: 96)
!828 = !DIDerivedType(tag: DW_TAG_member, name: "op", scope: !803, file: !804, line: 26, baseType: !829, size: 32, offset: 544)
!829 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !830, size: 32)
!830 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !831)
!831 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seq_operations", file: !804, line: 32, size: 128, elements: !832)
!832 = !{!833, !838, !842, !846}
!833 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !831, file: !804, line: 33, baseType: !834, size: 32)
!834 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !835, size: 32)
!835 = !DISubroutineType(types: !836)
!836 = !{!199, !802, !837}
!837 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !452, size: 32)
!838 = !DIDerivedType(tag: DW_TAG_member, name: "stop", scope: !831, file: !804, line: 34, baseType: !839, size: 32, offset: 32)
!839 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !840, size: 32)
!840 = !DISubroutineType(types: !841)
!841 = !{null, !802, !199}
!842 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !831, file: !804, line: 35, baseType: !843, size: 32, offset: 64)
!843 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !844, size: 32)
!844 = !DISubroutineType(types: !845)
!845 = !{!199, !802, !199, !837}
!846 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !831, file: !804, line: 36, baseType: !847, size: 32, offset: 96)
!847 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !848, size: 32)
!848 = !DISubroutineType(types: !849)
!849 = !{!198, !802, !199}
!850 = !DIDerivedType(tag: DW_TAG_member, name: "poll_event", scope: !803, file: !804, line: 27, baseType: !198, size: 32, offset: 576)
!851 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !803, file: !804, line: 28, baseType: !852, size: 32, offset: 608)
!852 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !853, size: 32)
!853 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !281)
!854 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !803, file: !804, line: 29, baseType: !199, size: 32, offset: 640)
!855 = !DIDerivedType(tag: DW_TAG_member, name: "mkdir", scope: !792, file: !719, line: 172, baseType: !856, size: 32, offset: 64)
!856 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !857, size: 32)
!857 = !DISubroutineType(types: !858)
!858 = !{!198, !717, !157, !270}
!859 = !DIDerivedType(tag: DW_TAG_member, name: "rmdir", scope: !792, file: !719, line: 174, baseType: !860, size: 32, offset: 96)
!860 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !861, size: 32)
!861 = !DISubroutineType(types: !862)
!862 = !{!198, !717}
!863 = !DIDerivedType(tag: DW_TAG_member, name: "rename", scope: !792, file: !719, line: 175, baseType: !864, size: 32, offset: 128)
!864 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !865, size: 32)
!865 = !DISubroutineType(types: !866)
!866 = !{!198, !717, !717, !157}
!867 = !DIDerivedType(tag: DW_TAG_member, name: "show_path", scope: !792, file: !719, line: 177, baseType: !868, size: 32, offset: 160)
!868 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !869, size: 32)
!869 = !DISubroutineType(types: !870)
!870 = !{!198, !802, !717, !751}
!871 = !DIDerivedType(tag: DW_TAG_member, name: "supers", scope: !752, file: !719, line: 192, baseType: !547, size: 64, offset: 224)
!872 = !DIDerivedType(tag: DW_TAG_member, name: "deactivate_waitq", scope: !752, file: !719, line: 194, baseType: !873, size: 96, offset: 288)
!873 = !DIDerivedType(tag: DW_TAG_typedef, name: "wait_queue_head_t", file: !874, line: 38, baseType: !875)
!874 = !DIFile(filename: "./include/linux/wait.h", directory: "/home/swb/ldr-linux")
!875 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "wait_queue_head", file: !874, line: 34, size: 96, elements: !876)
!876 = !{!877, !878}
!877 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !875, file: !874, line: 35, baseType: !597, size: 32)
!878 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !875, file: !874, line: 36, baseType: !547, size: 64, offset: 32)
!879 = !DIDerivedType(tag: DW_TAG_member, name: "symlink", scope: !740, file: !719, line: 149, baseType: !880, size: 32)
!880 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_symlink", file: !719, line: 93, size: 32, elements: !881)
!881 = !{!882}
!882 = !DIDerivedType(tag: DW_TAG_member, name: "target_kn", scope: !880, file: !719, line: 94, baseType: !717, size: 32)
!883 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !740, file: !719, line: 150, baseType: !884, size: 192)
!884 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_attr", file: !719, line: 97, size: 192, elements: !885)
!885 = !{!886, !2014, !2017, !2018}
!886 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !884, file: !719, line: 98, baseType: !887, size: 32)
!887 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !888, size: 32)
!888 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !889)
!889 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_ops", file: !719, line: 217, size: 352, elements: !890)
!890 = !{!891, !914, !918, !919, !920, !921, !922, !926, !927, !928, !929}
!891 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !889, file: !719, line: 222, baseType: !892, size: 32)
!892 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !893, size: 32)
!893 = !DISubroutineType(types: !894)
!894 = !{!198, !895}
!895 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !896, size: 32)
!896 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_open_file", file: !719, line: 197, size: 672, elements: !897)
!897 = !{!898, !899, !900, !901, !902, !903, !904, !905, !906, !907, !908, !909, !910}
!898 = !DIDerivedType(tag: DW_TAG_member, name: "kn", scope: !896, file: !719, line: 199, baseType: !717, size: 32)
!899 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !896, file: !719, line: 200, baseType: !280, size: 32, offset: 32)
!900 = !DIDerivedType(tag: DW_TAG_member, name: "seq_file", scope: !896, file: !719, line: 201, baseType: !802, size: 32, offset: 64)
!901 = !DIDerivedType(tag: DW_TAG_member, name: "priv", scope: !896, file: !719, line: 202, baseType: !199, size: 32, offset: 96)
!902 = !DIDerivedType(tag: DW_TAG_member, name: "mutex", scope: !896, file: !719, line: 205, baseType: !815, size: 160, offset: 128)
!903 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc_mutex", scope: !896, file: !719, line: 206, baseType: !815, size: 160, offset: 288)
!904 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !896, file: !719, line: 207, baseType: !198, size: 32, offset: 448)
!905 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !896, file: !719, line: 208, baseType: !547, size: 64, offset: 480)
!906 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc_buf", scope: !896, file: !719, line: 209, baseType: !254, size: 32, offset: 544)
!907 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_write_len", scope: !896, file: !719, line: 211, baseType: !200, size: 32, offset: 576)
!908 = !DIDerivedType(tag: DW_TAG_member, name: "mmapped", scope: !896, file: !719, line: 212, baseType: !186, size: 1, offset: 608, flags: DIFlagBitField, extraData: i64 608)
!909 = !DIDerivedType(tag: DW_TAG_member, name: "released", scope: !896, file: !719, line: 213, baseType: !186, size: 1, offset: 609, flags: DIFlagBitField, extraData: i64 608)
!910 = !DIDerivedType(tag: DW_TAG_member, name: "vm_ops", scope: !896, file: !719, line: 214, baseType: !911, size: 32, offset: 640)
!911 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !912, size: 32)
!912 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !913)
!913 = !DICompositeType(tag: DW_TAG_structure_type, name: "vm_operations_struct", file: !719, line: 214, flags: DIFlagFwdDecl)
!914 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !889, file: !719, line: 223, baseType: !915, size: 32, offset: 32)
!915 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !916, size: 32)
!916 = !DISubroutineType(types: !917)
!917 = !{null, !895}
!918 = !DIDerivedType(tag: DW_TAG_member, name: "seq_show", scope: !889, file: !719, line: 236, baseType: !847, size: 32, offset: 64)
!919 = !DIDerivedType(tag: DW_TAG_member, name: "seq_start", scope: !889, file: !719, line: 238, baseType: !834, size: 32, offset: 96)
!920 = !DIDerivedType(tag: DW_TAG_member, name: "seq_next", scope: !889, file: !719, line: 239, baseType: !843, size: 32, offset: 128)
!921 = !DIDerivedType(tag: DW_TAG_member, name: "seq_stop", scope: !889, file: !719, line: 240, baseType: !839, size: 32, offset: 160)
!922 = !DIDerivedType(tag: DW_TAG_member, name: "read", scope: !889, file: !719, line: 242, baseType: !923, size: 32, offset: 192)
!923 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !924, size: 32)
!924 = !DISubroutineType(types: !925)
!925 = !{!278, !895, !254, !200, !452}
!926 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_write_len", scope: !889, file: !719, line: 252, baseType: !200, size: 32, offset: 224)
!927 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc", scope: !889, file: !719, line: 259, baseType: !186, size: 8, offset: 256)
!928 = !DIDerivedType(tag: DW_TAG_member, name: "write", scope: !889, file: !719, line: 260, baseType: !923, size: 32, offset: 288)
!929 = !DIDerivedType(tag: DW_TAG_member, name: "mmap", scope: !889, file: !719, line: 263, baseType: !930, size: 32, offset: 320)
!930 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !931, size: 32)
!931 = !DISubroutineType(types: !932)
!932 = !{!198, !895, !933}
!933 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !934, size: 32)
!934 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vm_area_struct", file: !935, line: 278, size: 736, elements: !936)
!935 = !DIFile(filename: "./include/linux/mm_types.h", directory: "/home/swb/ldr-linux")
!936 = !{!937, !938, !939, !940, !941, !942, !943, !1994, !1997, !1998, !2003, !2004, !2007, !2008, !2009, !2010, !2011, !2012}
!937 = !DIDerivedType(tag: DW_TAG_member, name: "vm_start", scope: !934, file: !935, line: 281, baseType: !259, size: 32)
!938 = !DIDerivedType(tag: DW_TAG_member, name: "vm_end", scope: !934, file: !935, line: 282, baseType: !259, size: 32, offset: 32)
!939 = !DIDerivedType(tag: DW_TAG_member, name: "vm_next", scope: !934, file: !935, line: 286, baseType: !933, size: 32, offset: 64)
!940 = !DIDerivedType(tag: DW_TAG_member, name: "vm_prev", scope: !934, file: !935, line: 286, baseType: !933, size: 32, offset: 96)
!941 = !DIDerivedType(tag: DW_TAG_member, name: "vm_rb", scope: !934, file: !935, line: 288, baseType: !730, size: 96, align: 32, offset: 128)
!942 = !DIDerivedType(tag: DW_TAG_member, name: "rb_subtree_gap", scope: !934, file: !935, line: 296, baseType: !259, size: 32, offset: 224)
!943 = !DIDerivedType(tag: DW_TAG_member, name: "vm_mm", scope: !934, file: !935, line: 300, baseType: !944, size: 32, offset: 256)
!944 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !945, size: 32)
!945 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mm_struct", file: !935, line: 354, size: 3584, elements: !946)
!946 = !{!947, !948, !949, !950, !954, !955, !956, !957, !958, !964, !965, !966, !967, !968, !969, !1907, !1908, !1909, !1910, !1911, !1912, !1913, !1914, !1915, !1916, !1917, !1918, !1919, !1920, !1921, !1922, !1923, !1924, !1925, !1926, !1927, !1928, !1932, !1937, !1940, !1943, !1957, !1958, !1970, !1971, !1972, !1975, !1976, !1977, !1978, !1979, !1982}
!947 = !DIDerivedType(tag: DW_TAG_member, name: "mmap", scope: !945, file: !935, line: 355, baseType: !933, size: 32)
!948 = !DIDerivedType(tag: DW_TAG_member, name: "mm_rb", scope: !945, file: !935, line: 356, baseType: !747, size: 32, offset: 32)
!949 = !DIDerivedType(tag: DW_TAG_member, name: "vmacache_seqnum", scope: !945, file: !935, line: 357, baseType: !341, size: 64, offset: 64)
!950 = !DIDerivedType(tag: DW_TAG_member, name: "get_unmapped_area", scope: !945, file: !935, line: 359, baseType: !951, size: 32, offset: 128)
!951 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !952, size: 32)
!952 = !DISubroutineType(types: !953)
!953 = !{!259, !280, !259, !259, !259, !259}
!954 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_base", scope: !945, file: !935, line: 363, baseType: !259, size: 32, offset: 160)
!955 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_legacy_base", scope: !945, file: !935, line: 364, baseType: !259, size: 32, offset: 192)
!956 = !DIDerivedType(tag: DW_TAG_member, name: "task_size", scope: !945, file: !935, line: 370, baseType: !259, size: 32, offset: 224)
!957 = !DIDerivedType(tag: DW_TAG_member, name: "highest_vm_end", scope: !945, file: !935, line: 371, baseType: !259, size: 32, offset: 256)
!958 = !DIDerivedType(tag: DW_TAG_member, name: "pgd", scope: !945, file: !935, line: 372, baseType: !959, size: 32, offset: 288)
!959 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !960, size: 32)
!960 = !DIDerivedType(tag: DW_TAG_typedef, name: "pgd_t", file: !961, line: 53, baseType: !962)
!961 = !DIFile(filename: "./arch/arm/include/asm/pgtable-2level-types.h", directory: "/home/swb/ldr-linux")
!962 = !DICompositeType(tag: DW_TAG_array_type, baseType: !963, size: 64, elements: !520)
!963 = !DIDerivedType(tag: DW_TAG_typedef, name: "pmdval_t", file: !961, line: 25, baseType: !163)
!964 = !DIDerivedType(tag: DW_TAG_member, name: "mm_users", scope: !945, file: !935, line: 383, baseType: !722, size: 32, offset: 320)
!965 = !DIDerivedType(tag: DW_TAG_member, name: "mm_count", scope: !945, file: !935, line: 392, baseType: !722, size: 32, offset: 352)
!966 = !DIDerivedType(tag: DW_TAG_member, name: "nr_ptes", scope: !945, file: !935, line: 394, baseType: !819, size: 32, offset: 384)
!967 = !DIDerivedType(tag: DW_TAG_member, name: "map_count", scope: !945, file: !935, line: 398, baseType: !198, size: 32, offset: 416)
!968 = !DIDerivedType(tag: DW_TAG_member, name: "page_table_lock", scope: !945, file: !935, line: 400, baseType: !597, size: 32, offset: 448)
!969 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_sem", scope: !945, file: !935, line: 401, baseType: !970, size: 192, offset: 480)
!970 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rw_semaphore", file: !971, line: 30, size: 192, elements: !972)
!971 = !DIFile(filename: "./include/linux/rwsem.h", directory: "/home/swb/ldr-linux")
!972 = !{!973, !974, !975, !977, !978}
!973 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !970, file: !971, line: 31, baseType: !819, size: 32)
!974 = !DIDerivedType(tag: DW_TAG_member, name: "wait_list", scope: !970, file: !971, line: 32, baseType: !547, size: 64, offset: 32)
!975 = !DIDerivedType(tag: DW_TAG_member, name: "wait_lock", scope: !970, file: !971, line: 33, baseType: !976, size: 32, offset: 96)
!976 = !DIDerivedType(tag: DW_TAG_typedef, name: "raw_spinlock_t", file: !598, line: 32, baseType: !605)
!977 = !DIDerivedType(tag: DW_TAG_member, name: "osq", scope: !970, file: !971, line: 35, baseType: !823, size: 32, offset: 128)
!978 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !970, file: !971, line: 40, baseType: !979, size: 32, offset: 160)
!979 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !980, size: 32)
!980 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "task_struct", file: !981, line: 559, size: 12288, elements: !982)
!981 = !DIFile(filename: "./include/linux/sched.h", directory: "/home/swb/ldr-linux")
!982 = !{!983, !985, !986, !987, !988, !989, !990, !991, !992, !993, !994, !995, !996, !997, !998, !999, !1000, !1004, !1032, !1043, !1125, !1126, !1127, !1136, !1137, !1148, !1149, !1152, !1153, !1154, !1155, !1156, !1157, !1159, !1160, !1167, !1168, !1169, !1170, !1177, !1183, !1184, !1185, !1186, !1187, !1188, !1189, !1190, !1191, !1192, !1193, !1194, !1195, !1196, !1197, !1198, !1199, !1240, !1243, !1244, !1245, !1246, !1247, !1248, !1249, !1250, !1251, !1283, !1284, !1285, !1292, !1293, !1294, !1295, !1296, !1297, !1303, !1304, !1305, !1306, !1307, !1308, !1309, !1315, !1317, !1473, !1474, !1475, !1479, !1482, !1489, !1494, !1497, !1500, !1504, !1507, !1510, !1517, !1518, !1519, !1525, !1526, !1527, !1528, !1529, !1533, !1541, !1542, !1543, !1544, !1545, !1550, !1555, !1556, !1559, !1560, !1563, !1566, !1569, !1572, !1575, !1576, !1652, !1655, !1658, !1659, !1662, !1663, !1666, !1670, !1671, !1672, !1673, !1675, !1676, !1679, !1881, !1882, !1883, !1884, !1885, !1886, !1887, !1888, !1889, !1890, !1891, !1892}
!983 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !980, file: !981, line: 568, baseType: !984, size: 32)
!984 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !462)
!985 = !DIDerivedType(tag: DW_TAG_member, name: "stack", scope: !980, file: !981, line: 576, baseType: !199, size: 32, offset: 32)
!986 = !DIDerivedType(tag: DW_TAG_member, name: "usage", scope: !980, file: !981, line: 577, baseType: !722, size: 32, offset: 64)
!987 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !980, file: !981, line: 579, baseType: !7, size: 32, offset: 96)
!988 = !DIDerivedType(tag: DW_TAG_member, name: "ptrace", scope: !980, file: !981, line: 580, baseType: !7, size: 32, offset: 128)
!989 = !DIDerivedType(tag: DW_TAG_member, name: "wake_entry", scope: !980, file: !981, line: 583, baseType: !287, size: 32, offset: 160)
!990 = !DIDerivedType(tag: DW_TAG_member, name: "on_cpu", scope: !980, file: !981, line: 584, baseType: !198, size: 32, offset: 192)
!991 = !DIDerivedType(tag: DW_TAG_member, name: "wakee_flips", scope: !980, file: !981, line: 589, baseType: !7, size: 32, offset: 224)
!992 = !DIDerivedType(tag: DW_TAG_member, name: "wakee_flip_decay_ts", scope: !980, file: !981, line: 590, baseType: !259, size: 32, offset: 256)
!993 = !DIDerivedType(tag: DW_TAG_member, name: "last_wakee", scope: !980, file: !981, line: 591, baseType: !979, size: 32, offset: 288)
!994 = !DIDerivedType(tag: DW_TAG_member, name: "wake_cpu", scope: !980, file: !981, line: 593, baseType: !198, size: 32, offset: 320)
!995 = !DIDerivedType(tag: DW_TAG_member, name: "on_rq", scope: !980, file: !981, line: 595, baseType: !198, size: 32, offset: 352)
!996 = !DIDerivedType(tag: DW_TAG_member, name: "prio", scope: !980, file: !981, line: 597, baseType: !198, size: 32, offset: 384)
!997 = !DIDerivedType(tag: DW_TAG_member, name: "static_prio", scope: !980, file: !981, line: 598, baseType: !198, size: 32, offset: 416)
!998 = !DIDerivedType(tag: DW_TAG_member, name: "normal_prio", scope: !980, file: !981, line: 599, baseType: !198, size: 32, offset: 448)
!999 = !DIDerivedType(tag: DW_TAG_member, name: "rt_priority", scope: !980, file: !981, line: 600, baseType: !7, size: 32, offset: 480)
!1000 = !DIDerivedType(tag: DW_TAG_member, name: "sched_class", scope: !980, file: !981, line: 602, baseType: !1001, size: 32, offset: 512)
!1001 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1002, size: 32)
!1002 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1003)
!1003 = !DICompositeType(tag: DW_TAG_structure_type, name: "sched_class", file: !981, line: 602, flags: DIFlagFwdDecl)
!1004 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !980, file: !981, line: 603, baseType: !1005, size: 1536, offset: 1024)
!1005 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_entity", file: !981, line: 417, size: 1536, elements: !1006)
!1006 = !{!1007, !1012, !1013, !1014, !1015, !1016, !1017, !1018, !1019, !1020, !1023}
!1007 = !DIDerivedType(tag: DW_TAG_member, name: "load", scope: !1005, file: !981, line: 419, baseType: !1008, size: 64)
!1008 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "load_weight", file: !981, line: 315, size: 64, elements: !1009)
!1009 = !{!1010, !1011}
!1010 = !DIDerivedType(tag: DW_TAG_member, name: "weight", scope: !1008, file: !981, line: 316, baseType: !259, size: 32)
!1011 = !DIDerivedType(tag: DW_TAG_member, name: "inv_weight", scope: !1008, file: !981, line: 317, baseType: !163, size: 32, offset: 32)
!1012 = !DIDerivedType(tag: DW_TAG_member, name: "run_node", scope: !1005, file: !981, line: 420, baseType: !730, size: 96, align: 32, offset: 64)
!1013 = !DIDerivedType(tag: DW_TAG_member, name: "group_node", scope: !1005, file: !981, line: 421, baseType: !547, size: 64, offset: 160)
!1014 = !DIDerivedType(tag: DW_TAG_member, name: "on_rq", scope: !1005, file: !981, line: 422, baseType: !7, size: 32, offset: 224)
!1015 = !DIDerivedType(tag: DW_TAG_member, name: "exec_start", scope: !1005, file: !981, line: 424, baseType: !341, size: 64, offset: 256)
!1016 = !DIDerivedType(tag: DW_TAG_member, name: "sum_exec_runtime", scope: !1005, file: !981, line: 425, baseType: !341, size: 64, offset: 320)
!1017 = !DIDerivedType(tag: DW_TAG_member, name: "vruntime", scope: !1005, file: !981, line: 426, baseType: !341, size: 64, offset: 384)
!1018 = !DIDerivedType(tag: DW_TAG_member, name: "prev_sum_exec_runtime", scope: !1005, file: !981, line: 427, baseType: !341, size: 64, offset: 448)
!1019 = !DIDerivedType(tag: DW_TAG_member, name: "nr_migrations", scope: !1005, file: !981, line: 429, baseType: !341, size: 64, offset: 512)
!1020 = !DIDerivedType(tag: DW_TAG_member, name: "statistics", scope: !1005, file: !981, line: 431, baseType: !1021, offset: 576)
!1021 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_statistics", file: !981, line: 381, elements: !1022)
!1022 = !{}
!1023 = !DIDerivedType(tag: DW_TAG_member, name: "avg", scope: !1005, file: !981, line: 449, baseType: !1024, size: 256, align: 512, offset: 1024)
!1024 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_avg", file: !981, line: 372, size: 256, elements: !1025)
!1025 = !{!1026, !1027, !1028, !1029, !1030, !1031}
!1026 = !DIDerivedType(tag: DW_TAG_member, name: "last_update_time", scope: !1024, file: !981, line: 373, baseType: !341, size: 64)
!1027 = !DIDerivedType(tag: DW_TAG_member, name: "load_sum", scope: !1024, file: !981, line: 374, baseType: !341, size: 64, offset: 64)
!1028 = !DIDerivedType(tag: DW_TAG_member, name: "util_sum", scope: !1024, file: !981, line: 375, baseType: !163, size: 32, offset: 128)
!1029 = !DIDerivedType(tag: DW_TAG_member, name: "period_contrib", scope: !1024, file: !981, line: 376, baseType: !163, size: 32, offset: 160)
!1030 = !DIDerivedType(tag: DW_TAG_member, name: "load_avg", scope: !1024, file: !981, line: 377, baseType: !259, size: 32, offset: 192)
!1031 = !DIDerivedType(tag: DW_TAG_member, name: "util_avg", scope: !1024, file: !981, line: 378, baseType: !259, size: 32, offset: 224)
!1032 = !DIDerivedType(tag: DW_TAG_member, name: "rt", scope: !980, file: !981, line: 604, baseType: !1033, size: 224, offset: 2560)
!1033 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_rt_entity", file: !981, line: 453, size: 224, elements: !1034)
!1034 = !{!1035, !1036, !1037, !1038, !1039, !1040, !1041}
!1035 = !DIDerivedType(tag: DW_TAG_member, name: "run_list", scope: !1033, file: !981, line: 454, baseType: !547, size: 64)
!1036 = !DIDerivedType(tag: DW_TAG_member, name: "timeout", scope: !1033, file: !981, line: 455, baseType: !259, size: 32, offset: 64)
!1037 = !DIDerivedType(tag: DW_TAG_member, name: "watchdog_stamp", scope: !1033, file: !981, line: 456, baseType: !259, size: 32, offset: 96)
!1038 = !DIDerivedType(tag: DW_TAG_member, name: "time_slice", scope: !1033, file: !981, line: 457, baseType: !7, size: 32, offset: 128)
!1039 = !DIDerivedType(tag: DW_TAG_member, name: "on_rq", scope: !1033, file: !981, line: 458, baseType: !271, size: 16, offset: 160)
!1040 = !DIDerivedType(tag: DW_TAG_member, name: "on_list", scope: !1033, file: !981, line: 459, baseType: !271, size: 16, offset: 176)
!1041 = !DIDerivedType(tag: DW_TAG_member, name: "back", scope: !1033, file: !981, line: 461, baseType: !1042, size: 32, offset: 192)
!1042 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1033, size: 32)
!1043 = !DIDerivedType(tag: DW_TAG_member, name: "dl", scope: !980, file: !981, line: 608, baseType: !1044, size: 1536, offset: 2816)
!1044 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_dl_entity", file: !981, line: 471, size: 1536, elements: !1045)
!1045 = !{!1046, !1047, !1048, !1049, !1050, !1051, !1052, !1054, !1055, !1056, !1057, !1058, !1059, !1060, !1124}
!1046 = !DIDerivedType(tag: DW_TAG_member, name: "rb_node", scope: !1044, file: !981, line: 472, baseType: !730, size: 96, align: 32)
!1047 = !DIDerivedType(tag: DW_TAG_member, name: "dl_runtime", scope: !1044, file: !981, line: 479, baseType: !341, size: 64, offset: 128)
!1048 = !DIDerivedType(tag: DW_TAG_member, name: "dl_deadline", scope: !1044, file: !981, line: 480, baseType: !341, size: 64, offset: 192)
!1049 = !DIDerivedType(tag: DW_TAG_member, name: "dl_period", scope: !1044, file: !981, line: 481, baseType: !341, size: 64, offset: 256)
!1050 = !DIDerivedType(tag: DW_TAG_member, name: "dl_bw", scope: !1044, file: !981, line: 482, baseType: !341, size: 64, offset: 320)
!1051 = !DIDerivedType(tag: DW_TAG_member, name: "dl_density", scope: !1044, file: !981, line: 483, baseType: !341, size: 64, offset: 384)
!1052 = !DIDerivedType(tag: DW_TAG_member, name: "runtime", scope: !1044, file: !981, line: 490, baseType: !1053, size: 64, offset: 448)
!1053 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !164, line: 25, baseType: !454)
!1054 = !DIDerivedType(tag: DW_TAG_member, name: "deadline", scope: !1044, file: !981, line: 491, baseType: !341, size: 64, offset: 512)
!1055 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1044, file: !981, line: 492, baseType: !7, size: 32, offset: 576)
!1056 = !DIDerivedType(tag: DW_TAG_member, name: "dl_throttled", scope: !1044, file: !981, line: 515, baseType: !198, size: 32, offset: 608)
!1057 = !DIDerivedType(tag: DW_TAG_member, name: "dl_boosted", scope: !1044, file: !981, line: 516, baseType: !198, size: 32, offset: 640)
!1058 = !DIDerivedType(tag: DW_TAG_member, name: "dl_yielded", scope: !1044, file: !981, line: 517, baseType: !198, size: 32, offset: 672)
!1059 = !DIDerivedType(tag: DW_TAG_member, name: "dl_non_contending", scope: !1044, file: !981, line: 518, baseType: !198, size: 32, offset: 704)
!1060 = !DIDerivedType(tag: DW_TAG_member, name: "dl_timer", scope: !1044, file: !981, line: 524, baseType: !1061, size: 384, offset: 768)
!1061 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hrtimer", file: !26, line: 93, size: 384, elements: !1062)
!1062 = !{!1063, !1071, !1072, !1077, !1121, !1123}
!1063 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !1061, file: !26, line: 94, baseType: !1064, size: 192)
!1064 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timerqueue_node", file: !1065, line: 9, size: 192, elements: !1066)
!1065 = !DIFile(filename: "./include/linux/timerqueue.h", directory: "/home/swb/ldr-linux")
!1066 = !{!1067, !1068}
!1067 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !1064, file: !1065, line: 10, baseType: !730, size: 96, align: 32)
!1068 = !DIDerivedType(tag: DW_TAG_member, name: "expires", scope: !1064, file: !1065, line: 11, baseType: !1069, size: 64, offset: 128)
!1069 = !DIDerivedType(tag: DW_TAG_typedef, name: "ktime_t", file: !1070, line: 28, baseType: !1053)
!1070 = !DIFile(filename: "./include/linux/ktime.h", directory: "/home/swb/ldr-linux")
!1071 = !DIDerivedType(tag: DW_TAG_member, name: "_softexpires", scope: !1061, file: !26, line: 95, baseType: !1069, size: 64, offset: 192)
!1072 = !DIDerivedType(tag: DW_TAG_member, name: "function", scope: !1061, file: !26, line: 96, baseType: !1073, size: 32, offset: 256)
!1073 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1074, size: 32)
!1074 = !DISubroutineType(types: !1075)
!1075 = !{!25, !1076}
!1076 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1061, size: 32)
!1077 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !1061, file: !26, line: 97, baseType: !1078, size: 32, offset: 288)
!1078 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1079, size: 32)
!1079 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hrtimer_clock_base", file: !26, line: 130, size: 256, align: 256, elements: !1080)
!1080 = !{!1081, !1106, !1107, !1110, !1116, !1120}
!1081 = !DIDerivedType(tag: DW_TAG_member, name: "cpu_base", scope: !1079, file: !26, line: 131, baseType: !1082, size: 32)
!1082 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1083, size: 32)
!1083 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hrtimer_cpu_base", file: !26, line: 174, size: 1536, align: 512, elements: !1084)
!1084 = !{!1085, !1086, !1087, !1088, !1089, !1090, !1091, !1092, !1093, !1094, !1095, !1096, !1097, !1098, !1099, !1100, !1101, !1102}
!1085 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !1083, file: !26, line: 175, baseType: !976, size: 32)
!1086 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !1083, file: !26, line: 176, baseType: !315, size: 32, offset: 32)
!1087 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !1083, file: !26, line: 177, baseType: !1076, size: 32, offset: 64)
!1088 = !DIDerivedType(tag: DW_TAG_member, name: "cpu", scope: !1083, file: !26, line: 178, baseType: !7, size: 32, offset: 96)
!1089 = !DIDerivedType(tag: DW_TAG_member, name: "active_bases", scope: !1083, file: !26, line: 179, baseType: !7, size: 32, offset: 128)
!1090 = !DIDerivedType(tag: DW_TAG_member, name: "clock_was_set_seq", scope: !1083, file: !26, line: 180, baseType: !7, size: 32, offset: 160)
!1091 = !DIDerivedType(tag: DW_TAG_member, name: "migration_enabled", scope: !1083, file: !26, line: 181, baseType: !186, size: 8, offset: 192)
!1092 = !DIDerivedType(tag: DW_TAG_member, name: "nohz_active", scope: !1083, file: !26, line: 182, baseType: !186, size: 8, offset: 200)
!1093 = !DIDerivedType(tag: DW_TAG_member, name: "in_hrtirq", scope: !1083, file: !26, line: 184, baseType: !7, size: 1, offset: 208, flags: DIFlagBitField, extraData: i64 208)
!1094 = !DIDerivedType(tag: DW_TAG_member, name: "hres_active", scope: !1083, file: !26, line: 185, baseType: !7, size: 1, offset: 209, flags: DIFlagBitField, extraData: i64 208)
!1095 = !DIDerivedType(tag: DW_TAG_member, name: "hang_detected", scope: !1083, file: !26, line: 186, baseType: !7, size: 1, offset: 210, flags: DIFlagBitField, extraData: i64 208)
!1096 = !DIDerivedType(tag: DW_TAG_member, name: "expires_next", scope: !1083, file: !26, line: 187, baseType: !1069, size: 64, offset: 256)
!1097 = !DIDerivedType(tag: DW_TAG_member, name: "next_timer", scope: !1083, file: !26, line: 188, baseType: !1076, size: 32, offset: 320)
!1098 = !DIDerivedType(tag: DW_TAG_member, name: "nr_events", scope: !1083, file: !26, line: 189, baseType: !7, size: 32, offset: 352)
!1099 = !DIDerivedType(tag: DW_TAG_member, name: "nr_retries", scope: !1083, file: !26, line: 190, baseType: !7, size: 32, offset: 384)
!1100 = !DIDerivedType(tag: DW_TAG_member, name: "nr_hangs", scope: !1083, file: !26, line: 191, baseType: !7, size: 32, offset: 416)
!1101 = !DIDerivedType(tag: DW_TAG_member, name: "max_hang_time", scope: !1083, file: !26, line: 192, baseType: !7, size: 32, offset: 448)
!1102 = !DIDerivedType(tag: DW_TAG_member, name: "clock_base", scope: !1083, file: !26, line: 194, baseType: !1103, size: 1024, offset: 512)
!1103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1079, size: 1024, elements: !1104)
!1104 = !{!1105}
!1105 = !DISubrange(count: 4)
!1106 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !1079, file: !26, line: 132, baseType: !198, size: 32, offset: 32)
!1107 = !DIDerivedType(tag: DW_TAG_member, name: "clockid", scope: !1079, file: !26, line: 133, baseType: !1108, size: 32, offset: 64)
!1108 = !DIDerivedType(tag: DW_TAG_typedef, name: "clockid_t", file: !144, line: 27, baseType: !1109)
!1109 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_clockid_t", file: !202, line: 92, baseType: !198)
!1110 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !1079, file: !26, line: 134, baseType: !1111, size: 64, offset: 96)
!1111 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timerqueue_head", file: !1065, line: 14, size: 64, elements: !1112)
!1112 = !{!1113, !1114}
!1113 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1111, file: !1065, line: 15, baseType: !747, size: 32)
!1114 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1111, file: !1065, line: 16, baseType: !1115, size: 32, offset: 32)
!1115 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1064, size: 32)
!1116 = !DIDerivedType(tag: DW_TAG_member, name: "get_time", scope: !1079, file: !26, line: 135, baseType: !1117, size: 32, offset: 160)
!1117 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1118, size: 32)
!1118 = !DISubroutineType(types: !1119)
!1119 = !{!1069}
!1120 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !1079, file: !26, line: 136, baseType: !1069, size: 64, offset: 192)
!1121 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !1061, file: !26, line: 98, baseType: !1122, size: 8, offset: 320)
!1122 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !164, line: 17, baseType: !346)
!1123 = !DIDerivedType(tag: DW_TAG_member, name: "is_rel", scope: !1061, file: !26, line: 99, baseType: !1122, size: 8, offset: 328)
!1124 = !DIDerivedType(tag: DW_TAG_member, name: "inactive_timer", scope: !1044, file: !981, line: 533, baseType: !1061, size: 384, offset: 1152)
!1125 = !DIDerivedType(tag: DW_TAG_member, name: "policy", scope: !980, file: !981, line: 619, baseType: !7, size: 32, offset: 4352)
!1126 = !DIDerivedType(tag: DW_TAG_member, name: "nr_cpus_allowed", scope: !980, file: !981, line: 620, baseType: !198, size: 32, offset: 4384)
!1127 = !DIDerivedType(tag: DW_TAG_member, name: "cpus_allowed", scope: !980, file: !981, line: 621, baseType: !1128, size: 32, offset: 4416)
!1128 = !DIDerivedType(tag: DW_TAG_typedef, name: "cpumask_t", file: !1129, line: 16, baseType: !1130)
!1129 = !DIFile(filename: "./include/linux/cpumask.h", directory: "/home/swb/ldr-linux")
!1130 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cpumask", file: !1129, line: 16, size: 32, elements: !1131)
!1131 = !{!1132}
!1132 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !1130, file: !1129, line: 16, baseType: !1133, size: 32)
!1133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !259, size: 32, elements: !1134)
!1134 = !{!1135}
!1135 = !DISubrange(count: 1)
!1136 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_read_lock_nesting", scope: !980, file: !981, line: 624, baseType: !198, size: 32, offset: 4448)
!1137 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_read_unlock_special", scope: !980, file: !981, line: 625, baseType: !1138, size: 32, offset: 4480)
!1138 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "rcu_special", file: !981, line: 536, size: 32, elements: !1139)
!1139 = !{!1140, !1147}
!1140 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !1138, file: !981, line: 544, baseType: !1141, size: 32)
!1141 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1138, file: !981, line: 537, size: 32, elements: !1142)
!1142 = !{!1143, !1144, !1145, !1146}
!1143 = !DIDerivedType(tag: DW_TAG_member, name: "blocked", scope: !1141, file: !981, line: 538, baseType: !1122, size: 8)
!1144 = !DIDerivedType(tag: DW_TAG_member, name: "need_qs", scope: !1141, file: !981, line: 539, baseType: !1122, size: 8, offset: 8)
!1145 = !DIDerivedType(tag: DW_TAG_member, name: "exp_need_qs", scope: !1141, file: !981, line: 540, baseType: !1122, size: 8, offset: 16)
!1146 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1141, file: !981, line: 543, baseType: !1122, size: 8, offset: 24)
!1147 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !1138, file: !981, line: 545, baseType: !163, size: 32)
!1148 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_node_entry", scope: !980, file: !981, line: 626, baseType: !547, size: 64, offset: 4512)
!1149 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_blocked_node", scope: !980, file: !981, line: 627, baseType: !1150, size: 32, offset: 4576)
!1150 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1151, size: 32)
!1151 = !DICompositeType(tag: DW_TAG_structure_type, name: "rcu_node", file: !981, line: 46, flags: DIFlagFwdDecl)
!1152 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_tasks_nvcsw", scope: !980, file: !981, line: 631, baseType: !259, size: 32, offset: 4608)
!1153 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_tasks_holdout", scope: !980, file: !981, line: 632, baseType: !1122, size: 8, offset: 4640)
!1154 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_tasks_idx", scope: !980, file: !981, line: 633, baseType: !1122, size: 8, offset: 4648)
!1155 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_tasks_idle_cpu", scope: !980, file: !981, line: 634, baseType: !198, size: 32, offset: 4672)
!1156 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_tasks_holdout_list", scope: !980, file: !981, line: 635, baseType: !547, size: 64, offset: 4704)
!1157 = !DIDerivedType(tag: DW_TAG_member, name: "sched_info", scope: !980, file: !981, line: 638, baseType: !1158, offset: 4768)
!1158 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sched_info", file: !981, line: 284, elements: !1022)
!1159 = !DIDerivedType(tag: DW_TAG_member, name: "tasks", scope: !980, file: !981, line: 640, baseType: !547, size: 64, offset: 4768)
!1160 = !DIDerivedType(tag: DW_TAG_member, name: "pushable_tasks", scope: !980, file: !981, line: 642, baseType: !1161, size: 160, offset: 4832)
!1161 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "plist_node", file: !1162, line: 85, size: 160, elements: !1163)
!1162 = !DIFile(filename: "./include/linux/plist.h", directory: "/home/swb/ldr-linux")
!1163 = !{!1164, !1165, !1166}
!1164 = !DIDerivedType(tag: DW_TAG_member, name: "prio", scope: !1161, file: !1162, line: 86, baseType: !198, size: 32)
!1165 = !DIDerivedType(tag: DW_TAG_member, name: "prio_list", scope: !1161, file: !1162, line: 87, baseType: !547, size: 64, offset: 32)
!1166 = !DIDerivedType(tag: DW_TAG_member, name: "node_list", scope: !1161, file: !1162, line: 88, baseType: !547, size: 64, offset: 96)
!1167 = !DIDerivedType(tag: DW_TAG_member, name: "pushable_dl_tasks", scope: !980, file: !981, line: 643, baseType: !730, size: 96, align: 32, offset: 4992)
!1168 = !DIDerivedType(tag: DW_TAG_member, name: "mm", scope: !980, file: !981, line: 646, baseType: !944, size: 32, offset: 5088)
!1169 = !DIDerivedType(tag: DW_TAG_member, name: "active_mm", scope: !980, file: !981, line: 647, baseType: !944, size: 32, offset: 5120)
!1170 = !DIDerivedType(tag: DW_TAG_member, name: "vmacache", scope: !980, file: !981, line: 650, baseType: !1171, size: 192, offset: 5184)
!1171 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vmacache", file: !1172, line: 34, size: 192, elements: !1173)
!1172 = !DIFile(filename: "./include/linux/mm_types_task.h", directory: "/home/swb/ldr-linux")
!1173 = !{!1174, !1175}
!1174 = !DIDerivedType(tag: DW_TAG_member, name: "seqnum", scope: !1171, file: !1172, line: 35, baseType: !341, size: 64)
!1175 = !DIDerivedType(tag: DW_TAG_member, name: "vmas", scope: !1171, file: !1172, line: 36, baseType: !1176, size: 128, offset: 64)
!1176 = !DICompositeType(tag: DW_TAG_array_type, baseType: !933, size: 128, elements: !1104)
!1177 = !DIDerivedType(tag: DW_TAG_member, name: "rss_stat", scope: !980, file: !981, line: 653, baseType: !1178, size: 160, offset: 5376)
!1178 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "task_rss_stat", file: !1172, line: 50, size: 160, elements: !1179)
!1179 = !{!1180, !1181}
!1180 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !1178, file: !1172, line: 51, baseType: !198, size: 32)
!1181 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1178, file: !1172, line: 52, baseType: !1182, size: 128, offset: 32)
!1182 = !DICompositeType(tag: DW_TAG_array_type, baseType: !198, size: 128, elements: !1104)
!1183 = !DIDerivedType(tag: DW_TAG_member, name: "exit_state", scope: !980, file: !981, line: 655, baseType: !198, size: 32, offset: 5536)
!1184 = !DIDerivedType(tag: DW_TAG_member, name: "exit_code", scope: !980, file: !981, line: 656, baseType: !198, size: 32, offset: 5568)
!1185 = !DIDerivedType(tag: DW_TAG_member, name: "exit_signal", scope: !980, file: !981, line: 657, baseType: !198, size: 32, offset: 5600)
!1186 = !DIDerivedType(tag: DW_TAG_member, name: "pdeath_signal", scope: !980, file: !981, line: 659, baseType: !198, size: 32, offset: 5632)
!1187 = !DIDerivedType(tag: DW_TAG_member, name: "jobctl", scope: !980, file: !981, line: 661, baseType: !259, size: 32, offset: 5664)
!1188 = !DIDerivedType(tag: DW_TAG_member, name: "personality", scope: !980, file: !981, line: 664, baseType: !7, size: 32, offset: 5696)
!1189 = !DIDerivedType(tag: DW_TAG_member, name: "sched_reset_on_fork", scope: !980, file: !981, line: 667, baseType: !7, size: 1, offset: 5728, flags: DIFlagBitField, extraData: i64 5728)
!1190 = !DIDerivedType(tag: DW_TAG_member, name: "sched_contributes_to_load", scope: !980, file: !981, line: 668, baseType: !7, size: 1, offset: 5729, flags: DIFlagBitField, extraData: i64 5728)
!1191 = !DIDerivedType(tag: DW_TAG_member, name: "sched_migrated", scope: !980, file: !981, line: 669, baseType: !7, size: 1, offset: 5730, flags: DIFlagBitField, extraData: i64 5728)
!1192 = !DIDerivedType(tag: DW_TAG_member, name: "sched_remote_wakeup", scope: !980, file: !981, line: 670, baseType: !7, size: 1, offset: 5731, flags: DIFlagBitField, extraData: i64 5728)
!1193 = !DIDerivedType(tag: DW_TAG_member, name: "in_execve", scope: !980, file: !981, line: 677, baseType: !7, size: 1, offset: 5760, flags: DIFlagBitField, extraData: i64 5760)
!1194 = !DIDerivedType(tag: DW_TAG_member, name: "in_iowait", scope: !980, file: !981, line: 678, baseType: !7, size: 1, offset: 5761, flags: DIFlagBitField, extraData: i64 5760)
!1195 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_may_oom", scope: !980, file: !981, line: 683, baseType: !7, size: 1, offset: 5762, flags: DIFlagBitField, extraData: i64 5760)
!1196 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_kmem_skip_account", scope: !980, file: !981, line: 685, baseType: !7, size: 1, offset: 5763, flags: DIFlagBitField, extraData: i64 5760)
!1197 = !DIDerivedType(tag: DW_TAG_member, name: "no_cgroup_migration", scope: !980, file: !981, line: 693, baseType: !7, size: 1, offset: 5764, flags: DIFlagBitField, extraData: i64 5760)
!1198 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_flags", scope: !980, file: !981, line: 696, baseType: !259, size: 32, offset: 5792)
!1199 = !DIDerivedType(tag: DW_TAG_member, name: "restart_block", scope: !980, file: !981, line: 698, baseType: !1200, size: 320, offset: 5824)
!1200 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "restart_block", file: !31, line: 26, size: 320, elements: !1201)
!1201 = !{!1202, !1207}
!1202 = !DIDerivedType(tag: DW_TAG_member, name: "fn", scope: !1200, file: !31, line: 27, baseType: !1203, size: 32)
!1203 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1204, size: 32)
!1204 = !DISubroutineType(types: !1205)
!1205 = !{!462, !1206}
!1206 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1200, size: 32)
!1207 = !DIDerivedType(tag: DW_TAG_member, scope: !1200, file: !31, line: 28, baseType: !1208, size: 256, offset: 64)
!1208 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1200, file: !31, line: 28, size: 256, elements: !1209)
!1209 = !{!1210, !1220, !1230}
!1210 = !DIDerivedType(tag: DW_TAG_member, name: "futex", scope: !1208, file: !31, line: 37, baseType: !1211, size: 256)
!1211 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1208, file: !31, line: 30, size: 256, elements: !1212)
!1212 = !{!1213, !1215, !1216, !1217, !1218, !1219}
!1213 = !DIDerivedType(tag: DW_TAG_member, name: "uaddr", scope: !1211, file: !31, line: 31, baseType: !1214, size: 32)
!1214 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !163, size: 32)
!1215 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !1211, file: !31, line: 32, baseType: !163, size: 32, offset: 32)
!1216 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1211, file: !31, line: 33, baseType: !163, size: 32, offset: 64)
!1217 = !DIDerivedType(tag: DW_TAG_member, name: "bitset", scope: !1211, file: !31, line: 34, baseType: !163, size: 32, offset: 96)
!1218 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !1211, file: !31, line: 35, baseType: !341, size: 64, offset: 128)
!1219 = !DIDerivedType(tag: DW_TAG_member, name: "uaddr2", scope: !1211, file: !31, line: 36, baseType: !1214, size: 32, offset: 192)
!1220 = !DIDerivedType(tag: DW_TAG_member, name: "nanosleep", scope: !1208, file: !31, line: 49, baseType: !1221, size: 192)
!1221 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1208, file: !31, line: 39, size: 192, elements: !1222)
!1222 = !{!1223, !1224, !1225, !1229}
!1223 = !DIDerivedType(tag: DW_TAG_member, name: "clockid", scope: !1221, file: !31, line: 40, baseType: !1108, size: 32)
!1224 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !1221, file: !31, line: 41, baseType: !30, size: 32, offset: 32)
!1225 = !DIDerivedType(tag: DW_TAG_member, scope: !1221, file: !31, line: 42, baseType: !1226, size: 32, offset: 64)
!1226 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1221, file: !31, line: 42, size: 32, elements: !1227)
!1227 = !{!1228}
!1228 = !DIDerivedType(tag: DW_TAG_member, name: "rmtp", scope: !1226, file: !31, line: 43, baseType: !531, size: 32)
!1229 = !DIDerivedType(tag: DW_TAG_member, name: "expires", scope: !1221, file: !31, line: 48, baseType: !341, size: 64, offset: 128)
!1230 = !DIDerivedType(tag: DW_TAG_member, name: "poll", scope: !1208, file: !31, line: 57, baseType: !1231, size: 160)
!1231 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1208, file: !31, line: 51, size: 160, elements: !1232)
!1232 = !{!1233, !1236, !1237, !1238, !1239}
!1233 = !DIDerivedType(tag: DW_TAG_member, name: "ufds", scope: !1231, file: !31, line: 52, baseType: !1234, size: 32)
!1234 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1235, size: 32)
!1235 = !DICompositeType(tag: DW_TAG_structure_type, name: "pollfd", file: !31, line: 13, flags: DIFlagFwdDecl)
!1236 = !DIDerivedType(tag: DW_TAG_member, name: "nfds", scope: !1231, file: !31, line: 53, baseType: !198, size: 32, offset: 32)
!1237 = !DIDerivedType(tag: DW_TAG_member, name: "has_timeout", scope: !1231, file: !31, line: 54, baseType: !198, size: 32, offset: 64)
!1238 = !DIDerivedType(tag: DW_TAG_member, name: "tv_sec", scope: !1231, file: !31, line: 55, baseType: !259, size: 32, offset: 96)
!1239 = !DIDerivedType(tag: DW_TAG_member, name: "tv_nsec", scope: !1231, file: !31, line: 56, baseType: !259, size: 32, offset: 128)
!1240 = !DIDerivedType(tag: DW_TAG_member, name: "pid", scope: !980, file: !981, line: 700, baseType: !1241, size: 32, offset: 6144)
!1241 = !DIDerivedType(tag: DW_TAG_typedef, name: "pid_t", file: !144, line: 22, baseType: !1242)
!1242 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_pid_t", file: !202, line: 28, baseType: !198)
!1243 = !DIDerivedType(tag: DW_TAG_member, name: "tgid", scope: !980, file: !981, line: 701, baseType: !1241, size: 32, offset: 6176)
!1244 = !DIDerivedType(tag: DW_TAG_member, name: "real_parent", scope: !980, file: !981, line: 714, baseType: !979, size: 32, offset: 6208)
!1245 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !980, file: !981, line: 717, baseType: !979, size: 32, offset: 6240)
!1246 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !980, file: !981, line: 722, baseType: !547, size: 64, offset: 6272)
!1247 = !DIDerivedType(tag: DW_TAG_member, name: "sibling", scope: !980, file: !981, line: 723, baseType: !547, size: 64, offset: 6336)
!1248 = !DIDerivedType(tag: DW_TAG_member, name: "group_leader", scope: !980, file: !981, line: 724, baseType: !979, size: 32, offset: 6400)
!1249 = !DIDerivedType(tag: DW_TAG_member, name: "ptraced", scope: !980, file: !981, line: 732, baseType: !547, size: 64, offset: 6432)
!1250 = !DIDerivedType(tag: DW_TAG_member, name: "ptrace_entry", scope: !980, file: !981, line: 733, baseType: !547, size: 64, offset: 6496)
!1251 = !DIDerivedType(tag: DW_TAG_member, name: "pids", scope: !980, file: !981, line: 736, baseType: !1252, size: 288, offset: 6560)
!1252 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1253, size: 288, elements: !525)
!1253 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "pid_link", file: !58, line: 72, size: 96, elements: !1254)
!1254 = !{!1255, !1262}
!1255 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !1253, file: !58, line: 74, baseType: !1256, size: 64)
!1256 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hlist_node", file: !144, line: 193, size: 64, elements: !1257)
!1257 = !{!1258, !1260}
!1258 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1256, file: !144, line: 194, baseType: !1259, size: 32)
!1259 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1256, size: 32)
!1260 = !DIDerivedType(tag: DW_TAG_member, name: "pprev", scope: !1256, file: !144, line: 194, baseType: !1261, size: 32, offset: 32)
!1261 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1259, size: 32)
!1262 = !DIDerivedType(tag: DW_TAG_member, name: "pid", scope: !1253, file: !58, line: 75, baseType: !1263, size: 32, offset: 64)
!1263 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1264, size: 32)
!1264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "pid", file: !58, line: 60, size: 352, elements: !1265)
!1265 = !{!1266, !1267, !1268, !1273, !1274}
!1266 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1264, file: !58, line: 62, baseType: !722, size: 32)
!1267 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !1264, file: !58, line: 63, baseType: !7, size: 32, offset: 32)
!1268 = !DIDerivedType(tag: DW_TAG_member, name: "tasks", scope: !1264, file: !58, line: 65, baseType: !1269, size: 96, offset: 64)
!1269 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1270, size: 96, elements: !525)
!1270 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hlist_head", file: !144, line: 189, size: 32, elements: !1271)
!1271 = !{!1272}
!1272 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !1270, file: !144, line: 190, baseType: !1259, size: 32)
!1273 = !DIDerivedType(tag: DW_TAG_member, name: "rcu", scope: !1264, file: !58, line: 66, baseType: !293, size: 64, align: 32, offset: 160)
!1274 = !DIDerivedType(tag: DW_TAG_member, name: "numbers", scope: !1264, file: !58, line: 67, baseType: !1275, size: 128, offset: 224)
!1275 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1276, size: 128, elements: !1134)
!1276 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "upid", file: !58, line: 53, size: 128, elements: !1277)
!1277 = !{!1278, !1279, !1282}
!1278 = !DIDerivedType(tag: DW_TAG_member, name: "nr", scope: !1276, file: !58, line: 55, baseType: !198, size: 32)
!1279 = !DIDerivedType(tag: DW_TAG_member, name: "ns", scope: !1276, file: !58, line: 56, baseType: !1280, size: 32, offset: 32)
!1280 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1281, size: 32)
!1281 = !DICompositeType(tag: DW_TAG_structure_type, name: "pid_namespace", file: !58, line: 56, flags: DIFlagFwdDecl)
!1282 = !DIDerivedType(tag: DW_TAG_member, name: "pid_chain", scope: !1276, file: !58, line: 57, baseType: !1256, size: 64, offset: 64)
!1283 = !DIDerivedType(tag: DW_TAG_member, name: "thread_group", scope: !980, file: !981, line: 737, baseType: !547, size: 64, offset: 6848)
!1284 = !DIDerivedType(tag: DW_TAG_member, name: "thread_node", scope: !980, file: !981, line: 738, baseType: !547, size: 64, offset: 6912)
!1285 = !DIDerivedType(tag: DW_TAG_member, name: "vfork_done", scope: !980, file: !981, line: 740, baseType: !1286, size: 32, offset: 6976)
!1286 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1287, size: 32)
!1287 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "completion", file: !1288, line: 29, size: 128, elements: !1289)
!1288 = !DIFile(filename: "./include/linux/completion.h", directory: "/home/swb/ldr-linux")
!1289 = !{!1290, !1291}
!1290 = !DIDerivedType(tag: DW_TAG_member, name: "done", scope: !1287, file: !1288, line: 30, baseType: !7, size: 32)
!1291 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !1287, file: !1288, line: 31, baseType: !873, size: 96, offset: 32)
!1292 = !DIDerivedType(tag: DW_TAG_member, name: "set_child_tid", scope: !980, file: !981, line: 743, baseType: !536, size: 32, offset: 7008)
!1293 = !DIDerivedType(tag: DW_TAG_member, name: "clear_child_tid", scope: !980, file: !981, line: 746, baseType: !536, size: 32, offset: 7040)
!1294 = !DIDerivedType(tag: DW_TAG_member, name: "utime", scope: !980, file: !981, line: 748, baseType: !341, size: 64, offset: 7104)
!1295 = !DIDerivedType(tag: DW_TAG_member, name: "stime", scope: !980, file: !981, line: 749, baseType: !341, size: 64, offset: 7168)
!1296 = !DIDerivedType(tag: DW_TAG_member, name: "gtime", scope: !980, file: !981, line: 754, baseType: !341, size: 64, offset: 7232)
!1297 = !DIDerivedType(tag: DW_TAG_member, name: "prev_cputime", scope: !980, file: !981, line: 755, baseType: !1298, size: 192, offset: 7296)
!1298 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "prev_cputime", file: !981, line: 237, size: 192, elements: !1299)
!1299 = !{!1300, !1301, !1302}
!1300 = !DIDerivedType(tag: DW_TAG_member, name: "utime", scope: !1298, file: !981, line: 239, baseType: !341, size: 64)
!1301 = !DIDerivedType(tag: DW_TAG_member, name: "stime", scope: !1298, file: !981, line: 240, baseType: !341, size: 64, offset: 64)
!1302 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !1298, file: !981, line: 241, baseType: !976, size: 32, offset: 128)
!1303 = !DIDerivedType(tag: DW_TAG_member, name: "nvcsw", scope: !980, file: !981, line: 764, baseType: !259, size: 32, offset: 7488)
!1304 = !DIDerivedType(tag: DW_TAG_member, name: "nivcsw", scope: !980, file: !981, line: 765, baseType: !259, size: 32, offset: 7520)
!1305 = !DIDerivedType(tag: DW_TAG_member, name: "start_time", scope: !980, file: !981, line: 768, baseType: !341, size: 64, offset: 7552)
!1306 = !DIDerivedType(tag: DW_TAG_member, name: "real_start_time", scope: !980, file: !981, line: 771, baseType: !341, size: 64, offset: 7616)
!1307 = !DIDerivedType(tag: DW_TAG_member, name: "min_flt", scope: !980, file: !981, line: 774, baseType: !259, size: 32, offset: 7680)
!1308 = !DIDerivedType(tag: DW_TAG_member, name: "maj_flt", scope: !980, file: !981, line: 775, baseType: !259, size: 32, offset: 7712)
!1309 = !DIDerivedType(tag: DW_TAG_member, name: "cputime_expires", scope: !980, file: !981, line: 778, baseType: !1310, size: 192, offset: 7744)
!1310 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "task_cputime", file: !981, line: 255, size: 192, elements: !1311)
!1311 = !{!1312, !1313, !1314}
!1312 = !DIDerivedType(tag: DW_TAG_member, name: "utime", scope: !1310, file: !981, line: 256, baseType: !341, size: 64)
!1313 = !DIDerivedType(tag: DW_TAG_member, name: "stime", scope: !1310, file: !981, line: 257, baseType: !341, size: 64, offset: 64)
!1314 = !DIDerivedType(tag: DW_TAG_member, name: "sum_exec_runtime", scope: !1310, file: !981, line: 258, baseType: !342, size: 64, offset: 128)
!1315 = !DIDerivedType(tag: DW_TAG_member, name: "cpu_timers", scope: !980, file: !981, line: 779, baseType: !1316, size: 192, offset: 7936)
!1316 = !DICompositeType(tag: DW_TAG_array_type, baseType: !547, size: 192, elements: !525)
!1317 = !DIDerivedType(tag: DW_TAG_member, name: "ptracer_cred", scope: !980, file: !981, line: 785, baseType: !1318, size: 32, offset: 8128)
!1318 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1319, size: 32)
!1319 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1320)
!1320 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cred", file: !1321, line: 111, size: 960, elements: !1322)
!1321 = !DIFile(filename: "./include/linux/cred.h", directory: "/home/swb/ldr-linux")
!1322 = !{!1323, !1324, !1325, !1326, !1327, !1328, !1329, !1330, !1331, !1332, !1333, !1340, !1341, !1342, !1343, !1344, !1345, !1438, !1439, !1440, !1441, !1459, !1462, !1472}
!1323 = !DIDerivedType(tag: DW_TAG_member, name: "usage", scope: !1320, file: !1321, line: 112, baseType: !722, size: 32)
!1324 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !1320, file: !1321, line: 120, baseType: !354, size: 32, offset: 32)
!1325 = !DIDerivedType(tag: DW_TAG_member, name: "gid", scope: !1320, file: !1321, line: 121, baseType: !362, size: 32, offset: 64)
!1326 = !DIDerivedType(tag: DW_TAG_member, name: "suid", scope: !1320, file: !1321, line: 122, baseType: !354, size: 32, offset: 96)
!1327 = !DIDerivedType(tag: DW_TAG_member, name: "sgid", scope: !1320, file: !1321, line: 123, baseType: !362, size: 32, offset: 128)
!1328 = !DIDerivedType(tag: DW_TAG_member, name: "euid", scope: !1320, file: !1321, line: 124, baseType: !354, size: 32, offset: 160)
!1329 = !DIDerivedType(tag: DW_TAG_member, name: "egid", scope: !1320, file: !1321, line: 125, baseType: !362, size: 32, offset: 192)
!1330 = !DIDerivedType(tag: DW_TAG_member, name: "fsuid", scope: !1320, file: !1321, line: 126, baseType: !354, size: 32, offset: 224)
!1331 = !DIDerivedType(tag: DW_TAG_member, name: "fsgid", scope: !1320, file: !1321, line: 127, baseType: !362, size: 32, offset: 256)
!1332 = !DIDerivedType(tag: DW_TAG_member, name: "securebits", scope: !1320, file: !1321, line: 128, baseType: !7, size: 32, offset: 288)
!1333 = !DIDerivedType(tag: DW_TAG_member, name: "cap_inheritable", scope: !1320, file: !1321, line: 129, baseType: !1334, size: 64, offset: 320)
!1334 = !DIDerivedType(tag: DW_TAG_typedef, name: "kernel_cap_t", file: !1335, line: 26, baseType: !1336)
!1335 = !DIFile(filename: "./include/linux/capability.h", directory: "/home/swb/ldr-linux")
!1336 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_cap_struct", file: !1335, line: 24, size: 64, elements: !1337)
!1337 = !{!1338}
!1338 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !1336, file: !1335, line: 25, baseType: !1339, size: 64)
!1339 = !DICompositeType(tag: DW_TAG_array_type, baseType: !434, size: 64, elements: !520)
!1340 = !DIDerivedType(tag: DW_TAG_member, name: "cap_permitted", scope: !1320, file: !1321, line: 130, baseType: !1334, size: 64, offset: 384)
!1341 = !DIDerivedType(tag: DW_TAG_member, name: "cap_effective", scope: !1320, file: !1321, line: 131, baseType: !1334, size: 64, offset: 448)
!1342 = !DIDerivedType(tag: DW_TAG_member, name: "cap_bset", scope: !1320, file: !1321, line: 132, baseType: !1334, size: 64, offset: 512)
!1343 = !DIDerivedType(tag: DW_TAG_member, name: "cap_ambient", scope: !1320, file: !1321, line: 133, baseType: !1334, size: 64, offset: 576)
!1344 = !DIDerivedType(tag: DW_TAG_member, name: "jit_keyring", scope: !1320, file: !1321, line: 135, baseType: !346, size: 8, offset: 640)
!1345 = !DIDerivedType(tag: DW_TAG_member, name: "session_keyring", scope: !1320, file: !1321, line: 137, baseType: !1346, size: 32, offset: 672)
!1346 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1347, size: 32)
!1347 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "key", file: !1348, line: 154, size: 928, elements: !1349)
!1348 = !DIFile(filename: "./include/linux/key.h", directory: "/home/swb/ldr-linux")
!1349 = !{!1350, !1356, !1360, !1365, !1366, !1369, !1370, !1376, !1377, !1378, !1379, !1381, !1382, !1383, !1385, !1386, !1402, !1423}
!1350 = !DIDerivedType(tag: DW_TAG_member, name: "usage", scope: !1347, file: !1348, line: 155, baseType: !1351, size: 32)
!1351 = !DIDerivedType(tag: DW_TAG_typedef, name: "refcount_t", file: !1352, line: 20, baseType: !1353)
!1352 = !DIFile(filename: "./include/linux/refcount.h", directory: "/home/swb/ldr-linux")
!1353 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "refcount_struct", file: !1352, line: 18, size: 32, elements: !1354)
!1354 = !{!1355}
!1355 = !DIDerivedType(tag: DW_TAG_member, name: "refs", scope: !1353, file: !1352, line: 19, baseType: !722, size: 32)
!1356 = !DIDerivedType(tag: DW_TAG_member, name: "serial", scope: !1347, file: !1348, line: 156, baseType: !1357, size: 32, offset: 32)
!1357 = !DIDerivedType(tag: DW_TAG_typedef, name: "key_serial_t", file: !1348, line: 32, baseType: !1358)
!1358 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !144, line: 103, baseType: !1359)
!1359 = !DIDerivedType(tag: DW_TAG_typedef, name: "__s32", file: !435, line: 26, baseType: !198)
!1360 = !DIDerivedType(tag: DW_TAG_member, scope: !1347, file: !1348, line: 157, baseType: !1361, size: 96, offset: 64)
!1361 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1347, file: !1348, line: 157, size: 96, elements: !1362)
!1362 = !{!1363, !1364}
!1363 = !DIDerivedType(tag: DW_TAG_member, name: "graveyard_link", scope: !1361, file: !1348, line: 158, baseType: !547, size: 64)
!1364 = !DIDerivedType(tag: DW_TAG_member, name: "serial_node", scope: !1361, file: !1348, line: 159, baseType: !730, size: 96, align: 32)
!1365 = !DIDerivedType(tag: DW_TAG_member, name: "sem", scope: !1347, file: !1348, line: 161, baseType: !970, size: 192, offset: 160)
!1366 = !DIDerivedType(tag: DW_TAG_member, name: "user", scope: !1347, file: !1348, line: 162, baseType: !1367, size: 32, offset: 352)
!1367 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1368, size: 32)
!1368 = !DICompositeType(tag: DW_TAG_structure_type, name: "key_user", file: !1348, line: 162, flags: DIFlagFwdDecl)
!1369 = !DIDerivedType(tag: DW_TAG_member, name: "security", scope: !1347, file: !1348, line: 163, baseType: !199, size: 32, offset: 384)
!1370 = !DIDerivedType(tag: DW_TAG_member, scope: !1347, file: !1348, line: 164, baseType: !1371, size: 32, offset: 416)
!1371 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1347, file: !1348, line: 164, size: 32, elements: !1372)
!1372 = !{!1373, !1375}
!1373 = !DIDerivedType(tag: DW_TAG_member, name: "expiry", scope: !1371, file: !1348, line: 165, baseType: !1374, size: 32)
!1374 = !DIDerivedType(tag: DW_TAG_typedef, name: "time_t", file: !144, line: 70, baseType: !460)
!1375 = !DIDerivedType(tag: DW_TAG_member, name: "revoked_at", scope: !1371, file: !1348, line: 166, baseType: !1374, size: 32)
!1376 = !DIDerivedType(tag: DW_TAG_member, name: "last_used_at", scope: !1347, file: !1348, line: 168, baseType: !1374, size: 32, offset: 448)
!1377 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !1347, file: !1348, line: 169, baseType: !354, size: 32, offset: 480)
!1378 = !DIDerivedType(tag: DW_TAG_member, name: "gid", scope: !1347, file: !1348, line: 170, baseType: !362, size: 32, offset: 512)
!1379 = !DIDerivedType(tag: DW_TAG_member, name: "perm", scope: !1347, file: !1348, line: 171, baseType: !1380, size: 32, offset: 544)
!1380 = !DIDerivedType(tag: DW_TAG_typedef, name: "key_perm_t", file: !1348, line: 35, baseType: !481)
!1381 = !DIDerivedType(tag: DW_TAG_member, name: "quotalen", scope: !1347, file: !1348, line: 172, baseType: !271, size: 16, offset: 576)
!1382 = !DIDerivedType(tag: DW_TAG_member, name: "datalen", scope: !1347, file: !1348, line: 173, baseType: !271, size: 16, offset: 592)
!1383 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !1347, file: !1348, line: 177, baseType: !1384, size: 16, offset: 608)
!1384 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!1385 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1347, file: !1348, line: 184, baseType: !259, size: 32, offset: 640)
!1386 = !DIDerivedType(tag: DW_TAG_member, scope: !1347, file: !1348, line: 201, baseType: !1387, size: 96, offset: 672)
!1387 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1347, file: !1348, line: 201, size: 96, elements: !1388)
!1388 = !{!1389, !1397}
!1389 = !DIDerivedType(tag: DW_TAG_member, name: "index_key", scope: !1387, file: !1348, line: 202, baseType: !1390, size: 96)
!1390 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "keyring_index_key", file: !1348, line: 87, size: 96, elements: !1391)
!1391 = !{!1392, !1395, !1396}
!1392 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !1390, file: !1348, line: 88, baseType: !1393, size: 32)
!1393 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1394, size: 32)
!1394 = !DICompositeType(tag: DW_TAG_structure_type, name: "key_type", file: !1348, line: 82, flags: DIFlagFwdDecl)
!1395 = !DIDerivedType(tag: DW_TAG_member, name: "description", scope: !1390, file: !1348, line: 89, baseType: !157, size: 32, offset: 32)
!1396 = !DIDerivedType(tag: DW_TAG_member, name: "desc_len", scope: !1390, file: !1348, line: 90, baseType: !200, size: 32, offset: 64)
!1397 = !DIDerivedType(tag: DW_TAG_member, scope: !1387, file: !1348, line: 203, baseType: !1398, size: 64)
!1398 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1387, file: !1348, line: 203, size: 64, elements: !1399)
!1399 = !{!1400, !1401}
!1400 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !1398, file: !1348, line: 204, baseType: !1393, size: 32)
!1401 = !DIDerivedType(tag: DW_TAG_member, name: "description", scope: !1398, file: !1348, line: 205, baseType: !254, size: 32, offset: 32)
!1402 = !DIDerivedType(tag: DW_TAG_member, scope: !1347, file: !1348, line: 213, baseType: !1403, size: 128, offset: 768)
!1403 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1347, file: !1348, line: 213, size: 128, elements: !1404)
!1404 = !{!1405, !1411}
!1405 = !DIDerivedType(tag: DW_TAG_member, name: "payload", scope: !1403, file: !1348, line: 214, baseType: !1406, size: 128)
!1406 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "key_payload", file: !1348, line: 93, size: 128, elements: !1407)
!1407 = !{!1408, !1409}
!1408 = !DIDerivedType(tag: DW_TAG_member, name: "rcu_data0", scope: !1406, file: !1348, line: 94, baseType: !199, size: 32)
!1409 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1406, file: !1348, line: 95, baseType: !1410, size: 128)
!1410 = !DICompositeType(tag: DW_TAG_array_type, baseType: !199, size: 128, elements: !1104)
!1411 = !DIDerivedType(tag: DW_TAG_member, scope: !1403, file: !1348, line: 215, baseType: !1412, size: 128)
!1412 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1403, file: !1348, line: 215, size: 128, elements: !1413)
!1413 = !{!1414, !1415}
!1414 = !DIDerivedType(tag: DW_TAG_member, name: "name_link", scope: !1412, file: !1348, line: 217, baseType: !547, size: 64)
!1415 = !DIDerivedType(tag: DW_TAG_member, name: "keys", scope: !1412, file: !1348, line: 218, baseType: !1416, size: 64, offset: 64)
!1416 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "assoc_array", file: !1417, line: 26, size: 64, elements: !1418)
!1417 = !DIFile(filename: "./include/linux/assoc_array.h", directory: "/home/swb/ldr-linux")
!1418 = !{!1419, !1422}
!1419 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !1416, file: !1417, line: 27, baseType: !1420, size: 32)
!1420 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1421, size: 32)
!1421 = !DICompositeType(tag: DW_TAG_structure_type, name: "assoc_array_ptr", file: !1417, line: 27, flags: DIFlagFwdDecl)
!1422 = !DIDerivedType(tag: DW_TAG_member, name: "nr_leaves_on_tree", scope: !1416, file: !1417, line: 28, baseType: !259, size: 32, offset: 32)
!1423 = !DIDerivedType(tag: DW_TAG_member, name: "restrict_link", scope: !1347, file: !1348, line: 233, baseType: !1424, size: 32, offset: 896)
!1424 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1425, size: 32)
!1425 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "key_restriction", file: !1348, line: 135, size: 96, elements: !1426)
!1426 = !{!1427, !1436, !1437}
!1427 = !DIDerivedType(tag: DW_TAG_member, name: "check", scope: !1425, file: !1348, line: 136, baseType: !1428, size: 32)
!1428 = !DIDerivedType(tag: DW_TAG_typedef, name: "key_restrict_link_func_t", file: !1348, line: 130, baseType: !1429)
!1429 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1430, size: 32)
!1430 = !DISubroutineType(types: !1431)
!1431 = !{!198, !1346, !1432, !1434, !1346}
!1432 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1433, size: 32)
!1433 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1394)
!1434 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1435, size: 32)
!1435 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1406)
!1436 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !1425, file: !1348, line: 137, baseType: !1346, size: 32, offset: 32)
!1437 = !DIDerivedType(tag: DW_TAG_member, name: "keytype", scope: !1425, file: !1348, line: 138, baseType: !1393, size: 32, offset: 64)
!1438 = !DIDerivedType(tag: DW_TAG_member, name: "process_keyring", scope: !1320, file: !1321, line: 138, baseType: !1346, size: 32, offset: 704)
!1439 = !DIDerivedType(tag: DW_TAG_member, name: "thread_keyring", scope: !1320, file: !1321, line: 139, baseType: !1346, size: 32, offset: 736)
!1440 = !DIDerivedType(tag: DW_TAG_member, name: "request_key_auth", scope: !1320, file: !1321, line: 140, baseType: !1346, size: 32, offset: 768)
!1441 = !DIDerivedType(tag: DW_TAG_member, name: "user", scope: !1320, file: !1321, line: 145, baseType: !1442, size: 32, offset: 800)
!1442 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1443, size: 32)
!1443 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "user_struct", file: !1444, line: 13, size: 448, elements: !1445)
!1444 = !DIFile(filename: "./include/linux/sched/user.h", directory: "/home/swb/ldr-linux")
!1445 = !{!1446, !1447, !1448, !1449, !1450, !1451, !1452, !1453, !1454, !1455, !1456, !1457, !1458}
!1446 = !DIDerivedType(tag: DW_TAG_member, name: "__count", scope: !1443, file: !1444, line: 14, baseType: !722, size: 32)
!1447 = !DIDerivedType(tag: DW_TAG_member, name: "processes", scope: !1443, file: !1444, line: 15, baseType: !722, size: 32, offset: 32)
!1448 = !DIDerivedType(tag: DW_TAG_member, name: "sigpending", scope: !1443, file: !1444, line: 16, baseType: !722, size: 32, offset: 64)
!1449 = !DIDerivedType(tag: DW_TAG_member, name: "epoll_watches", scope: !1443, file: !1444, line: 21, baseType: !819, size: 32, offset: 96)
!1450 = !DIDerivedType(tag: DW_TAG_member, name: "mq_bytes", scope: !1443, file: !1444, line: 25, baseType: !259, size: 32, offset: 128)
!1451 = !DIDerivedType(tag: DW_TAG_member, name: "locked_shm", scope: !1443, file: !1444, line: 27, baseType: !259, size: 32, offset: 160)
!1452 = !DIDerivedType(tag: DW_TAG_member, name: "unix_inflight", scope: !1443, file: !1444, line: 28, baseType: !259, size: 32, offset: 192)
!1453 = !DIDerivedType(tag: DW_TAG_member, name: "pipe_bufs", scope: !1443, file: !1444, line: 29, baseType: !819, size: 32, offset: 224)
!1454 = !DIDerivedType(tag: DW_TAG_member, name: "uid_keyring", scope: !1443, file: !1444, line: 32, baseType: !1346, size: 32, offset: 256)
!1455 = !DIDerivedType(tag: DW_TAG_member, name: "session_keyring", scope: !1443, file: !1444, line: 33, baseType: !1346, size: 32, offset: 288)
!1456 = !DIDerivedType(tag: DW_TAG_member, name: "uidhash_node", scope: !1443, file: !1444, line: 37, baseType: !1256, size: 64, offset: 320)
!1457 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !1443, file: !1444, line: 38, baseType: !354, size: 32, offset: 384)
!1458 = !DIDerivedType(tag: DW_TAG_member, name: "locked_vm", scope: !1443, file: !1444, line: 42, baseType: !819, size: 32, offset: 416)
!1459 = !DIDerivedType(tag: DW_TAG_member, name: "user_ns", scope: !1320, file: !1321, line: 146, baseType: !1460, size: 32, offset: 832)
!1460 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1461, size: 32)
!1461 = !DICompositeType(tag: DW_TAG_structure_type, name: "user_namespace", file: !355, line: 18, flags: DIFlagFwdDecl)
!1462 = !DIDerivedType(tag: DW_TAG_member, name: "group_info", scope: !1320, file: !1321, line: 147, baseType: !1463, size: 32, offset: 864)
!1463 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1464, size: 32)
!1464 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "group_info", file: !1321, line: 30, size: 64, elements: !1465)
!1465 = !{!1466, !1467, !1468}
!1466 = !DIDerivedType(tag: DW_TAG_member, name: "usage", scope: !1464, file: !1321, line: 31, baseType: !722, size: 32)
!1467 = !DIDerivedType(tag: DW_TAG_member, name: "ngroups", scope: !1464, file: !1321, line: 32, baseType: !198, size: 32, offset: 32)
!1468 = !DIDerivedType(tag: DW_TAG_member, name: "gid", scope: !1464, file: !1321, line: 33, baseType: !1469, offset: 64)
!1469 = !DICompositeType(tag: DW_TAG_array_type, baseType: !362, elements: !1470)
!1470 = !{!1471}
!1471 = !DISubrange(count: 0)
!1472 = !DIDerivedType(tag: DW_TAG_member, name: "rcu", scope: !1320, file: !1321, line: 148, baseType: !293, size: 64, align: 32, offset: 896)
!1473 = !DIDerivedType(tag: DW_TAG_member, name: "real_cred", scope: !980, file: !981, line: 788, baseType: !1318, size: 32, offset: 8160)
!1474 = !DIDerivedType(tag: DW_TAG_member, name: "cred", scope: !980, file: !981, line: 791, baseType: !1318, size: 32, offset: 8192)
!1475 = !DIDerivedType(tag: DW_TAG_member, name: "comm", scope: !980, file: !981, line: 800, baseType: !1476, size: 128, offset: 8224)
!1476 = !DICompositeType(tag: DW_TAG_array_type, baseType: !159, size: 128, elements: !1477)
!1477 = !{!1478}
!1478 = !DISubrange(count: 16)
!1479 = !DIDerivedType(tag: DW_TAG_member, name: "nameidata", scope: !980, file: !981, line: 802, baseType: !1480, size: 32, offset: 8352)
!1480 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1481, size: 32)
!1481 = !DICompositeType(tag: DW_TAG_structure_type, name: "nameidata", file: !981, line: 41, flags: DIFlagFwdDecl)
!1482 = !DIDerivedType(tag: DW_TAG_member, name: "sysvsem", scope: !980, file: !981, line: 805, baseType: !1483, size: 32, offset: 8384)
!1483 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sysv_sem", file: !1484, line: 50, size: 32, elements: !1485)
!1484 = !DIFile(filename: "./include/linux/sem.h", directory: "/home/swb/ldr-linux")
!1485 = !{!1486}
!1486 = !DIDerivedType(tag: DW_TAG_member, name: "undo_list", scope: !1483, file: !1484, line: 51, baseType: !1487, size: 32)
!1487 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1488, size: 32)
!1488 = !DICompositeType(tag: DW_TAG_structure_type, name: "sem_undo_list", file: !1484, line: 51, flags: DIFlagFwdDecl)
!1489 = !DIDerivedType(tag: DW_TAG_member, name: "sysvshm", scope: !980, file: !981, line: 806, baseType: !1490, size: 64, offset: 8416)
!1490 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sysv_shm", file: !1491, line: 33, size: 64, elements: !1492)
!1491 = !DIFile(filename: "./include/linux/shm.h", directory: "/home/swb/ldr-linux")
!1492 = !{!1493}
!1493 = !DIDerivedType(tag: DW_TAG_member, name: "shm_clist", scope: !1490, file: !1491, line: 34, baseType: !547, size: 64)
!1494 = !DIDerivedType(tag: DW_TAG_member, name: "fs", scope: !980, file: !981, line: 812, baseType: !1495, size: 32, offset: 8480)
!1495 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1496, size: 32)
!1496 = !DICompositeType(tag: DW_TAG_structure_type, name: "fs_struct", file: !981, line: 37, flags: DIFlagFwdDecl)
!1497 = !DIDerivedType(tag: DW_TAG_member, name: "files", scope: !980, file: !981, line: 815, baseType: !1498, size: 32, offset: 8512)
!1498 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1499, size: 32)
!1499 = !DICompositeType(tag: DW_TAG_structure_type, name: "files_struct", file: !36, line: 1095, flags: DIFlagFwdDecl)
!1500 = !DIDerivedType(tag: DW_TAG_member, name: "nsproxy", scope: !980, file: !981, line: 818, baseType: !1501, size: 32, offset: 8544)
!1501 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1502, size: 32)
!1502 = !DICompositeType(tag: DW_TAG_structure_type, name: "nsproxy", file: !1503, line: 35, flags: DIFlagFwdDecl)
!1503 = !DIFile(filename: "./include/linux/sysctl.h", directory: "/home/swb/ldr-linux")
!1504 = !DIDerivedType(tag: DW_TAG_member, name: "signal", scope: !980, file: !981, line: 821, baseType: !1505, size: 32, offset: 8576)
!1505 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1506, size: 32)
!1506 = !DICompositeType(tag: DW_TAG_structure_type, name: "signal_struct", file: !1348, line: 79, flags: DIFlagFwdDecl)
!1507 = !DIDerivedType(tag: DW_TAG_member, name: "sighand", scope: !980, file: !981, line: 822, baseType: !1508, size: 32, offset: 8608)
!1508 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1509, size: 32)
!1509 = !DICompositeType(tag: DW_TAG_structure_type, name: "sighand_struct", file: !981, line: 52, flags: DIFlagFwdDecl)
!1510 = !DIDerivedType(tag: DW_TAG_member, name: "blocked", scope: !980, file: !981, line: 823, baseType: !1511, size: 64, offset: 8640)
!1511 = !DIDerivedType(tag: DW_TAG_typedef, name: "sigset_t", file: !1512, line: 18, baseType: !1513)
!1512 = !DIFile(filename: "./arch/arm/include/asm/signal.h", directory: "/home/swb/ldr-linux")
!1513 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1512, line: 16, size: 64, elements: !1514)
!1514 = !{!1515}
!1515 = !DIDerivedType(tag: DW_TAG_member, name: "sig", scope: !1513, file: !1512, line: 17, baseType: !1516, size: 64)
!1516 = !DICompositeType(tag: DW_TAG_array_type, baseType: !259, size: 64, elements: !520)
!1517 = !DIDerivedType(tag: DW_TAG_member, name: "real_blocked", scope: !980, file: !981, line: 824, baseType: !1511, size: 64, offset: 8704)
!1518 = !DIDerivedType(tag: DW_TAG_member, name: "saved_sigmask", scope: !980, file: !981, line: 826, baseType: !1511, size: 64, offset: 8768)
!1519 = !DIDerivedType(tag: DW_TAG_member, name: "pending", scope: !980, file: !981, line: 827, baseType: !1520, size: 128, offset: 8832)
!1520 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sigpending", file: !1521, line: 26, size: 128, elements: !1522)
!1521 = !DIFile(filename: "./include/linux/signal_types.h", directory: "/home/swb/ldr-linux")
!1522 = !{!1523, !1524}
!1523 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !1520, file: !1521, line: 27, baseType: !547, size: 64)
!1524 = !DIDerivedType(tag: DW_TAG_member, name: "signal", scope: !1520, file: !1521, line: 28, baseType: !1511, size: 64, offset: 64)
!1525 = !DIDerivedType(tag: DW_TAG_member, name: "sas_ss_sp", scope: !980, file: !981, line: 828, baseType: !259, size: 32, offset: 8960)
!1526 = !DIDerivedType(tag: DW_TAG_member, name: "sas_ss_size", scope: !980, file: !981, line: 829, baseType: !200, size: 32, offset: 8992)
!1527 = !DIDerivedType(tag: DW_TAG_member, name: "sas_ss_flags", scope: !980, file: !981, line: 830, baseType: !7, size: 32, offset: 9024)
!1528 = !DIDerivedType(tag: DW_TAG_member, name: "task_works", scope: !980, file: !981, line: 832, baseType: !296, size: 32, offset: 9056)
!1529 = !DIDerivedType(tag: DW_TAG_member, name: "audit_context", scope: !980, file: !981, line: 834, baseType: !1530, size: 32, offset: 9088)
!1530 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1531, size: 32)
!1531 = !DICompositeType(tag: DW_TAG_structure_type, name: "audit_context", file: !1532, line: 18, flags: DIFlagFwdDecl)
!1532 = !DIFile(filename: "./include/linux/selinux.h", directory: "/home/swb/ldr-linux")
!1533 = !DIDerivedType(tag: DW_TAG_member, name: "seccomp", scope: !980, file: !981, line: 839, baseType: !1534, size: 64, offset: 9120)
!1534 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seccomp", file: !1535, line: 28, size: 64, elements: !1536)
!1535 = !DIFile(filename: "./include/linux/seccomp.h", directory: "/home/swb/ldr-linux")
!1536 = !{!1537, !1538}
!1537 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !1534, file: !1535, line: 29, baseType: !198, size: 32)
!1538 = !DIDerivedType(tag: DW_TAG_member, name: "filter", scope: !1534, file: !1535, line: 30, baseType: !1539, size: 32, offset: 32)
!1539 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1540, size: 32)
!1540 = !DICompositeType(tag: DW_TAG_structure_type, name: "seccomp_filter", file: !1535, line: 16, flags: DIFlagFwdDecl)
!1541 = !DIDerivedType(tag: DW_TAG_member, name: "parent_exec_id", scope: !980, file: !981, line: 842, baseType: !163, size: 32, offset: 9184)
!1542 = !DIDerivedType(tag: DW_TAG_member, name: "self_exec_id", scope: !980, file: !981, line: 843, baseType: !163, size: 32, offset: 9216)
!1543 = !DIDerivedType(tag: DW_TAG_member, name: "alloc_lock", scope: !980, file: !981, line: 846, baseType: !597, size: 32, offset: 9248)
!1544 = !DIDerivedType(tag: DW_TAG_member, name: "pi_lock", scope: !980, file: !981, line: 849, baseType: !976, size: 32, offset: 9280)
!1545 = !DIDerivedType(tag: DW_TAG_member, name: "wake_q", scope: !980, file: !981, line: 851, baseType: !1546, size: 32, offset: 9312)
!1546 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "wake_q_node", file: !981, line: 555, size: 32, elements: !1547)
!1547 = !{!1548}
!1548 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1546, file: !981, line: 556, baseType: !1549, size: 32)
!1549 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1546, size: 32)
!1550 = !DIDerivedType(tag: DW_TAG_member, name: "pi_waiters", scope: !980, file: !981, line: 855, baseType: !1551, size: 64, offset: 9344)
!1551 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rb_root_cached", file: !731, line: 57, size: 64, elements: !1552)
!1552 = !{!1553, !1554}
!1553 = !DIDerivedType(tag: DW_TAG_member, name: "rb_root", scope: !1551, file: !731, line: 58, baseType: !747, size: 32)
!1554 = !DIDerivedType(tag: DW_TAG_member, name: "rb_leftmost", scope: !1551, file: !731, line: 59, baseType: !735, size: 32, offset: 32)
!1555 = !DIDerivedType(tag: DW_TAG_member, name: "pi_top_task", scope: !980, file: !981, line: 857, baseType: !979, size: 32, offset: 9408)
!1556 = !DIDerivedType(tag: DW_TAG_member, name: "pi_blocked_on", scope: !980, file: !981, line: 859, baseType: !1557, size: 32, offset: 9440)
!1557 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1558, size: 32)
!1558 = !DICompositeType(tag: DW_TAG_structure_type, name: "rt_mutex_waiter", file: !981, line: 859, flags: DIFlagFwdDecl)
!1559 = !DIDerivedType(tag: DW_TAG_member, name: "journal_info", scope: !980, file: !981, line: 907, baseType: !199, size: 32, offset: 9472)
!1560 = !DIDerivedType(tag: DW_TAG_member, name: "bio_list", scope: !980, file: !981, line: 910, baseType: !1561, size: 32, offset: 9504)
!1561 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1562, size: 32)
!1562 = !DICompositeType(tag: DW_TAG_structure_type, name: "bio_list", file: !981, line: 34, flags: DIFlagFwdDecl)
!1563 = !DIDerivedType(tag: DW_TAG_member, name: "plug", scope: !980, file: !981, line: 914, baseType: !1564, size: 32, offset: 9536)
!1564 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1565, size: 32)
!1565 = !DICompositeType(tag: DW_TAG_structure_type, name: "blk_plug", file: !981, line: 35, flags: DIFlagFwdDecl)
!1566 = !DIDerivedType(tag: DW_TAG_member, name: "reclaim_state", scope: !980, file: !981, line: 918, baseType: !1567, size: 32, offset: 9568)
!1567 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1568, size: 32)
!1568 = !DICompositeType(tag: DW_TAG_structure_type, name: "reclaim_state", file: !981, line: 47, flags: DIFlagFwdDecl)
!1569 = !DIDerivedType(tag: DW_TAG_member, name: "backing_dev_info", scope: !980, file: !981, line: 920, baseType: !1570, size: 32, offset: 9600)
!1570 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1571, size: 32)
!1571 = !DICompositeType(tag: DW_TAG_structure_type, name: "backing_dev_info", file: !36, line: 42, flags: DIFlagFwdDecl)
!1572 = !DIDerivedType(tag: DW_TAG_member, name: "io_context", scope: !980, file: !981, line: 922, baseType: !1573, size: 32, offset: 9632)
!1573 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1574, size: 32)
!1574 = !DICompositeType(tag: DW_TAG_structure_type, name: "io_context", file: !981, line: 39, flags: DIFlagFwdDecl)
!1575 = !DIDerivedType(tag: DW_TAG_member, name: "ptrace_message", scope: !980, file: !981, line: 925, baseType: !259, size: 32, offset: 9664)
!1576 = !DIDerivedType(tag: DW_TAG_member, name: "last_siginfo", scope: !980, file: !981, line: 926, baseType: !1577, size: 32, offset: 9696)
!1577 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1578, size: 32)
!1578 = !DIDerivedType(tag: DW_TAG_typedef, name: "siginfo_t", file: !1579, line: 119, baseType: !1580)
!1579 = !DIFile(filename: "./include/uapi/asm-generic/siginfo.h", directory: "/home/swb/ldr-linux")
!1580 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "siginfo", file: !1579, line: 49, size: 1024, elements: !1581)
!1581 = !{!1582, !1583, !1584, !1585}
!1582 = !DIDerivedType(tag: DW_TAG_member, name: "si_signo", scope: !1580, file: !1579, line: 50, baseType: !198, size: 32)
!1583 = !DIDerivedType(tag: DW_TAG_member, name: "si_errno", scope: !1580, file: !1579, line: 51, baseType: !198, size: 32, offset: 32)
!1584 = !DIDerivedType(tag: DW_TAG_member, name: "si_code", scope: !1580, file: !1579, line: 52, baseType: !198, size: 32, offset: 64)
!1585 = !DIDerivedType(tag: DW_TAG_member, name: "_sifields", scope: !1580, file: !1579, line: 118, baseType: !1586, size: 928, offset: 96)
!1586 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1580, file: !1579, line: 54, size: 928, elements: !1587)
!1587 = !{!1588, !1592, !1597, !1612, !1618, !1627, !1641, !1646}
!1588 = !DIDerivedType(tag: DW_TAG_member, name: "_pad", scope: !1586, file: !1579, line: 55, baseType: !1589, size: 928)
!1589 = !DICompositeType(tag: DW_TAG_array_type, baseType: !198, size: 928, elements: !1590)
!1590 = !{!1591}
!1591 = !DISubrange(count: 29)
!1592 = !DIDerivedType(tag: DW_TAG_member, name: "_kill", scope: !1586, file: !1579, line: 61, baseType: !1593, size: 64)
!1593 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1586, file: !1579, line: 58, size: 64, elements: !1594)
!1594 = !{!1595, !1596}
!1595 = !DIDerivedType(tag: DW_TAG_member, name: "_pid", scope: !1593, file: !1579, line: 59, baseType: !1242, size: 32)
!1596 = !DIDerivedType(tag: DW_TAG_member, name: "_uid", scope: !1593, file: !1579, line: 60, baseType: !360, size: 32, offset: 32)
!1597 = !DIDerivedType(tag: DW_TAG_member, name: "_timer", scope: !1586, file: !1579, line: 70, baseType: !1598, size: 128)
!1598 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1586, file: !1579, line: 64, size: 128, elements: !1599)
!1599 = !{!1600, !1602, !1603, !1605, !1611}
!1600 = !DIDerivedType(tag: DW_TAG_member, name: "_tid", scope: !1598, file: !1579, line: 65, baseType: !1601, size: 32)
!1601 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_timer_t", file: !202, line: 91, baseType: !198)
!1602 = !DIDerivedType(tag: DW_TAG_member, name: "_overrun", scope: !1598, file: !1579, line: 66, baseType: !198, size: 32, offset: 32)
!1603 = !DIDerivedType(tag: DW_TAG_member, name: "_pad", scope: !1598, file: !1579, line: 67, baseType: !1604, offset: 64)
!1604 = !DICompositeType(tag: DW_TAG_array_type, baseType: !159, elements: !1470)
!1605 = !DIDerivedType(tag: DW_TAG_member, name: "_sigval", scope: !1598, file: !1579, line: 68, baseType: !1606, size: 32, offset: 64)
!1606 = !DIDerivedType(tag: DW_TAG_typedef, name: "sigval_t", file: !1579, line: 11, baseType: !1607)
!1607 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "sigval", file: !1579, line: 8, size: 32, elements: !1608)
!1608 = !{!1609, !1610}
!1609 = !DIDerivedType(tag: DW_TAG_member, name: "sival_int", scope: !1607, file: !1579, line: 9, baseType: !198, size: 32)
!1610 = !DIDerivedType(tag: DW_TAG_member, name: "sival_ptr", scope: !1607, file: !1579, line: 10, baseType: !199, size: 32)
!1611 = !DIDerivedType(tag: DW_TAG_member, name: "_sys_private", scope: !1598, file: !1579, line: 69, baseType: !198, size: 32, offset: 96)
!1612 = !DIDerivedType(tag: DW_TAG_member, name: "_rt", scope: !1586, file: !1579, line: 77, baseType: !1613, size: 96)
!1613 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1586, file: !1579, line: 73, size: 96, elements: !1614)
!1614 = !{!1615, !1616, !1617}
!1615 = !DIDerivedType(tag: DW_TAG_member, name: "_pid", scope: !1613, file: !1579, line: 74, baseType: !1242, size: 32)
!1616 = !DIDerivedType(tag: DW_TAG_member, name: "_uid", scope: !1613, file: !1579, line: 75, baseType: !360, size: 32, offset: 32)
!1617 = !DIDerivedType(tag: DW_TAG_member, name: "_sigval", scope: !1613, file: !1579, line: 76, baseType: !1606, size: 32, offset: 64)
!1618 = !DIDerivedType(tag: DW_TAG_member, name: "_sigchld", scope: !1586, file: !1579, line: 86, baseType: !1619, size: 160)
!1619 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1586, file: !1579, line: 80, size: 160, elements: !1620)
!1620 = !{!1621, !1622, !1623, !1624, !1626}
!1621 = !DIDerivedType(tag: DW_TAG_member, name: "_pid", scope: !1619, file: !1579, line: 81, baseType: !1242, size: 32)
!1622 = !DIDerivedType(tag: DW_TAG_member, name: "_uid", scope: !1619, file: !1579, line: 82, baseType: !360, size: 32, offset: 32)
!1623 = !DIDerivedType(tag: DW_TAG_member, name: "_status", scope: !1619, file: !1579, line: 83, baseType: !198, size: 32, offset: 64)
!1624 = !DIDerivedType(tag: DW_TAG_member, name: "_utime", scope: !1619, file: !1579, line: 84, baseType: !1625, size: 32, offset: 96)
!1625 = !DIDerivedType(tag: DW_TAG_typedef, name: "__kernel_clock_t", file: !202, line: 90, baseType: !461)
!1626 = !DIDerivedType(tag: DW_TAG_member, name: "_stime", scope: !1619, file: !1579, line: 85, baseType: !1625, size: 32, offset: 128)
!1627 = !DIDerivedType(tag: DW_TAG_member, name: "_sigfault", scope: !1586, file: !1579, line: 104, baseType: !1628, size: 128)
!1628 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1586, file: !1579, line: 89, size: 128, elements: !1629)
!1629 = !{!1630, !1631, !1632}
!1630 = !DIDerivedType(tag: DW_TAG_member, name: "_addr", scope: !1628, file: !1579, line: 90, baseType: !199, size: 32)
!1631 = !DIDerivedType(tag: DW_TAG_member, name: "_addr_lsb", scope: !1628, file: !1579, line: 94, baseType: !1384, size: 16, offset: 32)
!1632 = !DIDerivedType(tag: DW_TAG_member, scope: !1628, file: !1579, line: 95, baseType: !1633, size: 64, offset: 64)
!1633 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1628, file: !1579, line: 95, size: 64, elements: !1634)
!1634 = !{!1635, !1640}
!1635 = !DIDerivedType(tag: DW_TAG_member, name: "_addr_bnd", scope: !1633, file: !1579, line: 100, baseType: !1636, size: 64)
!1636 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1633, file: !1579, line: 97, size: 64, elements: !1637)
!1637 = !{!1638, !1639}
!1638 = !DIDerivedType(tag: DW_TAG_member, name: "_lower", scope: !1636, file: !1579, line: 98, baseType: !199, size: 32)
!1639 = !DIDerivedType(tag: DW_TAG_member, name: "_upper", scope: !1636, file: !1579, line: 99, baseType: !199, size: 32, offset: 32)
!1640 = !DIDerivedType(tag: DW_TAG_member, name: "_pkey", scope: !1633, file: !1579, line: 102, baseType: !434, size: 32)
!1641 = !DIDerivedType(tag: DW_TAG_member, name: "_sigpoll", scope: !1586, file: !1579, line: 110, baseType: !1642, size: 64)
!1642 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1586, file: !1579, line: 107, size: 64, elements: !1643)
!1643 = !{!1644, !1645}
!1644 = !DIDerivedType(tag: DW_TAG_member, name: "_band", scope: !1642, file: !1579, line: 108, baseType: !462, size: 32)
!1645 = !DIDerivedType(tag: DW_TAG_member, name: "_fd", scope: !1642, file: !1579, line: 109, baseType: !198, size: 32, offset: 32)
!1646 = !DIDerivedType(tag: DW_TAG_member, name: "_sigsys", scope: !1586, file: !1579, line: 117, baseType: !1647, size: 96)
!1647 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1586, file: !1579, line: 113, size: 96, elements: !1648)
!1648 = !{!1649, !1650, !1651}
!1649 = !DIDerivedType(tag: DW_TAG_member, name: "_call_addr", scope: !1647, file: !1579, line: 114, baseType: !199, size: 32)
!1650 = !DIDerivedType(tag: DW_TAG_member, name: "_syscall", scope: !1647, file: !1579, line: 115, baseType: !198, size: 32, offset: 32)
!1651 = !DIDerivedType(tag: DW_TAG_member, name: "_arch", scope: !1647, file: !1579, line: 116, baseType: !7, size: 32, offset: 64)
!1652 = !DIDerivedType(tag: DW_TAG_member, name: "ioac", scope: !980, file: !981, line: 928, baseType: !1653, offset: 9728)
!1653 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "task_io_accounting", file: !1654, line: 12, elements: !1022)
!1654 = !DIFile(filename: "./include/linux/task_io_accounting.h", directory: "/home/swb/ldr-linux")
!1655 = !DIDerivedType(tag: DW_TAG_member, name: "cgroups", scope: !980, file: !981, line: 947, baseType: !1656, size: 32, offset: 9728)
!1656 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1657, size: 32)
!1657 = !DICompositeType(tag: DW_TAG_structure_type, name: "css_set", file: !981, line: 947, flags: DIFlagFwdDecl)
!1658 = !DIDerivedType(tag: DW_TAG_member, name: "cg_list", scope: !980, file: !981, line: 949, baseType: !547, size: 64, offset: 9760)
!1659 = !DIDerivedType(tag: DW_TAG_member, name: "robust_list", scope: !980, file: !981, line: 956, baseType: !1660, size: 32, offset: 9824)
!1660 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1661, size: 32)
!1661 = !DICompositeType(tag: DW_TAG_structure_type, name: "robust_list_head", file: !981, line: 48, flags: DIFlagFwdDecl)
!1662 = !DIDerivedType(tag: DW_TAG_member, name: "pi_state_list", scope: !980, file: !981, line: 960, baseType: !547, size: 64, offset: 9856)
!1663 = !DIDerivedType(tag: DW_TAG_member, name: "pi_state_cache", scope: !980, file: !981, line: 961, baseType: !1664, size: 32, offset: 9920)
!1664 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1665, size: 32)
!1665 = !DICompositeType(tag: DW_TAG_structure_type, name: "futex_pi_state", file: !981, line: 38, flags: DIFlagFwdDecl)
!1666 = !DIDerivedType(tag: DW_TAG_member, name: "perf_event_ctxp", scope: !980, file: !981, line: 964, baseType: !1667, size: 64, offset: 9952)
!1667 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1668, size: 64, elements: !520)
!1668 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1669, size: 32)
!1669 = !DICompositeType(tag: DW_TAG_structure_type, name: "perf_event_context", file: !981, line: 43, flags: DIFlagFwdDecl)
!1670 = !DIDerivedType(tag: DW_TAG_member, name: "perf_event_mutex", scope: !980, file: !981, line: 965, baseType: !815, size: 160, offset: 10016)
!1671 = !DIDerivedType(tag: DW_TAG_member, name: "perf_event_list", scope: !980, file: !981, line: 966, baseType: !547, size: 64, offset: 10176)
!1672 = !DIDerivedType(tag: DW_TAG_member, name: "preempt_disable_ip", scope: !980, file: !981, line: 969, baseType: !259, size: 32, offset: 10240)
!1673 = !DIDerivedType(tag: DW_TAG_member, name: "tlb_ubc", scope: !980, file: !981, line: 1020, baseType: !1674, offset: 10272)
!1674 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "tlbflush_unmap_batch", file: !1172, line: 72, elements: !1022)
!1675 = !DIDerivedType(tag: DW_TAG_member, name: "rcu", scope: !980, file: !981, line: 1022, baseType: !293, size: 64, align: 32, offset: 10272)
!1676 = !DIDerivedType(tag: DW_TAG_member, name: "splice_pipe", scope: !980, file: !981, line: 1025, baseType: !1677, size: 32, offset: 10336)
!1677 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1678, size: 32)
!1678 = !DICompositeType(tag: DW_TAG_structure_type, name: "pipe_inode_info", file: !36, line: 50, flags: DIFlagFwdDecl)
!1679 = !DIDerivedType(tag: DW_TAG_member, name: "task_frag", scope: !980, file: !981, line: 1027, baseType: !1680, size: 64, offset: 10368)
!1680 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "page_frag", file: !1172, line: 60, size: 64, elements: !1681)
!1681 = !{!1682, !1878, !1880}
!1682 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !1680, file: !1172, line: 61, baseType: !1683, size: 32)
!1683 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1684, size: 32)
!1684 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "page", file: !935, line: 42, size: 288, elements: !1685)
!1685 = !{!1686, !1687, !1821, !1826, !1846, !1866, !1874}
!1686 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1684, file: !935, line: 44, baseType: !259, size: 32)
!1687 = !DIDerivedType(tag: DW_TAG_member, scope: !1684, file: !935, line: 46, baseType: !1688, size: 32, offset: 32)
!1688 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1684, file: !935, line: 46, size: 32, elements: !1689)
!1689 = !{!1690, !1819, !1820}
!1690 = !DIDerivedType(tag: DW_TAG_member, name: "mapping", scope: !1688, file: !935, line: 47, baseType: !1691, size: 32)
!1691 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1692, size: 32)
!1692 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "address_space", file: !36, line: 393, size: 768, align: 32, elements: !1693)
!1693 = !{!1694, !1695, !1696, !1697, !1698, !1699, !1700, !1701, !1702, !1703, !1811, !1812, !1813, !1814, !1815, !1816}
!1694 = !DIDerivedType(tag: DW_TAG_member, name: "host", scope: !1692, file: !36, line: 394, baseType: !348, size: 32)
!1695 = !DIDerivedType(tag: DW_TAG_member, name: "page_tree", scope: !1692, file: !36, line: 395, baseType: !761, size: 64, offset: 32)
!1696 = !DIDerivedType(tag: DW_TAG_member, name: "tree_lock", scope: !1692, file: !36, line: 396, baseType: !597, size: 32, offset: 96)
!1697 = !DIDerivedType(tag: DW_TAG_member, name: "i_mmap_writable", scope: !1692, file: !36, line: 397, baseType: !722, size: 32, offset: 128)
!1698 = !DIDerivedType(tag: DW_TAG_member, name: "i_mmap", scope: !1692, file: !36, line: 398, baseType: !1551, size: 64, offset: 160)
!1699 = !DIDerivedType(tag: DW_TAG_member, name: "i_mmap_rwsem", scope: !1692, file: !36, line: 399, baseType: !970, size: 192, offset: 224)
!1700 = !DIDerivedType(tag: DW_TAG_member, name: "nrpages", scope: !1692, file: !36, line: 401, baseType: !259, size: 32, offset: 416)
!1701 = !DIDerivedType(tag: DW_TAG_member, name: "nrexceptional", scope: !1692, file: !36, line: 403, baseType: !259, size: 32, offset: 448)
!1702 = !DIDerivedType(tag: DW_TAG_member, name: "writeback_index", scope: !1692, file: !36, line: 404, baseType: !259, size: 32, offset: 480)
!1703 = !DIDerivedType(tag: DW_TAG_member, name: "a_ops", scope: !1692, file: !36, line: 405, baseType: !1704, size: 32, offset: 512)
!1704 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1705, size: 32)
!1705 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1706)
!1706 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "address_space_operations", file: !36, line: 333, size: 672, elements: !1707)
!1707 = !{!1708, !1714, !1718, !1722, !1726, !1730, !1736, !1740, !1745, !1749, !1753, !1757, !1775, !1779, !1785, !1786, !1787, !1791, !1796, !1800, !1807}
!1708 = !DIDerivedType(tag: DW_TAG_member, name: "writepage", scope: !1706, file: !36, line: 334, baseType: !1709, size: 32)
!1709 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1710, size: 32)
!1710 = !DISubroutineType(types: !1711)
!1711 = !{!198, !1683, !1712}
!1712 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1713, size: 32)
!1713 = !DICompositeType(tag: DW_TAG_structure_type, name: "writeback_control", file: !36, line: 274, flags: DIFlagFwdDecl)
!1714 = !DIDerivedType(tag: DW_TAG_member, name: "readpage", scope: !1706, file: !36, line: 335, baseType: !1715, size: 32, offset: 32)
!1715 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1716, size: 32)
!1716 = !DISubroutineType(types: !1717)
!1717 = !{!198, !280, !1683}
!1718 = !DIDerivedType(tag: DW_TAG_member, name: "writepages", scope: !1706, file: !36, line: 338, baseType: !1719, size: 32, offset: 64)
!1719 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1720, size: 32)
!1720 = !DISubroutineType(types: !1721)
!1721 = !{!198, !1691, !1712}
!1722 = !DIDerivedType(tag: DW_TAG_member, name: "set_page_dirty", scope: !1706, file: !36, line: 341, baseType: !1723, size: 32, offset: 96)
!1723 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1724, size: 32)
!1724 = !DISubroutineType(types: !1725)
!1725 = !{!198, !1683}
!1726 = !DIDerivedType(tag: DW_TAG_member, name: "readpages", scope: !1706, file: !36, line: 343, baseType: !1727, size: 32, offset: 128)
!1727 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1728, size: 32)
!1728 = !DISubroutineType(types: !1729)
!1729 = !{!198, !280, !1691, !550, !7}
!1730 = !DIDerivedType(tag: DW_TAG_member, name: "write_begin", scope: !1706, file: !36, line: 346, baseType: !1731, size: 32, offset: 160)
!1731 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1732, size: 32)
!1732 = !DISubroutineType(types: !1733)
!1733 = !{!198, !280, !1691, !452, !7, !7, !1734, !1735}
!1734 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1683, size: 32)
!1735 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !199, size: 32)
!1736 = !DIDerivedType(tag: DW_TAG_member, name: "write_end", scope: !1706, file: !36, line: 349, baseType: !1737, size: 32, offset: 192)
!1737 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1738, size: 32)
!1738 = !DISubroutineType(types: !1739)
!1739 = !{!198, !280, !1691, !452, !7, !7, !1683, !199}
!1740 = !DIDerivedType(tag: DW_TAG_member, name: "bmap", scope: !1706, file: !36, line: 354, baseType: !1741, size: 32, offset: 224)
!1741 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1742, size: 32)
!1742 = !DISubroutineType(types: !1743)
!1743 = !{!1744, !1691, !1744}
!1744 = !DIDerivedType(tag: DW_TAG_typedef, name: "sector_t", file: !144, line: 131, baseType: !341)
!1745 = !DIDerivedType(tag: DW_TAG_member, name: "invalidatepage", scope: !1706, file: !36, line: 355, baseType: !1746, size: 32, offset: 256)
!1746 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1747, size: 32)
!1747 = !DISubroutineType(types: !1748)
!1748 = !{null, !1683, !7, !7}
!1749 = !DIDerivedType(tag: DW_TAG_member, name: "releasepage", scope: !1706, file: !36, line: 356, baseType: !1750, size: 32, offset: 288)
!1750 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1751, size: 32)
!1751 = !DISubroutineType(types: !1752)
!1752 = !{!198, !1683, !143}
!1753 = !DIDerivedType(tag: DW_TAG_member, name: "freepage", scope: !1706, file: !36, line: 357, baseType: !1754, size: 32, offset: 320)
!1754 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1755, size: 32)
!1755 = !DISubroutineType(types: !1756)
!1756 = !{null, !1683}
!1757 = !DIDerivedType(tag: DW_TAG_member, name: "direct_IO", scope: !1706, file: !36, line: 358, baseType: !1758, size: 32, offset: 352)
!1758 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1759, size: 32)
!1759 = !DISubroutineType(types: !1760)
!1760 = !{!278, !1761, !1773}
!1761 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1762, size: 32)
!1762 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kiocb", file: !36, line: 297, size: 256, elements: !1763)
!1763 = !{!1764, !1765, !1766, !1770, !1771, !1772}
!1764 = !DIDerivedType(tag: DW_TAG_member, name: "ki_filp", scope: !1762, file: !36, line: 298, baseType: !280, size: 32)
!1765 = !DIDerivedType(tag: DW_TAG_member, name: "ki_pos", scope: !1762, file: !36, line: 299, baseType: !452, size: 64, offset: 64)
!1766 = !DIDerivedType(tag: DW_TAG_member, name: "ki_complete", scope: !1762, file: !36, line: 300, baseType: !1767, size: 32, offset: 128)
!1767 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1768, size: 32)
!1768 = !DISubroutineType(types: !1769)
!1769 = !{null, !1761, !462, !462}
!1770 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !1762, file: !36, line: 301, baseType: !199, size: 32, offset: 160)
!1771 = !DIDerivedType(tag: DW_TAG_member, name: "ki_flags", scope: !1762, file: !36, line: 302, baseType: !198, size: 32, offset: 192)
!1772 = !DIDerivedType(tag: DW_TAG_member, name: "ki_hint", scope: !1762, file: !36, line: 303, baseType: !35, size: 32, offset: 224)
!1773 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1774, size: 32)
!1774 = !DICompositeType(tag: DW_TAG_structure_type, name: "iov_iter", file: !36, line: 59, flags: DIFlagFwdDecl)
!1775 = !DIDerivedType(tag: DW_TAG_member, name: "migratepage", scope: !1706, file: !36, line: 363, baseType: !1776, size: 32, offset: 384)
!1776 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1777, size: 32)
!1777 = !DISubroutineType(types: !1778)
!1778 = !{!198, !1691, !1683, !1683, !44}
!1779 = !DIDerivedType(tag: DW_TAG_member, name: "isolate_page", scope: !1706, file: !36, line: 365, baseType: !1780, size: 32, offset: 416)
!1780 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1781, size: 32)
!1781 = !DISubroutineType(types: !1782)
!1782 = !{!186, !1683, !1783}
!1783 = !DIDerivedType(tag: DW_TAG_typedef, name: "isolate_mode_t", file: !1784, line: 261, baseType: !7)
!1784 = !DIFile(filename: "./include/linux/mmzone.h", directory: "/home/swb/ldr-linux")
!1785 = !DIDerivedType(tag: DW_TAG_member, name: "putback_page", scope: !1706, file: !36, line: 366, baseType: !1754, size: 32, offset: 448)
!1786 = !DIDerivedType(tag: DW_TAG_member, name: "launder_page", scope: !1706, file: !36, line: 367, baseType: !1723, size: 32, offset: 480)
!1787 = !DIDerivedType(tag: DW_TAG_member, name: "is_partially_uptodate", scope: !1706, file: !36, line: 368, baseType: !1788, size: 32, offset: 512)
!1788 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1789, size: 32)
!1789 = !DISubroutineType(types: !1790)
!1790 = !{!198, !1683, !259, !259}
!1791 = !DIDerivedType(tag: DW_TAG_member, name: "is_dirty_writeback", scope: !1706, file: !36, line: 370, baseType: !1792, size: 32, offset: 544)
!1792 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1793, size: 32)
!1793 = !DISubroutineType(types: !1794)
!1794 = !{null, !1683, !1795, !1795}
!1795 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !186, size: 32)
!1796 = !DIDerivedType(tag: DW_TAG_member, name: "error_remove_page", scope: !1706, file: !36, line: 371, baseType: !1797, size: 32, offset: 576)
!1797 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1798, size: 32)
!1798 = !DISubroutineType(types: !1799)
!1799 = !{!198, !1691, !1683}
!1800 = !DIDerivedType(tag: DW_TAG_member, name: "swap_activate", scope: !1706, file: !36, line: 374, baseType: !1801, size: 32, offset: 608)
!1801 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1802, size: 32)
!1802 = !DISubroutineType(types: !1803)
!1803 = !{!198, !1804, !280, !1806}
!1804 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1805, size: 32)
!1805 = !DICompositeType(tag: DW_TAG_structure_type, name: "swap_info_struct", file: !36, line: 56, flags: DIFlagFwdDecl)
!1806 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1744, size: 32)
!1807 = !DIDerivedType(tag: DW_TAG_member, name: "swap_deactivate", scope: !1706, file: !36, line: 376, baseType: !1808, size: 32, offset: 640)
!1808 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1809, size: 32)
!1809 = !DISubroutineType(types: !1810)
!1810 = !{null, !280}
!1811 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1692, file: !36, line: 406, baseType: !259, size: 32, offset: 544)
!1812 = !DIDerivedType(tag: DW_TAG_member, name: "private_lock", scope: !1692, file: !36, line: 407, baseType: !597, size: 32, offset: 576)
!1813 = !DIDerivedType(tag: DW_TAG_member, name: "gfp_mask", scope: !1692, file: !36, line: 408, baseType: !143, size: 32, offset: 608)
!1814 = !DIDerivedType(tag: DW_TAG_member, name: "private_list", scope: !1692, file: !36, line: 409, baseType: !547, size: 64, offset: 640)
!1815 = !DIDerivedType(tag: DW_TAG_member, name: "private_data", scope: !1692, file: !36, line: 410, baseType: !199, size: 32, offset: 704)
!1816 = !DIDerivedType(tag: DW_TAG_member, name: "wb_err", scope: !1692, file: !36, line: 411, baseType: !1817, size: 32, offset: 736)
!1817 = !DIDerivedType(tag: DW_TAG_typedef, name: "errseq_t", file: !1818, line: 8, baseType: !163)
!1818 = !DIFile(filename: "./include/linux/errseq.h", directory: "/home/swb/ldr-linux")
!1819 = !DIDerivedType(tag: DW_TAG_member, name: "s_mem", scope: !1688, file: !935, line: 54, baseType: !199, size: 32)
!1820 = !DIDerivedType(tag: DW_TAG_member, name: "compound_mapcount", scope: !1688, file: !935, line: 55, baseType: !722, size: 32)
!1821 = !DIDerivedType(tag: DW_TAG_member, scope: !1684, file: !935, line: 60, baseType: !1822, size: 32, offset: 64)
!1822 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1684, file: !935, line: 60, size: 32, elements: !1823)
!1823 = !{!1824, !1825}
!1824 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !1822, file: !935, line: 61, baseType: !259, size: 32)
!1825 = !DIDerivedType(tag: DW_TAG_member, name: "freelist", scope: !1822, file: !935, line: 62, baseType: !199, size: 32)
!1826 = !DIDerivedType(tag: DW_TAG_member, scope: !1684, file: !935, line: 66, baseType: !1827, size: 64, offset: 96)
!1827 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1684, file: !935, line: 66, size: 64, elements: !1828)
!1828 = !{!1829, !1830}
!1829 = !DIDerivedType(tag: DW_TAG_member, name: "counters", scope: !1827, file: !935, line: 77, baseType: !7, size: 32)
!1830 = !DIDerivedType(tag: DW_TAG_member, scope: !1827, file: !935, line: 79, baseType: !1831, size: 64)
!1831 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1827, file: !935, line: 79, size: 64, elements: !1832)
!1832 = !{!1833, !1845}
!1833 = !DIDerivedType(tag: DW_TAG_member, scope: !1831, file: !935, line: 81, baseType: !1834, size: 32)
!1834 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1831, file: !935, line: 81, size: 32, elements: !1835)
!1835 = !{!1836, !1837, !1838, !1844}
!1836 = !DIDerivedType(tag: DW_TAG_member, name: "_mapcount", scope: !1834, file: !935, line: 91, baseType: !722, size: 32)
!1837 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !1834, file: !935, line: 93, baseType: !7, size: 32)
!1838 = !DIDerivedType(tag: DW_TAG_member, scope: !1834, file: !935, line: 94, baseType: !1839, size: 32)
!1839 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1834, file: !935, line: 94, size: 32, elements: !1840)
!1840 = !{!1841, !1842, !1843}
!1841 = !DIDerivedType(tag: DW_TAG_member, name: "inuse", scope: !1839, file: !935, line: 95, baseType: !7, size: 16, flags: DIFlagBitField, extraData: i64 0)
!1842 = !DIDerivedType(tag: DW_TAG_member, name: "objects", scope: !1839, file: !935, line: 96, baseType: !7, size: 15, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!1843 = !DIDerivedType(tag: DW_TAG_member, name: "frozen", scope: !1839, file: !935, line: 97, baseType: !7, size: 1, offset: 31, flags: DIFlagBitField, extraData: i64 0)
!1844 = !DIDerivedType(tag: DW_TAG_member, name: "units", scope: !1834, file: !935, line: 99, baseType: !198, size: 32)
!1845 = !DIDerivedType(tag: DW_TAG_member, name: "_refcount", scope: !1831, file: !935, line: 105, baseType: !722, size: 32, offset: 32)
!1846 = !DIDerivedType(tag: DW_TAG_member, scope: !1684, file: !935, line: 116, baseType: !1847, size: 64, offset: 160)
!1847 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1684, file: !935, line: 116, size: 64, elements: !1848)
!1848 = !{!1849, !1850, !1853, !1859, !1860}
!1849 = !DIDerivedType(tag: DW_TAG_member, name: "lru", scope: !1847, file: !935, line: 117, baseType: !547, size: 64)
!1850 = !DIDerivedType(tag: DW_TAG_member, name: "pgmap", scope: !1847, file: !935, line: 122, baseType: !1851, size: 32)
!1851 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1852, size: 32)
!1852 = !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pagemap", file: !935, line: 122, flags: DIFlagFwdDecl)
!1853 = !DIDerivedType(tag: DW_TAG_member, scope: !1847, file: !935, line: 127, baseType: !1854, size: 64)
!1854 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1847, file: !935, line: 127, size: 64, elements: !1855)
!1855 = !{!1856, !1857, !1858}
!1856 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1854, file: !935, line: 128, baseType: !1683, size: 32)
!1857 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !1854, file: !935, line: 133, baseType: !1384, size: 16, offset: 32)
!1858 = !DIDerivedType(tag: DW_TAG_member, name: "pobjects", scope: !1854, file: !935, line: 134, baseType: !1384, size: 16, offset: 48)
!1859 = !DIDerivedType(tag: DW_TAG_member, name: "callback_head", scope: !1847, file: !935, line: 138, baseType: !293, size: 64, align: 32)
!1860 = !DIDerivedType(tag: DW_TAG_member, scope: !1847, file: !935, line: 142, baseType: !1861, size: 64)
!1861 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1847, file: !935, line: 142, size: 64, elements: !1862)
!1862 = !{!1863, !1864, !1865}
!1863 = !DIDerivedType(tag: DW_TAG_member, name: "compound_head", scope: !1861, file: !935, line: 143, baseType: !259, size: 32)
!1864 = !DIDerivedType(tag: DW_TAG_member, name: "compound_dtor", scope: !1861, file: !935, line: 156, baseType: !271, size: 16, offset: 32)
!1865 = !DIDerivedType(tag: DW_TAG_member, name: "compound_order", scope: !1861, file: !935, line: 157, baseType: !271, size: 16, offset: 48)
!1866 = !DIDerivedType(tag: DW_TAG_member, scope: !1684, file: !935, line: 173, baseType: !1867, size: 32, offset: 224)
!1867 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1684, file: !935, line: 173, size: 32, elements: !1868)
!1868 = !{!1869, !1870, !1871}
!1869 = !DIDerivedType(tag: DW_TAG_member, name: "private", scope: !1867, file: !935, line: 174, baseType: !259, size: 32)
!1870 = !DIDerivedType(tag: DW_TAG_member, name: "ptl", scope: !1867, file: !935, line: 185, baseType: !597, size: 32)
!1871 = !DIDerivedType(tag: DW_TAG_member, name: "slab_cache", scope: !1867, file: !935, line: 188, baseType: !1872, size: 32)
!1872 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1873, size: 32)
!1873 = !DICompositeType(tag: DW_TAG_structure_type, name: "kmem_cache", file: !935, line: 188, flags: DIFlagFwdDecl)
!1874 = !DIDerivedType(tag: DW_TAG_member, name: "mem_cgroup", scope: !1684, file: !935, line: 192, baseType: !1875, size: 32, offset: 256)
!1875 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1876, size: 32)
!1876 = !DICompositeType(tag: DW_TAG_structure_type, name: "mem_cgroup", file: !1877, line: 33, flags: DIFlagFwdDecl)
!1877 = !DIFile(filename: "./include/linux/shrinker.h", directory: "/home/swb/ldr-linux")
!1878 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !1680, file: !1172, line: 66, baseType: !1879, size: 16, offset: 32)
!1879 = !DIDerivedType(tag: DW_TAG_typedef, name: "__u16", file: !435, line: 24, baseType: !271)
!1880 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !1680, file: !1172, line: 67, baseType: !1879, size: 16, offset: 48)
!1881 = !DIDerivedType(tag: DW_TAG_member, name: "nr_dirtied", scope: !980, file: !981, line: 1041, baseType: !198, size: 32, offset: 10432)
!1882 = !DIDerivedType(tag: DW_TAG_member, name: "nr_dirtied_pause", scope: !980, file: !981, line: 1042, baseType: !198, size: 32, offset: 10464)
!1883 = !DIDerivedType(tag: DW_TAG_member, name: "dirty_paused_when", scope: !980, file: !981, line: 1044, baseType: !259, size: 32, offset: 10496)
!1884 = !DIDerivedType(tag: DW_TAG_member, name: "timer_slack_ns", scope: !980, file: !981, line: 1054, baseType: !341, size: 64, offset: 10560)
!1885 = !DIDerivedType(tag: DW_TAG_member, name: "default_timer_slack_ns", scope: !980, file: !981, line: 1055, baseType: !341, size: 64, offset: 10624)
!1886 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_in_oom", scope: !980, file: !981, line: 1104, baseType: !1875, size: 32, offset: 10688)
!1887 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_oom_gfp_mask", scope: !980, file: !981, line: 1105, baseType: !143, size: 32, offset: 10720)
!1888 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_oom_order", scope: !980, file: !981, line: 1106, baseType: !198, size: 32, offset: 10752)
!1889 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_nr_pages_over_high", scope: !980, file: !981, line: 1109, baseType: !7, size: 32, offset: 10784)
!1890 = !DIDerivedType(tag: DW_TAG_member, name: "pagefault_disabled", scope: !980, file: !981, line: 1122, baseType: !198, size: 32, offset: 10816)
!1891 = !DIDerivedType(tag: DW_TAG_member, name: "oom_reaper_list", scope: !980, file: !981, line: 1124, baseType: !979, size: 32, offset: 10848)
!1892 = !DIDerivedType(tag: DW_TAG_member, name: "thread", scope: !980, file: !981, line: 1148, baseType: !1893, size: 1120, offset: 10880)
!1893 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "thread_struct", file: !1894, line: 39, size: 1120, elements: !1895)
!1894 = !DIFile(filename: "./arch/arm/include/asm/processor.h", directory: "/home/swb/ldr-linux")
!1895 = !{!1896, !1897, !1898, !1899}
!1896 = !DIDerivedType(tag: DW_TAG_member, name: "address", scope: !1893, file: !1894, line: 41, baseType: !259, size: 32)
!1897 = !DIDerivedType(tag: DW_TAG_member, name: "trap_no", scope: !1893, file: !1894, line: 42, baseType: !259, size: 32, offset: 32)
!1898 = !DIDerivedType(tag: DW_TAG_member, name: "error_code", scope: !1893, file: !1894, line: 43, baseType: !259, size: 32, offset: 64)
!1899 = !DIDerivedType(tag: DW_TAG_member, name: "debug", scope: !1893, file: !1894, line: 45, baseType: !1900, size: 1024, offset: 96)
!1900 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "debug_info", file: !1894, line: 33, size: 1024, elements: !1901)
!1901 = !{!1902}
!1902 = !DIDerivedType(tag: DW_TAG_member, name: "hbp", scope: !1900, file: !1894, line: 35, baseType: !1903, size: 1024)
!1903 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1904, size: 1024, elements: !650)
!1904 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1905, size: 32)
!1905 = !DICompositeType(tag: DW_TAG_structure_type, name: "perf_event", file: !1906, line: 115, flags: DIFlagFwdDecl)
!1906 = !DIFile(filename: "./arch/arm/include/asm/hw_breakpoint.h", directory: "/home/swb/ldr-linux")
!1907 = !DIDerivedType(tag: DW_TAG_member, name: "mmlist", scope: !945, file: !935, line: 403, baseType: !547, size: 64, offset: 672)
!1908 = !DIDerivedType(tag: DW_TAG_member, name: "hiwater_rss", scope: !945, file: !935, line: 409, baseType: !259, size: 32, offset: 736)
!1909 = !DIDerivedType(tag: DW_TAG_member, name: "hiwater_vm", scope: !945, file: !935, line: 410, baseType: !259, size: 32, offset: 768)
!1910 = !DIDerivedType(tag: DW_TAG_member, name: "total_vm", scope: !945, file: !935, line: 412, baseType: !259, size: 32, offset: 800)
!1911 = !DIDerivedType(tag: DW_TAG_member, name: "locked_vm", scope: !945, file: !935, line: 413, baseType: !259, size: 32, offset: 832)
!1912 = !DIDerivedType(tag: DW_TAG_member, name: "pinned_vm", scope: !945, file: !935, line: 414, baseType: !259, size: 32, offset: 864)
!1913 = !DIDerivedType(tag: DW_TAG_member, name: "data_vm", scope: !945, file: !935, line: 415, baseType: !259, size: 32, offset: 896)
!1914 = !DIDerivedType(tag: DW_TAG_member, name: "exec_vm", scope: !945, file: !935, line: 416, baseType: !259, size: 32, offset: 928)
!1915 = !DIDerivedType(tag: DW_TAG_member, name: "stack_vm", scope: !945, file: !935, line: 417, baseType: !259, size: 32, offset: 960)
!1916 = !DIDerivedType(tag: DW_TAG_member, name: "def_flags", scope: !945, file: !935, line: 418, baseType: !259, size: 32, offset: 992)
!1917 = !DIDerivedType(tag: DW_TAG_member, name: "start_code", scope: !945, file: !935, line: 419, baseType: !259, size: 32, offset: 1024)
!1918 = !DIDerivedType(tag: DW_TAG_member, name: "end_code", scope: !945, file: !935, line: 419, baseType: !259, size: 32, offset: 1056)
!1919 = !DIDerivedType(tag: DW_TAG_member, name: "start_data", scope: !945, file: !935, line: 419, baseType: !259, size: 32, offset: 1088)
!1920 = !DIDerivedType(tag: DW_TAG_member, name: "end_data", scope: !945, file: !935, line: 419, baseType: !259, size: 32, offset: 1120)
!1921 = !DIDerivedType(tag: DW_TAG_member, name: "start_brk", scope: !945, file: !935, line: 420, baseType: !259, size: 32, offset: 1152)
!1922 = !DIDerivedType(tag: DW_TAG_member, name: "brk", scope: !945, file: !935, line: 420, baseType: !259, size: 32, offset: 1184)
!1923 = !DIDerivedType(tag: DW_TAG_member, name: "start_stack", scope: !945, file: !935, line: 420, baseType: !259, size: 32, offset: 1216)
!1924 = !DIDerivedType(tag: DW_TAG_member, name: "arg_start", scope: !945, file: !935, line: 421, baseType: !259, size: 32, offset: 1248)
!1925 = !DIDerivedType(tag: DW_TAG_member, name: "arg_end", scope: !945, file: !935, line: 421, baseType: !259, size: 32, offset: 1280)
!1926 = !DIDerivedType(tag: DW_TAG_member, name: "env_start", scope: !945, file: !935, line: 421, baseType: !259, size: 32, offset: 1312)
!1927 = !DIDerivedType(tag: DW_TAG_member, name: "env_end", scope: !945, file: !935, line: 421, baseType: !259, size: 32, offset: 1344)
!1928 = !DIDerivedType(tag: DW_TAG_member, name: "saved_auxv", scope: !945, file: !935, line: 423, baseType: !1929, size: 1344, offset: 1376)
!1929 = !DICompositeType(tag: DW_TAG_array_type, baseType: !259, size: 1344, elements: !1930)
!1930 = !{!1931}
!1931 = !DISubrange(count: 42)
!1932 = !DIDerivedType(tag: DW_TAG_member, name: "rss_stat", scope: !945, file: !935, line: 429, baseType: !1933, size: 128, offset: 2720)
!1933 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mm_rss_stat", file: !1172, line: 56, size: 128, elements: !1934)
!1934 = !{!1935}
!1935 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1933, file: !1172, line: 57, baseType: !1936, size: 128)
!1936 = !DICompositeType(tag: DW_TAG_array_type, baseType: !819, size: 128, elements: !1104)
!1937 = !DIDerivedType(tag: DW_TAG_member, name: "binfmt", scope: !945, file: !935, line: 431, baseType: !1938, size: 32, offset: 2848)
!1938 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1939, size: 32)
!1939 = !DICompositeType(tag: DW_TAG_structure_type, name: "linux_binfmt", file: !935, line: 431, flags: DIFlagFwdDecl)
!1940 = !DIDerivedType(tag: DW_TAG_member, name: "cpu_vm_mask_var", scope: !945, file: !935, line: 433, baseType: !1941, size: 32, offset: 2880)
!1941 = !DIDerivedType(tag: DW_TAG_typedef, name: "cpumask_var_t", file: !1129, line: 694, baseType: !1942)
!1942 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1130, size: 32, elements: !1134)
!1943 = !DIDerivedType(tag: DW_TAG_member, name: "context", scope: !945, file: !935, line: 436, baseType: !1944, size: 192, offset: 2944)
!1944 = !DIDerivedType(tag: DW_TAG_typedef, name: "mm_context_t", file: !1945, line: 18, baseType: !1946)
!1945 = !DIFile(filename: "./arch/arm/include/asm/mmu.h", directory: "/home/swb/ldr-linux")
!1946 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1945, line: 7, size: 192, elements: !1947)
!1947 = !{!1948, !1954, !1955, !1956}
!1948 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1946, file: !1945, line: 9, baseType: !1949, size: 64)
!1949 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic64_t", file: !1950, line: 271, baseType: !1951)
!1950 = !DIFile(filename: "./arch/arm/include/asm/atomic.h", directory: "/home/swb/ldr-linux")
!1951 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1950, line: 269, size: 64, elements: !1952)
!1952 = !{!1953}
!1953 = !DIDerivedType(tag: DW_TAG_member, name: "counter", scope: !1951, file: !1950, line: 270, baseType: !454, size: 64)
!1954 = !DIDerivedType(tag: DW_TAG_member, name: "vmalloc_seq", scope: !1946, file: !1945, line: 13, baseType: !7, size: 32, offset: 64)
!1955 = !DIDerivedType(tag: DW_TAG_member, name: "sigpage", scope: !1946, file: !1945, line: 14, baseType: !259, size: 32, offset: 96)
!1956 = !DIDerivedType(tag: DW_TAG_member, name: "vdso", scope: !1946, file: !1945, line: 16, baseType: !259, size: 32, offset: 128)
!1957 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !945, file: !935, line: 438, baseType: !259, size: 32, offset: 3136)
!1958 = !DIDerivedType(tag: DW_TAG_member, name: "core_state", scope: !945, file: !935, line: 440, baseType: !1959, size: 32, offset: 3168)
!1959 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1960, size: 32)
!1960 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "core_state", file: !935, line: 347, size: 224, elements: !1961)
!1961 = !{!1962, !1963, !1969}
!1962 = !DIDerivedType(tag: DW_TAG_member, name: "nr_threads", scope: !1960, file: !935, line: 348, baseType: !722, size: 32)
!1963 = !DIDerivedType(tag: DW_TAG_member, name: "dumper", scope: !1960, file: !935, line: 349, baseType: !1964, size: 64, offset: 32)
!1964 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "core_thread", file: !935, line: 342, size: 64, elements: !1965)
!1965 = !{!1966, !1967}
!1966 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !1964, file: !935, line: 343, baseType: !979, size: 32)
!1967 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1964, file: !935, line: 344, baseType: !1968, size: 32, offset: 32)
!1968 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1964, size: 32)
!1969 = !DIDerivedType(tag: DW_TAG_member, name: "startup", scope: !1960, file: !935, line: 350, baseType: !1287, size: 128, offset: 96)
!1970 = !DIDerivedType(tag: DW_TAG_member, name: "membarrier_state", scope: !945, file: !935, line: 442, baseType: !722, size: 32, offset: 3200)
!1971 = !DIDerivedType(tag: DW_TAG_member, name: "ioctx_lock", scope: !945, file: !935, line: 445, baseType: !597, size: 32, offset: 3232)
!1972 = !DIDerivedType(tag: DW_TAG_member, name: "ioctx_table", scope: !945, file: !935, line: 446, baseType: !1973, size: 32, offset: 3264)
!1973 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1974, size: 32)
!1974 = !DICompositeType(tag: DW_TAG_structure_type, name: "kioctx_table", file: !935, line: 353, flags: DIFlagFwdDecl)
!1975 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !945, file: !935, line: 459, baseType: !979, size: 32, offset: 3296)
!1976 = !DIDerivedType(tag: DW_TAG_member, name: "user_ns", scope: !945, file: !935, line: 461, baseType: !1460, size: 32, offset: 3328)
!1977 = !DIDerivedType(tag: DW_TAG_member, name: "exe_file", scope: !945, file: !935, line: 464, baseType: !280, size: 32, offset: 3360)
!1978 = !DIDerivedType(tag: DW_TAG_member, name: "tlb_flush_pending", scope: !945, file: !935, line: 493, baseType: !722, size: 32, offset: 3392)
!1979 = !DIDerivedType(tag: DW_TAG_member, name: "uprobes_state", scope: !945, file: !935, line: 498, baseType: !1980, offset: 3424)
!1980 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "uprobes_state", file: !1981, line: 153, elements: !1022)
!1981 = !DIFile(filename: "./include/linux/uprobes.h", directory: "/home/swb/ldr-linux")
!1982 = !DIDerivedType(tag: DW_TAG_member, name: "async_put_work", scope: !945, file: !935, line: 502, baseType: !1983, size: 128, offset: 3424)
!1983 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "work_struct", file: !1984, line: 101, size: 128, elements: !1985)
!1984 = !DIFile(filename: "./include/linux/workqueue.h", directory: "/home/swb/ldr-linux")
!1985 = !{!1986, !1987, !1988}
!1986 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1983, file: !1984, line: 102, baseType: !819, size: 32)
!1987 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !1983, file: !1984, line: 103, baseType: !547, size: 64, offset: 32)
!1988 = !DIDerivedType(tag: DW_TAG_member, name: "func", scope: !1983, file: !1984, line: 104, baseType: !1989, size: 32, offset: 96)
!1989 = !DIDerivedType(tag: DW_TAG_typedef, name: "work_func_t", file: !1984, line: 20, baseType: !1990)
!1990 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1991, size: 32)
!1991 = !DISubroutineType(types: !1992)
!1992 = !{null, !1993}
!1993 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1983, size: 32)
!1994 = !DIDerivedType(tag: DW_TAG_member, name: "vm_page_prot", scope: !934, file: !935, line: 301, baseType: !1995, size: 32, offset: 288)
!1995 = !DIDerivedType(tag: DW_TAG_typedef, name: "pgprot_t", file: !961, line: 54, baseType: !1996)
!1996 = !DIDerivedType(tag: DW_TAG_typedef, name: "pteval_t", file: !961, line: 24, baseType: !163)
!1997 = !DIDerivedType(tag: DW_TAG_member, name: "vm_flags", scope: !934, file: !935, line: 302, baseType: !259, size: 32, offset: 320)
!1998 = !DIDerivedType(tag: DW_TAG_member, name: "shared", scope: !934, file: !935, line: 311, baseType: !1999, size: 128, offset: 352)
!1999 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !934, file: !935, line: 308, size: 128, elements: !2000)
!2000 = !{!2001, !2002}
!2001 = !DIDerivedType(tag: DW_TAG_member, name: "rb", scope: !1999, file: !935, line: 309, baseType: !730, size: 96, align: 32)
!2002 = !DIDerivedType(tag: DW_TAG_member, name: "rb_subtree_last", scope: !1999, file: !935, line: 310, baseType: !259, size: 32, offset: 96)
!2003 = !DIDerivedType(tag: DW_TAG_member, name: "anon_vma_chain", scope: !934, file: !935, line: 319, baseType: !547, size: 64, offset: 480)
!2004 = !DIDerivedType(tag: DW_TAG_member, name: "anon_vma", scope: !934, file: !935, line: 321, baseType: !2005, size: 32, offset: 544)
!2005 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2006, size: 32)
!2006 = !DICompositeType(tag: DW_TAG_structure_type, name: "anon_vma", file: !935, line: 321, flags: DIFlagFwdDecl)
!2007 = !DIDerivedType(tag: DW_TAG_member, name: "vm_ops", scope: !934, file: !935, line: 324, baseType: !911, size: 32, offset: 576)
!2008 = !DIDerivedType(tag: DW_TAG_member, name: "vm_pgoff", scope: !934, file: !935, line: 327, baseType: !259, size: 32, offset: 608)
!2009 = !DIDerivedType(tag: DW_TAG_member, name: "vm_file", scope: !934, file: !935, line: 329, baseType: !280, size: 32, offset: 640)
!2010 = !DIDerivedType(tag: DW_TAG_member, name: "vm_private_data", scope: !934, file: !935, line: 330, baseType: !199, size: 32, offset: 672)
!2011 = !DIDerivedType(tag: DW_TAG_member, name: "swap_readahead_info", scope: !934, file: !935, line: 332, baseType: !819, size: 32, offset: 704)
!2012 = !DIDerivedType(tag: DW_TAG_member, name: "vm_userfaultfd_ctx", scope: !934, file: !935, line: 339, baseType: !2013, offset: 736)
!2013 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vm_userfaultfd_ctx", file: !935, line: 269, elements: !1022)
!2014 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !884, file: !719, line: 99, baseType: !2015, size: 32, offset: 32)
!2015 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2016, size: 32)
!2016 = !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_open_node", file: !719, line: 28, flags: DIFlagFwdDecl)
!2017 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !884, file: !719, line: 100, baseType: !452, size: 64, offset: 64)
!2018 = !DIDerivedType(tag: DW_TAG_member, name: "notify_next", scope: !884, file: !719, line: 101, baseType: !717, size: 32, offset: 128)
!2019 = !DIDerivedType(tag: DW_TAG_member, name: "priv", scope: !718, file: !719, line: 153, baseType: !199, size: 32, offset: 512)
!2020 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !718, file: !719, line: 155, baseType: !2021, size: 64, offset: 576)
!2021 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "kernfs_node_id", file: !719, line: 105, size: 64, elements: !2022)
!2022 = !{!2023, !2028}
!2023 = !DIDerivedType(tag: DW_TAG_member, scope: !2021, file: !719, line: 106, baseType: !2024, size: 64)
!2024 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !2021, file: !719, line: 106, size: 64, elements: !2025)
!2025 = !{!2026, !2027}
!2026 = !DIDerivedType(tag: DW_TAG_member, name: "ino", scope: !2024, file: !719, line: 113, baseType: !163, size: 32)
!2027 = !DIDerivedType(tag: DW_TAG_member, name: "generation", scope: !2024, file: !719, line: 114, baseType: !163, size: 32, offset: 32)
!2028 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !2021, file: !719, line: 116, baseType: !341, size: 64)
!2029 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !718, file: !719, line: 156, baseType: !271, size: 16, offset: 640)
!2030 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !718, file: !719, line: 157, baseType: !270, size: 16, offset: 656)
!2031 = !DIDerivedType(tag: DW_TAG_member, name: "iattr", scope: !718, file: !719, line: 158, baseType: !2032, size: 32, offset: 672)
!2032 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2033, size: 32)
!2033 = !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_iattrs", file: !719, line: 29, flags: DIFlagFwdDecl)
!2034 = !DIDerivedType(tag: DW_TAG_member, name: "kref", scope: !584, file: !585, line: 72, baseType: !2035, size: 32, offset: 224)
!2035 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kref", file: !2036, line: 21, size: 32, elements: !2037)
!2036 = !DIFile(filename: "./include/linux/kref.h", directory: "/home/swb/ldr-linux")
!2037 = !{!2038}
!2038 = !DIDerivedType(tag: DW_TAG_member, name: "refcount", scope: !2035, file: !2036, line: 22, baseType: !1351, size: 32)
!2039 = !DIDerivedType(tag: DW_TAG_member, name: "state_initialized", scope: !584, file: !585, line: 76, baseType: !7, size: 1, offset: 256, flags: DIFlagBitField, extraData: i64 256)
!2040 = !DIDerivedType(tag: DW_TAG_member, name: "state_in_sysfs", scope: !584, file: !585, line: 77, baseType: !7, size: 1, offset: 257, flags: DIFlagBitField, extraData: i64 256)
!2041 = !DIDerivedType(tag: DW_TAG_member, name: "state_add_uevent_sent", scope: !584, file: !585, line: 78, baseType: !7, size: 1, offset: 258, flags: DIFlagBitField, extraData: i64 256)
!2042 = !DIDerivedType(tag: DW_TAG_member, name: "state_remove_uevent_sent", scope: !584, file: !585, line: 79, baseType: !7, size: 1, offset: 259, flags: DIFlagBitField, extraData: i64 256)
!2043 = !DIDerivedType(tag: DW_TAG_member, name: "uevent_suppress", scope: !584, file: !585, line: 80, baseType: !7, size: 1, offset: 260, flags: DIFlagBitField, extraData: i64 256)
!2044 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !581, file: !13, line: 44, baseType: !571, size: 32, offset: 288)
!2045 = !DIDerivedType(tag: DW_TAG_member, name: "drivers_dir", scope: !581, file: !13, line: 45, baseType: !590, size: 32, offset: 320)
!2046 = !DIDerivedType(tag: DW_TAG_member, name: "mp", scope: !581, file: !13, line: 46, baseType: !2047, size: 32, offset: 352)
!2047 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2048, size: 32)
!2048 = !DICompositeType(tag: DW_TAG_structure_type, name: "module_param_attrs", file: !13, line: 46, flags: DIFlagFwdDecl)
!2049 = !DIDerivedType(tag: DW_TAG_member, name: "kobj_completion", scope: !581, file: !13, line: 47, baseType: !1286, size: 32, offset: 384)
!2050 = !DIDerivedType(tag: DW_TAG_member, name: "modinfo_attrs", scope: !572, file: !13, line: 339, baseType: !2051, size: 32, offset: 992)
!2051 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2052, size: 32)
!2052 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_attribute", file: !13, line: 50, size: 224, elements: !2053)
!2053 = !{!2054, !2055, !2060, !2064, !2068, !2072}
!2054 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !2052, file: !13, line: 51, baseType: !266, size: 64)
!2055 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !2052, file: !13, line: 52, baseType: !2056, size: 32, offset: 64)
!2056 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2057, size: 32)
!2057 = !DISubroutineType(types: !2058)
!2058 = !{!278, !2051, !2059, !254}
!2059 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !581, size: 32)
!2060 = !DIDerivedType(tag: DW_TAG_member, name: "store", scope: !2052, file: !13, line: 54, baseType: !2061, size: 32, offset: 96)
!2061 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2062, size: 32)
!2062 = !DISubroutineType(types: !2063)
!2063 = !{!278, !2051, !2059, !157, !200}
!2064 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !2052, file: !13, line: 56, baseType: !2065, size: 32, offset: 128)
!2065 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2066, size: 32)
!2066 = !DISubroutineType(types: !2067)
!2067 = !{null, !571, !157}
!2068 = !DIDerivedType(tag: DW_TAG_member, name: "test", scope: !2052, file: !13, line: 57, baseType: !2069, size: 32, offset: 160)
!2069 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2070, size: 32)
!2070 = !DISubroutineType(types: !2071)
!2071 = !{!198, !571}
!2072 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !2052, file: !13, line: 58, baseType: !2073, size: 32, offset: 192)
!2073 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2074, size: 32)
!2074 = !DISubroutineType(types: !2075)
!2075 = !{null, !571}
!2076 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !572, file: !13, line: 340, baseType: !157, size: 32, offset: 1024)
!2077 = !DIDerivedType(tag: DW_TAG_member, name: "srcversion", scope: !572, file: !13, line: 341, baseType: !157, size: 32, offset: 1056)
!2078 = !DIDerivedType(tag: DW_TAG_member, name: "holders_dir", scope: !572, file: !13, line: 342, baseType: !590, size: 32, offset: 1088)
!2079 = !DIDerivedType(tag: DW_TAG_member, name: "syms", scope: !572, file: !13, line: 345, baseType: !2080, size: 32, offset: 1120)
!2080 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2081, size: 32)
!2081 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2082)
!2082 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_symbol", file: !2083, line: 27, size: 64, elements: !2084)
!2083 = !DIFile(filename: "./include/linux/export.h", directory: "/home/swb/ldr-linux")
!2084 = !{!2085, !2086}
!2085 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !2082, file: !2083, line: 29, baseType: !259, size: 32)
!2086 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !2082, file: !2083, line: 30, baseType: !157, size: 32, offset: 32)
!2087 = !DIDerivedType(tag: DW_TAG_member, name: "crcs", scope: !572, file: !13, line: 346, baseType: !2088, size: 32, offset: 1152)
!2088 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2089, size: 32)
!2089 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2090)
!2090 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !164, line: 22, baseType: !198)
!2091 = !DIDerivedType(tag: DW_TAG_member, name: "num_syms", scope: !572, file: !13, line: 347, baseType: !7, size: 32, offset: 1184)
!2092 = !DIDerivedType(tag: DW_TAG_member, name: "param_lock", scope: !572, file: !13, line: 351, baseType: !815, size: 160, offset: 1216)
!2093 = !DIDerivedType(tag: DW_TAG_member, name: "kp", scope: !572, file: !13, line: 353, baseType: !2094, size: 32, offset: 1376)
!2094 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2095, size: 32)
!2095 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_param", file: !2096, line: 71, size: 160, elements: !2097)
!2096 = !DIFile(filename: "./include/linux/moduleparam.h", directory: "/home/swb/ldr-linux")
!2097 = !{!2098, !2099, !2100, !2117, !2119, !2122, !2123}
!2098 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !2095, file: !2096, line: 72, baseType: !157, size: 32)
!2099 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !2095, file: !2096, line: 73, baseType: !571, size: 32, offset: 32)
!2100 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !2095, file: !2096, line: 74, baseType: !2101, size: 32, offset: 64)
!2101 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2102, size: 32)
!2102 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2103)
!2103 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_param_ops", file: !2096, line: 49, size: 128, elements: !2104)
!2104 = !{!2105, !2106, !2112, !2116}
!2105 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2103, file: !2096, line: 51, baseType: !7, size: 32)
!2106 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !2103, file: !2096, line: 53, baseType: !2107, size: 32, offset: 32)
!2107 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2108, size: 32)
!2108 = !DISubroutineType(types: !2109)
!2109 = !{!198, !157, !2110}
!2110 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2111, size: 32)
!2111 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2095)
!2112 = !DIDerivedType(tag: DW_TAG_member, name: "get", scope: !2103, file: !2096, line: 55, baseType: !2113, size: 32, offset: 64)
!2113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2114, size: 32)
!2114 = !DISubroutineType(types: !2115)
!2115 = !{!198, !254, !2110}
!2116 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !2103, file: !2096, line: 57, baseType: !391, size: 32, offset: 96)
!2117 = !DIDerivedType(tag: DW_TAG_member, name: "perm", scope: !2095, file: !2096, line: 75, baseType: !2118, size: 16, offset: 96)
!2118 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !620)
!2119 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !2095, file: !2096, line: 76, baseType: !2120, size: 8, offset: 112)
!2120 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !164, line: 16, baseType: !2121)
!2121 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!2122 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2095, file: !2096, line: 77, baseType: !1122, size: 8, offset: 120)
!2123 = !DIDerivedType(tag: DW_TAG_member, scope: !2095, file: !2096, line: 78, baseType: !2124, size: 32, offset: 128)
!2124 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !2095, file: !2096, line: 78, size: 32, elements: !2125)
!2125 = !{!2126, !2127, !2134}
!2126 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !2124, file: !2096, line: 79, baseType: !199, size: 32)
!2127 = !DIDerivedType(tag: DW_TAG_member, name: "str", scope: !2124, file: !2096, line: 80, baseType: !2128, size: 32)
!2128 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2129, size: 32)
!2129 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2130)
!2130 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kparam_string", file: !2096, line: 88, size: 64, elements: !2131)
!2131 = !{!2132, !2133}
!2132 = !DIDerivedType(tag: DW_TAG_member, name: "maxlen", scope: !2130, file: !2096, line: 89, baseType: !7, size: 32)
!2133 = !DIDerivedType(tag: DW_TAG_member, name: "string", scope: !2130, file: !2096, line: 90, baseType: !254, size: 32, offset: 32)
!2134 = !DIDerivedType(tag: DW_TAG_member, name: "arr", scope: !2124, file: !2096, line: 81, baseType: !2135, size: 32)
!2135 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2136, size: 32)
!2136 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2137)
!2137 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kparam_array", file: !2096, line: 94, size: 160, elements: !2138)
!2138 = !{!2139, !2140, !2141, !2143, !2144}
!2139 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !2137, file: !2096, line: 96, baseType: !7, size: 32)
!2140 = !DIDerivedType(tag: DW_TAG_member, name: "elemsize", scope: !2137, file: !2096, line: 97, baseType: !7, size: 32, offset: 32)
!2141 = !DIDerivedType(tag: DW_TAG_member, name: "num", scope: !2137, file: !2096, line: 98, baseType: !2142, size: 32, offset: 64)
!2142 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!2143 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !2137, file: !2096, line: 99, baseType: !2101, size: 32, offset: 96)
!2144 = !DIDerivedType(tag: DW_TAG_member, name: "elem", scope: !2137, file: !2096, line: 100, baseType: !199, size: 32, offset: 128)
!2145 = !DIDerivedType(tag: DW_TAG_member, name: "num_kp", scope: !572, file: !13, line: 354, baseType: !7, size: 32, offset: 1408)
!2146 = !DIDerivedType(tag: DW_TAG_member, name: "num_gpl_syms", scope: !572, file: !13, line: 357, baseType: !7, size: 32, offset: 1440)
!2147 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_syms", scope: !572, file: !13, line: 358, baseType: !2080, size: 32, offset: 1472)
!2148 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_crcs", scope: !572, file: !13, line: 359, baseType: !2088, size: 32, offset: 1504)
!2149 = !DIDerivedType(tag: DW_TAG_member, name: "async_probe_requested", scope: !572, file: !13, line: 378, baseType: !186, size: 8, offset: 1536)
!2150 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_future_syms", scope: !572, file: !13, line: 381, baseType: !2080, size: 32, offset: 1568)
!2151 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_future_crcs", scope: !572, file: !13, line: 382, baseType: !2088, size: 32, offset: 1600)
!2152 = !DIDerivedType(tag: DW_TAG_member, name: "num_gpl_future_syms", scope: !572, file: !13, line: 383, baseType: !7, size: 32, offset: 1632)
!2153 = !DIDerivedType(tag: DW_TAG_member, name: "num_exentries", scope: !572, file: !13, line: 386, baseType: !7, size: 32, offset: 1664)
!2154 = !DIDerivedType(tag: DW_TAG_member, name: "extable", scope: !572, file: !13, line: 387, baseType: !2155, size: 32, offset: 1696)
!2155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2156, size: 32)
!2156 = !DICompositeType(tag: DW_TAG_structure_type, name: "exception_table_entry", file: !13, line: 40, flags: DIFlagFwdDecl)
!2157 = !DIDerivedType(tag: DW_TAG_member, name: "init", scope: !572, file: !13, line: 390, baseType: !2158, size: 32, offset: 1728)
!2158 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2159, size: 32)
!2159 = !DISubroutineType(types: !2160)
!2160 = !{!198}
!2161 = !DIDerivedType(tag: DW_TAG_member, name: "core_layout", scope: !572, file: !13, line: 393, baseType: !2162, size: 384, align: 512, offset: 2048)
!2162 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_layout", file: !13, line: 289, size: 384, elements: !2163)
!2163 = !{!2164, !2165, !2166, !2167, !2168, !2169}
!2164 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !2162, file: !13, line: 291, baseType: !199, size: 32)
!2165 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !2162, file: !13, line: 293, baseType: !7, size: 32, offset: 32)
!2166 = !DIDerivedType(tag: DW_TAG_member, name: "text_size", scope: !2162, file: !13, line: 295, baseType: !7, size: 32, offset: 64)
!2167 = !DIDerivedType(tag: DW_TAG_member, name: "ro_size", scope: !2162, file: !13, line: 297, baseType: !7, size: 32, offset: 96)
!2168 = !DIDerivedType(tag: DW_TAG_member, name: "ro_after_init_size", scope: !2162, file: !13, line: 299, baseType: !7, size: 32, offset: 128)
!2169 = !DIDerivedType(tag: DW_TAG_member, name: "mtn", scope: !2162, file: !13, line: 302, baseType: !2170, size: 224, offset: 160)
!2170 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_tree_node", file: !13, line: 284, size: 224, elements: !2171)
!2171 = !{!2172, !2173}
!2172 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !2170, file: !13, line: 285, baseType: !571, size: 32)
!2173 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !2170, file: !13, line: 286, baseType: !2174, size: 192, offset: 32)
!2174 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "latch_tree_node", file: !2175, line: 39, size: 192, elements: !2176)
!2175 = !DIFile(filename: "./include/linux/rbtree_latch.h", directory: "/home/swb/ldr-linux")
!2176 = !{!2177}
!2177 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !2174, file: !2175, line: 40, baseType: !2178, size: 192)
!2178 = !DICompositeType(tag: DW_TAG_array_type, baseType: !730, size: 192, elements: !520)
!2179 = !DIDerivedType(tag: DW_TAG_member, name: "init_layout", scope: !572, file: !13, line: 394, baseType: !2162, size: 384, offset: 2432)
!2180 = !DIDerivedType(tag: DW_TAG_member, name: "arch", scope: !572, file: !13, line: 397, baseType: !2181, size: 224, offset: 2816)
!2181 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_arch_specific", file: !2182, line: 27, size: 224, elements: !2183)
!2182 = !DIFile(filename: "./arch/arm/include/asm/module.h", directory: "/home/swb/ldr-linux")
!2183 = !{!2184}
!2184 = !DIDerivedType(tag: DW_TAG_member, name: "unwind", scope: !2181, file: !2182, line: 29, baseType: !2185, size: 224)
!2185 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2186, size: 224, elements: !2188)
!2186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2187, size: 32)
!2187 = !DICompositeType(tag: DW_TAG_structure_type, name: "unwind_table", file: !2182, line: 7, flags: DIFlagFwdDecl)
!2188 = !{!2189}
!2189 = !DISubrange(count: 7)
!2190 = !DIDerivedType(tag: DW_TAG_member, name: "taints", scope: !572, file: !13, line: 399, baseType: !259, size: 32, offset: 3040)
!2191 = !DIDerivedType(tag: DW_TAG_member, name: "num_bugs", scope: !572, file: !13, line: 403, baseType: !7, size: 32, offset: 3072)
!2192 = !DIDerivedType(tag: DW_TAG_member, name: "bug_list", scope: !572, file: !13, line: 404, baseType: !547, size: 64, offset: 3104)
!2193 = !DIDerivedType(tag: DW_TAG_member, name: "bug_table", scope: !572, file: !13, line: 405, baseType: !2194, size: 32, offset: 3168)
!2194 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2195, size: 32)
!2195 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bug_entry", file: !2196, line: 21, size: 64, elements: !2197)
!2196 = !DIFile(filename: "./include/asm-generic/bug.h", directory: "/home/swb/ldr-linux")
!2197 = !{!2198, !2199}
!2198 = !DIDerivedType(tag: DW_TAG_member, name: "bug_addr", scope: !2195, file: !2196, line: 23, baseType: !259, size: 32)
!2199 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2195, file: !2196, line: 35, baseType: !271, size: 16, offset: 32)
!2200 = !DIDerivedType(tag: DW_TAG_member, name: "kallsyms", scope: !572, file: !13, line: 410, baseType: !2201, size: 32, offset: 3200)
!2201 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2202, size: 32)
!2202 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_kallsyms", file: !13, line: 313, size: 96, elements: !2203)
!2203 = !{!2204, !2219, !2220}
!2204 = !DIDerivedType(tag: DW_TAG_member, name: "symtab", scope: !2202, file: !13, line: 314, baseType: !2205, size: 32)
!2205 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2206, size: 32)
!2206 = !DIDerivedType(tag: DW_TAG_typedef, name: "Elf32_Sym", file: !2207, line: 190, baseType: !2208)
!2207 = !DIFile(filename: "./include/uapi/linux/elf.h", directory: "/home/swb/ldr-linux")
!2208 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "elf32_sym", file: !2207, line: 183, size: 128, elements: !2209)
!2209 = !{!2210, !2212, !2214, !2215, !2216, !2217}
!2210 = !DIDerivedType(tag: DW_TAG_member, name: "st_name", scope: !2208, file: !2207, line: 184, baseType: !2211, size: 32)
!2211 = !DIDerivedType(tag: DW_TAG_typedef, name: "Elf32_Word", file: !2207, line: 13, baseType: !434)
!2212 = !DIDerivedType(tag: DW_TAG_member, name: "st_value", scope: !2208, file: !2207, line: 185, baseType: !2213, size: 32, offset: 32)
!2213 = !DIDerivedType(tag: DW_TAG_typedef, name: "Elf32_Addr", file: !2207, line: 9, baseType: !434)
!2214 = !DIDerivedType(tag: DW_TAG_member, name: "st_size", scope: !2208, file: !2207, line: 186, baseType: !2211, size: 32, offset: 64)
!2215 = !DIDerivedType(tag: DW_TAG_member, name: "st_info", scope: !2208, file: !2207, line: 187, baseType: !346, size: 8, offset: 96)
!2216 = !DIDerivedType(tag: DW_TAG_member, name: "st_other", scope: !2208, file: !2207, line: 188, baseType: !346, size: 8, offset: 104)
!2217 = !DIDerivedType(tag: DW_TAG_member, name: "st_shndx", scope: !2208, file: !2207, line: 189, baseType: !2218, size: 16, offset: 112)
!2218 = !DIDerivedType(tag: DW_TAG_typedef, name: "Elf32_Half", file: !2207, line: 10, baseType: !1879)
!2219 = !DIDerivedType(tag: DW_TAG_member, name: "num_symtab", scope: !2202, file: !13, line: 315, baseType: !7, size: 32, offset: 32)
!2220 = !DIDerivedType(tag: DW_TAG_member, name: "strtab", scope: !2202, file: !13, line: 316, baseType: !254, size: 32, offset: 64)
!2221 = !DIDerivedType(tag: DW_TAG_member, name: "core_kallsyms", scope: !572, file: !13, line: 411, baseType: !2202, size: 96, offset: 3232)
!2222 = !DIDerivedType(tag: DW_TAG_member, name: "sect_attrs", scope: !572, file: !13, line: 414, baseType: !2223, size: 32, offset: 3328)
!2223 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2224, size: 32)
!2224 = !DICompositeType(tag: DW_TAG_structure_type, name: "module_sect_attrs", file: !13, line: 414, flags: DIFlagFwdDecl)
!2225 = !DIDerivedType(tag: DW_TAG_member, name: "notes_attrs", scope: !572, file: !13, line: 417, baseType: !2226, size: 32, offset: 3360)
!2226 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2227, size: 32)
!2227 = !DICompositeType(tag: DW_TAG_structure_type, name: "module_notes_attrs", file: !13, line: 417, flags: DIFlagFwdDecl)
!2228 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !572, file: !13, line: 422, baseType: !254, size: 32, offset: 3392)
!2229 = !DIDerivedType(tag: DW_TAG_member, name: "percpu", scope: !572, file: !13, line: 426, baseType: !199, size: 32, offset: 3424)
!2230 = !DIDerivedType(tag: DW_TAG_member, name: "percpu_size", scope: !572, file: !13, line: 427, baseType: !7, size: 32, offset: 3456)
!2231 = !DIDerivedType(tag: DW_TAG_member, name: "source_list", scope: !572, file: !13, line: 463, baseType: !547, size: 64, offset: 3488)
!2232 = !DIDerivedType(tag: DW_TAG_member, name: "target_list", scope: !572, file: !13, line: 465, baseType: !547, size: 64, offset: 3552)
!2233 = !DIDerivedType(tag: DW_TAG_member, name: "exit", scope: !572, file: !13, line: 468, baseType: !2234, size: 32, offset: 3616)
!2234 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2235, size: 32)
!2235 = !DISubroutineType(types: !2236)
!2236 = !{null}
!2237 = !DIDerivedType(tag: DW_TAG_member, name: "refcnt", scope: !572, file: !13, line: 470, baseType: !722, size: 32, offset: 3648)
!2238 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !558, file: !36, line: 2085, baseType: !557, size: 32, offset: 160)
!2239 = !DIDerivedType(tag: DW_TAG_member, name: "fs_supers", scope: !558, file: !36, line: 2086, baseType: !1270, size: 32, offset: 192)
!2240 = !DIDerivedType(tag: DW_TAG_member, name: "s_lock_key", scope: !558, file: !36, line: 2088, baseType: !2241, offset: 224)
!2241 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "lock_class_key", file: !2242, line: 529, elements: !1022)
!2242 = !DIFile(filename: "./include/linux/lockdep.h", directory: "/home/swb/ldr-linux")
!2243 = !DIDerivedType(tag: DW_TAG_member, name: "s_umount_key", scope: !558, file: !36, line: 2089, baseType: !2241, offset: 224)
!2244 = !DIDerivedType(tag: DW_TAG_member, name: "s_vfs_rename_key", scope: !558, file: !36, line: 2090, baseType: !2241, offset: 224)
!2245 = !DIDerivedType(tag: DW_TAG_member, name: "s_writers_key", scope: !558, file: !36, line: 2091, baseType: !2246, offset: 224)
!2246 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2241, elements: !525)
!2247 = !DIDerivedType(tag: DW_TAG_member, name: "i_lock_key", scope: !558, file: !36, line: 2093, baseType: !2241, offset: 224)
!2248 = !DIDerivedType(tag: DW_TAG_member, name: "i_mutex_key", scope: !558, file: !36, line: 2094, baseType: !2241, offset: 224)
!2249 = !DIDerivedType(tag: DW_TAG_member, name: "i_mutex_dir_key", scope: !558, file: !36, line: 2095, baseType: !2241, offset: 224)
!2250 = !DIDerivedType(tag: DW_TAG_member, name: "s_op", scope: !544, file: !36, line: 1347, baseType: !2251, size: 32, offset: 288)
!2251 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2252, size: 32)
!2252 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2253)
!2253 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "super_operations", file: !36, line: 1807, size: 800, elements: !2254)
!2254 = !{!2255, !2259, !2263, !2267, !2271, !2275, !2276, !2277, !2281, !2285, !2286, !2287, !2288, !2294, !2298, !2299, !2303, !2304, !2305, !2306, !2310, !2314, !2364, !2368, !2380}
!2255 = !DIDerivedType(tag: DW_TAG_member, name: "alloc_inode", scope: !2253, file: !36, line: 1808, baseType: !2256, size: 32)
!2256 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2257, size: 32)
!2257 = !DISubroutineType(types: !2258)
!2258 = !{!348, !543}
!2259 = !DIDerivedType(tag: DW_TAG_member, name: "destroy_inode", scope: !2253, file: !36, line: 1809, baseType: !2260, size: 32, offset: 32)
!2260 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2261, size: 32)
!2261 = !DISubroutineType(types: !2262)
!2262 = !{null, !348}
!2263 = !DIDerivedType(tag: DW_TAG_member, name: "dirty_inode", scope: !2253, file: !36, line: 1811, baseType: !2264, size: 32, offset: 64)
!2264 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2265, size: 32)
!2265 = !DISubroutineType(types: !2266)
!2266 = !{null, !348, !198}
!2267 = !DIDerivedType(tag: DW_TAG_member, name: "write_inode", scope: !2253, file: !36, line: 1812, baseType: !2268, size: 32, offset: 96)
!2268 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2269, size: 32)
!2269 = !DISubroutineType(types: !2270)
!2270 = !{!198, !348, !1712}
!2271 = !DIDerivedType(tag: DW_TAG_member, name: "drop_inode", scope: !2253, file: !36, line: 1813, baseType: !2272, size: 32, offset: 128)
!2272 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2273, size: 32)
!2273 = !DISubroutineType(types: !2274)
!2274 = !{!198, !348}
!2275 = !DIDerivedType(tag: DW_TAG_member, name: "evict_inode", scope: !2253, file: !36, line: 1814, baseType: !2260, size: 32, offset: 160)
!2276 = !DIDerivedType(tag: DW_TAG_member, name: "put_super", scope: !2253, file: !36, line: 1815, baseType: !567, size: 32, offset: 192)
!2277 = !DIDerivedType(tag: DW_TAG_member, name: "sync_fs", scope: !2253, file: !36, line: 1816, baseType: !2278, size: 32, offset: 224)
!2278 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2279, size: 32)
!2279 = !DISubroutineType(types: !2280)
!2280 = !{!198, !543, !198}
!2281 = !DIDerivedType(tag: DW_TAG_member, name: "freeze_super", scope: !2253, file: !36, line: 1817, baseType: !2282, size: 32, offset: 256)
!2282 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2283, size: 32)
!2283 = !DISubroutineType(types: !2284)
!2284 = !{!198, !543}
!2285 = !DIDerivedType(tag: DW_TAG_member, name: "freeze_fs", scope: !2253, file: !36, line: 1818, baseType: !2282, size: 32, offset: 288)
!2286 = !DIDerivedType(tag: DW_TAG_member, name: "thaw_super", scope: !2253, file: !36, line: 1819, baseType: !2282, size: 32, offset: 320)
!2287 = !DIDerivedType(tag: DW_TAG_member, name: "unfreeze_fs", scope: !2253, file: !36, line: 1820, baseType: !2282, size: 32, offset: 352)
!2288 = !DIDerivedType(tag: DW_TAG_member, name: "statfs", scope: !2253, file: !36, line: 1821, baseType: !2289, size: 32, offset: 384)
!2289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2290, size: 32)
!2290 = !DISubroutineType(types: !2291)
!2291 = !{!198, !310, !2292}
!2292 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2293, size: 32)
!2293 = !DICompositeType(tag: DW_TAG_structure_type, name: "kstatfs", file: !36, line: 52, flags: DIFlagFwdDecl)
!2294 = !DIDerivedType(tag: DW_TAG_member, name: "remount_fs", scope: !2253, file: !36, line: 1822, baseType: !2295, size: 32, offset: 416)
!2295 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2296, size: 32)
!2296 = !DISubroutineType(types: !2297)
!2297 = !{!198, !543, !536, !254}
!2298 = !DIDerivedType(tag: DW_TAG_member, name: "umount_begin", scope: !2253, file: !36, line: 1823, baseType: !567, size: 32, offset: 448)
!2299 = !DIDerivedType(tag: DW_TAG_member, name: "show_options", scope: !2253, file: !36, line: 1825, baseType: !2300, size: 32, offset: 480)
!2300 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2301, size: 32)
!2301 = !DISubroutineType(types: !2302)
!2302 = !{!198, !802, !310}
!2303 = !DIDerivedType(tag: DW_TAG_member, name: "show_devname", scope: !2253, file: !36, line: 1826, baseType: !2300, size: 32, offset: 512)
!2304 = !DIDerivedType(tag: DW_TAG_member, name: "show_path", scope: !2253, file: !36, line: 1827, baseType: !2300, size: 32, offset: 544)
!2305 = !DIDerivedType(tag: DW_TAG_member, name: "show_stats", scope: !2253, file: !36, line: 1828, baseType: !2300, size: 32, offset: 576)
!2306 = !DIDerivedType(tag: DW_TAG_member, name: "quota_read", scope: !2253, file: !36, line: 1830, baseType: !2307, size: 32, offset: 608)
!2307 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2308, size: 32)
!2308 = !DISubroutineType(types: !2309)
!2309 = !{!278, !543, !198, !254, !200, !452}
!2310 = !DIDerivedType(tag: DW_TAG_member, name: "quota_write", scope: !2253, file: !36, line: 1831, baseType: !2311, size: 32, offset: 640)
!2311 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2312, size: 32)
!2312 = !DISubroutineType(types: !2313)
!2313 = !{!278, !543, !198, !157, !200, !452}
!2314 = !DIDerivedType(tag: DW_TAG_member, name: "get_dquots", scope: !2253, file: !36, line: 1832, baseType: !2315, size: 32, offset: 672)
!2315 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2316, size: 32)
!2316 = !DISubroutineType(types: !2317)
!2317 = !{!2318, !348}
!2318 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2319, size: 32)
!2319 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2320, size: 32)
!2320 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dquot", file: !20, line: 295, size: 1280, elements: !2321)
!2321 = !{!2322, !2323, !2324, !2325, !2326, !2327, !2328, !2329, !2330, !2346, !2347, !2348}
!2322 = !DIDerivedType(tag: DW_TAG_member, name: "dq_hash", scope: !2320, file: !20, line: 296, baseType: !1256, size: 64)
!2323 = !DIDerivedType(tag: DW_TAG_member, name: "dq_inuse", scope: !2320, file: !20, line: 297, baseType: !547, size: 64, offset: 64)
!2324 = !DIDerivedType(tag: DW_TAG_member, name: "dq_free", scope: !2320, file: !20, line: 298, baseType: !547, size: 64, offset: 128)
!2325 = !DIDerivedType(tag: DW_TAG_member, name: "dq_dirty", scope: !2320, file: !20, line: 299, baseType: !547, size: 64, offset: 192)
!2326 = !DIDerivedType(tag: DW_TAG_member, name: "dq_lock", scope: !2320, file: !20, line: 300, baseType: !815, size: 160, offset: 256)
!2327 = !DIDerivedType(tag: DW_TAG_member, name: "dq_dqb_lock", scope: !2320, file: !20, line: 301, baseType: !597, size: 32, offset: 416)
!2328 = !DIDerivedType(tag: DW_TAG_member, name: "dq_count", scope: !2320, file: !20, line: 302, baseType: !722, size: 32, offset: 448)
!2329 = !DIDerivedType(tag: DW_TAG_member, name: "dq_sb", scope: !2320, file: !20, line: 303, baseType: !543, size: 32, offset: 480)
!2330 = !DIDerivedType(tag: DW_TAG_member, name: "dq_id", scope: !2320, file: !20, line: 304, baseType: !2331, size: 64, offset: 512)
!2331 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kqid", file: !20, line: 68, size: 64, elements: !2332)
!2332 = !{!2333, !2345}
!2333 = !DIDerivedType(tag: DW_TAG_member, scope: !2331, file: !20, line: 69, baseType: !2334, size: 32)
!2334 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !2331, file: !20, line: 69, size: 32, elements: !2335)
!2335 = !{!2336, !2337, !2338}
!2336 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !2334, file: !20, line: 70, baseType: !354, size: 32)
!2337 = !DIDerivedType(tag: DW_TAG_member, name: "gid", scope: !2334, file: !20, line: 71, baseType: !362, size: 32)
!2338 = !DIDerivedType(tag: DW_TAG_member, name: "projid", scope: !2334, file: !20, line: 72, baseType: !2339, size: 32)
!2339 = !DIDerivedType(tag: DW_TAG_typedef, name: "kprojid_t", file: !2340, line: 24, baseType: !2341)
!2340 = !DIFile(filename: "./include/linux/projid.h", directory: "/home/swb/ldr-linux")
!2341 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !2340, line: 22, size: 32, elements: !2342)
!2342 = !{!2343}
!2343 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !2341, file: !2340, line: 23, baseType: !2344, size: 32)
!2344 = !DIDerivedType(tag: DW_TAG_typedef, name: "projid_t", file: !2340, line: 20, baseType: !360)
!2345 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !2331, file: !20, line: 74, baseType: !19, size: 32, offset: 32)
!2346 = !DIDerivedType(tag: DW_TAG_member, name: "dq_off", scope: !2320, file: !20, line: 305, baseType: !452, size: 64, offset: 576)
!2347 = !DIDerivedType(tag: DW_TAG_member, name: "dq_flags", scope: !2320, file: !20, line: 306, baseType: !259, size: 32, offset: 640)
!2348 = !DIDerivedType(tag: DW_TAG_member, name: "dq_dqb", scope: !2320, file: !20, line: 307, baseType: !2349, size: 576, offset: 704)
!2349 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mem_dqblk", file: !20, line: 205, size: 576, elements: !2350)
!2350 = !{!2351, !2353, !2354, !2355, !2356, !2357, !2358, !2359, !2363}
!2351 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_bhardlimit", scope: !2349, file: !20, line: 206, baseType: !2352, size: 64)
!2352 = !DIDerivedType(tag: DW_TAG_typedef, name: "qsize_t", file: !20, line: 66, baseType: !454)
!2353 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_bsoftlimit", scope: !2349, file: !20, line: 207, baseType: !2352, size: 64, offset: 64)
!2354 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_curspace", scope: !2349, file: !20, line: 208, baseType: !2352, size: 64, offset: 128)
!2355 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_rsvspace", scope: !2349, file: !20, line: 209, baseType: !2352, size: 64, offset: 192)
!2356 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_ihardlimit", scope: !2349, file: !20, line: 210, baseType: !2352, size: 64, offset: 256)
!2357 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_isoftlimit", scope: !2349, file: !20, line: 211, baseType: !2352, size: 64, offset: 320)
!2358 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_curinodes", scope: !2349, file: !20, line: 212, baseType: !2352, size: 64, offset: 384)
!2359 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_btime", scope: !2349, file: !20, line: 213, baseType: !2360, size: 64, offset: 448)
!2360 = !DIDerivedType(tag: DW_TAG_typedef, name: "time64_t", file: !2361, line: 8, baseType: !2362)
!2361 = !DIFile(filename: "./include/linux/time64.h", directory: "/home/swb/ldr-linux")
!2362 = !DIDerivedType(tag: DW_TAG_typedef, name: "__s64", file: !435, line: 30, baseType: !454)
!2363 = !DIDerivedType(tag: DW_TAG_member, name: "dqb_itime", scope: !2349, file: !20, line: 214, baseType: !2360, size: 64, offset: 512)
!2364 = !DIDerivedType(tag: DW_TAG_member, name: "bdev_try_to_free_page", scope: !2253, file: !36, line: 1834, baseType: !2365, size: 32, offset: 704)
!2365 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2366, size: 32)
!2366 = !DISubroutineType(types: !2367)
!2367 = !{!198, !543, !1683, !143}
!2368 = !DIDerivedType(tag: DW_TAG_member, name: "nr_cached_objects", scope: !2253, file: !36, line: 1835, baseType: !2369, size: 32, offset: 736)
!2369 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2370, size: 32)
!2370 = !DISubroutineType(types: !2371)
!2371 = !{!462, !543, !2372}
!2372 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2373, size: 32)
!2373 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "shrink_control", file: !1877, line: 12, size: 160, elements: !2374)
!2374 = !{!2375, !2376, !2377, !2378, !2379}
!2375 = !DIDerivedType(tag: DW_TAG_member, name: "gfp_mask", scope: !2373, file: !1877, line: 13, baseType: !143, size: 32)
!2376 = !DIDerivedType(tag: DW_TAG_member, name: "nr_to_scan", scope: !2373, file: !1877, line: 20, baseType: !259, size: 32, offset: 32)
!2377 = !DIDerivedType(tag: DW_TAG_member, name: "nr_scanned", scope: !2373, file: !1877, line: 27, baseType: !259, size: 32, offset: 64)
!2378 = !DIDerivedType(tag: DW_TAG_member, name: "nid", scope: !2373, file: !1877, line: 30, baseType: !198, size: 32, offset: 96)
!2379 = !DIDerivedType(tag: DW_TAG_member, name: "memcg", scope: !2373, file: !1877, line: 33, baseType: !1875, size: 32, offset: 128)
!2380 = !DIDerivedType(tag: DW_TAG_member, name: "free_cached_objects", scope: !2253, file: !36, line: 1837, baseType: !2369, size: 32, offset: 768)
!2381 = !DIDerivedType(tag: DW_TAG_member, name: "dq_op", scope: !544, file: !36, line: 1348, baseType: !2382, size: 32, offset: 320)
!2382 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2383, size: 32)
!2383 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2384)
!2384 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dquot_operations", file: !20, line: 323, size: 352, elements: !2385)
!2385 = !{!2386, !2390, !2394, !2398, !2399, !2400, !2401, !2402, !2407, !2412, !2416}
!2386 = !DIDerivedType(tag: DW_TAG_member, name: "write_dquot", scope: !2384, file: !20, line: 324, baseType: !2387, size: 32)
!2387 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2388, size: 32)
!2388 = !DISubroutineType(types: !2389)
!2389 = !{!198, !2319}
!2390 = !DIDerivedType(tag: DW_TAG_member, name: "alloc_dquot", scope: !2384, file: !20, line: 325, baseType: !2391, size: 32, offset: 32)
!2391 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2392, size: 32)
!2392 = !DISubroutineType(types: !2393)
!2393 = !{!2319, !543, !198}
!2394 = !DIDerivedType(tag: DW_TAG_member, name: "destroy_dquot", scope: !2384, file: !20, line: 326, baseType: !2395, size: 32, offset: 64)
!2395 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2396, size: 32)
!2396 = !DISubroutineType(types: !2397)
!2397 = !{null, !2319}
!2398 = !DIDerivedType(tag: DW_TAG_member, name: "acquire_dquot", scope: !2384, file: !20, line: 327, baseType: !2387, size: 32, offset: 96)
!2399 = !DIDerivedType(tag: DW_TAG_member, name: "release_dquot", scope: !2384, file: !20, line: 328, baseType: !2387, size: 32, offset: 128)
!2400 = !DIDerivedType(tag: DW_TAG_member, name: "mark_dirty", scope: !2384, file: !20, line: 329, baseType: !2387, size: 32, offset: 160)
!2401 = !DIDerivedType(tag: DW_TAG_member, name: "write_info", scope: !2384, file: !20, line: 330, baseType: !2278, size: 32, offset: 192)
!2402 = !DIDerivedType(tag: DW_TAG_member, name: "get_reserved_space", scope: !2384, file: !20, line: 333, baseType: !2403, size: 32, offset: 224)
!2403 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2404, size: 32)
!2404 = !DISubroutineType(types: !2405)
!2405 = !{!2406, !348}
!2406 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2352, size: 32)
!2407 = !DIDerivedType(tag: DW_TAG_member, name: "get_projid", scope: !2384, file: !20, line: 334, baseType: !2408, size: 32, offset: 256)
!2408 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2409, size: 32)
!2409 = !DISubroutineType(types: !2410)
!2410 = !{!198, !348, !2411}
!2411 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2339, size: 32)
!2412 = !DIDerivedType(tag: DW_TAG_member, name: "get_inode_usage", scope: !2384, file: !20, line: 336, baseType: !2413, size: 32, offset: 288)
!2413 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2414, size: 32)
!2414 = !DISubroutineType(types: !2415)
!2415 = !{!198, !348, !2406}
!2416 = !DIDerivedType(tag: DW_TAG_member, name: "get_next_id", scope: !2384, file: !20, line: 338, baseType: !2417, size: 32, offset: 320)
!2417 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2418, size: 32)
!2418 = !DISubroutineType(types: !2419)
!2419 = !{!198, !543, !2420}
!2420 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2331, size: 32)
!2421 = !DIDerivedType(tag: DW_TAG_member, name: "s_qcop", scope: !544, file: !36, line: 1349, baseType: !2422, size: 32, offset: 352)
!2422 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2423, size: 32)
!2423 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2424)
!2424 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "quotactl_ops", file: !20, line: 435, size: 352, elements: !2425)
!2425 = !{!2426, !2430, !2431, !2435, !2436, !2437, !2452, !2475, !2479, !2480, !2503}
!2426 = !DIDerivedType(tag: DW_TAG_member, name: "quota_on", scope: !2424, file: !20, line: 436, baseType: !2427, size: 32)
!2427 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2428, size: 32)
!2428 = !DISubroutineType(types: !2429)
!2429 = !{!198, !543, !198, !198, !471}
!2430 = !DIDerivedType(tag: DW_TAG_member, name: "quota_off", scope: !2424, file: !20, line: 437, baseType: !2278, size: 32, offset: 32)
!2431 = !DIDerivedType(tag: DW_TAG_member, name: "quota_enable", scope: !2424, file: !20, line: 438, baseType: !2432, size: 32, offset: 64)
!2432 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2433, size: 32)
!2433 = !DISubroutineType(types: !2434)
!2434 = !{!198, !543, !7}
!2435 = !DIDerivedType(tag: DW_TAG_member, name: "quota_disable", scope: !2424, file: !20, line: 439, baseType: !2432, size: 32, offset: 96)
!2436 = !DIDerivedType(tag: DW_TAG_member, name: "quota_sync", scope: !2424, file: !20, line: 440, baseType: !2278, size: 32, offset: 128)
!2437 = !DIDerivedType(tag: DW_TAG_member, name: "set_info", scope: !2424, file: !20, line: 441, baseType: !2438, size: 32, offset: 160)
!2438 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2439, size: 32)
!2439 = !DISubroutineType(types: !2440)
!2440 = !{!198, !543, !198, !2441}
!2441 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2442, size: 32)
!2442 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "qc_info", file: !20, line: 422, size: 256, elements: !2443)
!2443 = !{!2444, !2445, !2446, !2447, !2448, !2449, !2450, !2451}
!2444 = !DIDerivedType(tag: DW_TAG_member, name: "i_fieldmask", scope: !2442, file: !20, line: 423, baseType: !198, size: 32)
!2445 = !DIDerivedType(tag: DW_TAG_member, name: "i_flags", scope: !2442, file: !20, line: 424, baseType: !7, size: 32, offset: 32)
!2446 = !DIDerivedType(tag: DW_TAG_member, name: "i_spc_timelimit", scope: !2442, file: !20, line: 425, baseType: !7, size: 32, offset: 64)
!2447 = !DIDerivedType(tag: DW_TAG_member, name: "i_ino_timelimit", scope: !2442, file: !20, line: 427, baseType: !7, size: 32, offset: 96)
!2448 = !DIDerivedType(tag: DW_TAG_member, name: "i_rt_spc_timelimit", scope: !2442, file: !20, line: 428, baseType: !7, size: 32, offset: 128)
!2449 = !DIDerivedType(tag: DW_TAG_member, name: "i_spc_warnlimit", scope: !2442, file: !20, line: 429, baseType: !7, size: 32, offset: 160)
!2450 = !DIDerivedType(tag: DW_TAG_member, name: "i_ino_warnlimit", scope: !2442, file: !20, line: 430, baseType: !7, size: 32, offset: 192)
!2451 = !DIDerivedType(tag: DW_TAG_member, name: "i_rt_spc_warnlimit", scope: !2442, file: !20, line: 431, baseType: !7, size: 32, offset: 224)
!2452 = !DIDerivedType(tag: DW_TAG_member, name: "get_dqblk", scope: !2424, file: !20, line: 442, baseType: !2453, size: 32, offset: 192)
!2453 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2454, size: 32)
!2454 = !DISubroutineType(types: !2455)
!2455 = !{!198, !543, !2331, !2456}
!2456 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2457, size: 32)
!2457 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "qc_dqblk", file: !20, line: 344, size: 960, elements: !2458)
!2458 = !{!2459, !2460, !2461, !2462, !2463, !2464, !2465, !2466, !2467, !2468, !2469, !2470, !2471, !2472, !2473, !2474}
!2459 = !DIDerivedType(tag: DW_TAG_member, name: "d_fieldmask", scope: !2457, file: !20, line: 345, baseType: !198, size: 32)
!2460 = !DIDerivedType(tag: DW_TAG_member, name: "d_spc_hardlimit", scope: !2457, file: !20, line: 346, baseType: !341, size: 64, offset: 64)
!2461 = !DIDerivedType(tag: DW_TAG_member, name: "d_spc_softlimit", scope: !2457, file: !20, line: 347, baseType: !341, size: 64, offset: 128)
!2462 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino_hardlimit", scope: !2457, file: !20, line: 348, baseType: !341, size: 64, offset: 192)
!2463 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino_softlimit", scope: !2457, file: !20, line: 349, baseType: !341, size: 64, offset: 256)
!2464 = !DIDerivedType(tag: DW_TAG_member, name: "d_space", scope: !2457, file: !20, line: 350, baseType: !341, size: 64, offset: 320)
!2465 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino_count", scope: !2457, file: !20, line: 351, baseType: !341, size: 64, offset: 384)
!2466 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino_timer", scope: !2457, file: !20, line: 352, baseType: !1053, size: 64, offset: 448)
!2467 = !DIDerivedType(tag: DW_TAG_member, name: "d_spc_timer", scope: !2457, file: !20, line: 354, baseType: !1053, size: 64, offset: 512)
!2468 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino_warns", scope: !2457, file: !20, line: 355, baseType: !198, size: 32, offset: 576)
!2469 = !DIDerivedType(tag: DW_TAG_member, name: "d_spc_warns", scope: !2457, file: !20, line: 356, baseType: !198, size: 32, offset: 608)
!2470 = !DIDerivedType(tag: DW_TAG_member, name: "d_rt_spc_hardlimit", scope: !2457, file: !20, line: 357, baseType: !341, size: 64, offset: 640)
!2471 = !DIDerivedType(tag: DW_TAG_member, name: "d_rt_spc_softlimit", scope: !2457, file: !20, line: 358, baseType: !341, size: 64, offset: 704)
!2472 = !DIDerivedType(tag: DW_TAG_member, name: "d_rt_space", scope: !2457, file: !20, line: 359, baseType: !341, size: 64, offset: 768)
!2473 = !DIDerivedType(tag: DW_TAG_member, name: "d_rt_spc_timer", scope: !2457, file: !20, line: 360, baseType: !1053, size: 64, offset: 832)
!2474 = !DIDerivedType(tag: DW_TAG_member, name: "d_rt_spc_warns", scope: !2457, file: !20, line: 361, baseType: !198, size: 32, offset: 896)
!2475 = !DIDerivedType(tag: DW_TAG_member, name: "get_nextdqblk", scope: !2424, file: !20, line: 443, baseType: !2476, size: 32, offset: 224)
!2476 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2477, size: 32)
!2477 = !DISubroutineType(types: !2478)
!2478 = !{!198, !543, !2420, !2456}
!2479 = !DIDerivedType(tag: DW_TAG_member, name: "set_dqblk", scope: !2424, file: !20, line: 445, baseType: !2453, size: 32, offset: 256)
!2480 = !DIDerivedType(tag: DW_TAG_member, name: "get_state", scope: !2424, file: !20, line: 446, baseType: !2481, size: 32, offset: 288)
!2481 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2482, size: 32)
!2482 = !DISubroutineType(types: !2483)
!2483 = !{!198, !543, !2484}
!2484 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2485, size: 32)
!2485 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "qc_state", file: !20, line: 410, size: 1408, elements: !2486)
!2486 = !{!2487, !2488}
!2487 = !DIDerivedType(tag: DW_TAG_member, name: "s_incoredqs", scope: !2485, file: !20, line: 411, baseType: !7, size: 32)
!2488 = !DIDerivedType(tag: DW_TAG_member, name: "s_state", scope: !2485, file: !20, line: 418, baseType: !2489, size: 1344, offset: 64)
!2489 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2490, size: 1344, elements: !525)
!2490 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "qc_type_state", file: !20, line: 396, size: 448, elements: !2491)
!2491 = !{!2492, !2493, !2494, !2495, !2496, !2497, !2498, !2499, !2500, !2502}
!2492 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2490, file: !20, line: 397, baseType: !7, size: 32)
!2493 = !DIDerivedType(tag: DW_TAG_member, name: "spc_timelimit", scope: !2490, file: !20, line: 398, baseType: !7, size: 32, offset: 32)
!2494 = !DIDerivedType(tag: DW_TAG_member, name: "ino_timelimit", scope: !2490, file: !20, line: 400, baseType: !7, size: 32, offset: 64)
!2495 = !DIDerivedType(tag: DW_TAG_member, name: "rt_spc_timelimit", scope: !2490, file: !20, line: 401, baseType: !7, size: 32, offset: 96)
!2496 = !DIDerivedType(tag: DW_TAG_member, name: "spc_warnlimit", scope: !2490, file: !20, line: 402, baseType: !7, size: 32, offset: 128)
!2497 = !DIDerivedType(tag: DW_TAG_member, name: "ino_warnlimit", scope: !2490, file: !20, line: 403, baseType: !7, size: 32, offset: 160)
!2498 = !DIDerivedType(tag: DW_TAG_member, name: "rt_spc_warnlimit", scope: !2490, file: !20, line: 404, baseType: !7, size: 32, offset: 192)
!2499 = !DIDerivedType(tag: DW_TAG_member, name: "ino", scope: !2490, file: !20, line: 405, baseType: !342, size: 64, offset: 256)
!2500 = !DIDerivedType(tag: DW_TAG_member, name: "blocks", scope: !2490, file: !20, line: 406, baseType: !2501, size: 64, offset: 320)
!2501 = !DIDerivedType(tag: DW_TAG_typedef, name: "blkcnt_t", file: !144, line: 132, baseType: !341)
!2502 = !DIDerivedType(tag: DW_TAG_member, name: "nextents", scope: !2490, file: !20, line: 407, baseType: !2501, size: 64, offset: 384)
!2503 = !DIDerivedType(tag: DW_TAG_member, name: "rm_xquota", scope: !2424, file: !20, line: 447, baseType: !2432, size: 32, offset: 320)
!2504 = !DIDerivedType(tag: DW_TAG_member, name: "s_export_op", scope: !544, file: !36, line: 1350, baseType: !2505, size: 32, offset: 384)
!2505 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2506, size: 32)
!2506 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2507)
!2507 = !DICompositeType(tag: DW_TAG_structure_type, name: "export_operations", file: !36, line: 45, flags: DIFlagFwdDecl)
!2508 = !DIDerivedType(tag: DW_TAG_member, name: "s_flags", scope: !544, file: !36, line: 1351, baseType: !259, size: 32, offset: 416)
!2509 = !DIDerivedType(tag: DW_TAG_member, name: "s_iflags", scope: !544, file: !36, line: 1352, baseType: !259, size: 32, offset: 448)
!2510 = !DIDerivedType(tag: DW_TAG_member, name: "s_magic", scope: !544, file: !36, line: 1353, baseType: !259, size: 32, offset: 480)
!2511 = !DIDerivedType(tag: DW_TAG_member, name: "s_root", scope: !544, file: !36, line: 1354, baseType: !310, size: 32, offset: 512)
!2512 = !DIDerivedType(tag: DW_TAG_member, name: "s_umount", scope: !544, file: !36, line: 1355, baseType: !970, size: 192, offset: 544)
!2513 = !DIDerivedType(tag: DW_TAG_member, name: "s_count", scope: !544, file: !36, line: 1356, baseType: !198, size: 32, offset: 736)
!2514 = !DIDerivedType(tag: DW_TAG_member, name: "s_active", scope: !544, file: !36, line: 1357, baseType: !722, size: 32, offset: 768)
!2515 = !DIDerivedType(tag: DW_TAG_member, name: "s_xattr", scope: !544, file: !36, line: 1361, baseType: !2516, size: 32, offset: 800)
!2516 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2517, size: 32)
!2517 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2518, size: 32)
!2518 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2519)
!2519 = !DICompositeType(tag: DW_TAG_structure_type, name: "xattr_handler", file: !36, line: 1361, flags: DIFlagFwdDecl)
!2520 = !DIDerivedType(tag: DW_TAG_member, name: "s_cop", scope: !544, file: !36, line: 1363, baseType: !2521, size: 32, offset: 832)
!2521 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2522, size: 32)
!2522 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2523)
!2523 = !DICompositeType(tag: DW_TAG_structure_type, name: "fscrypt_operations", file: !36, line: 61, flags: DIFlagFwdDecl)
!2524 = !DIDerivedType(tag: DW_TAG_member, name: "s_anon", scope: !544, file: !36, line: 1365, baseType: !2525, size: 32, offset: 864)
!2525 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hlist_bl_head", file: !322, line: 34, size: 32, elements: !2526)
!2526 = !{!2527}
!2527 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !2525, file: !322, line: 35, baseType: !325, size: 32)
!2528 = !DIDerivedType(tag: DW_TAG_member, name: "s_mounts", scope: !544, file: !36, line: 1366, baseType: !547, size: 64, offset: 896)
!2529 = !DIDerivedType(tag: DW_TAG_member, name: "s_bdev", scope: !544, file: !36, line: 1367, baseType: !2530, size: 32, offset: 960)
!2530 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2531, size: 32)
!2531 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "block_device", file: !36, line: 420, size: 1056, elements: !2532)
!2532 = !{!2533, !2534, !2535, !2536, !2537, !2538, !2539, !2540, !2541, !2542, !2543, !2544, !2545, !2546, !2549, !2550, !2551, !2554, !2557, !2558, !2559, !2560, !2561}
!2533 = !DIDerivedType(tag: DW_TAG_member, name: "bd_dev", scope: !2531, file: !36, line: 421, baseType: !432, size: 32)
!2534 = !DIDerivedType(tag: DW_TAG_member, name: "bd_openers", scope: !2531, file: !36, line: 422, baseType: !198, size: 32, offset: 32)
!2535 = !DIDerivedType(tag: DW_TAG_member, name: "bd_inode", scope: !2531, file: !36, line: 423, baseType: !348, size: 32, offset: 64)
!2536 = !DIDerivedType(tag: DW_TAG_member, name: "bd_super", scope: !2531, file: !36, line: 424, baseType: !543, size: 32, offset: 96)
!2537 = !DIDerivedType(tag: DW_TAG_member, name: "bd_mutex", scope: !2531, file: !36, line: 425, baseType: !815, size: 160, offset: 128)
!2538 = !DIDerivedType(tag: DW_TAG_member, name: "bd_claiming", scope: !2531, file: !36, line: 426, baseType: !199, size: 32, offset: 288)
!2539 = !DIDerivedType(tag: DW_TAG_member, name: "bd_holder", scope: !2531, file: !36, line: 427, baseType: !199, size: 32, offset: 320)
!2540 = !DIDerivedType(tag: DW_TAG_member, name: "bd_holders", scope: !2531, file: !36, line: 428, baseType: !198, size: 32, offset: 352)
!2541 = !DIDerivedType(tag: DW_TAG_member, name: "bd_write_holder", scope: !2531, file: !36, line: 429, baseType: !186, size: 8, offset: 384)
!2542 = !DIDerivedType(tag: DW_TAG_member, name: "bd_holder_disks", scope: !2531, file: !36, line: 431, baseType: !547, size: 64, offset: 416)
!2543 = !DIDerivedType(tag: DW_TAG_member, name: "bd_contains", scope: !2531, file: !36, line: 433, baseType: !2530, size: 32, offset: 480)
!2544 = !DIDerivedType(tag: DW_TAG_member, name: "bd_block_size", scope: !2531, file: !36, line: 434, baseType: !7, size: 32, offset: 512)
!2545 = !DIDerivedType(tag: DW_TAG_member, name: "bd_partno", scope: !2531, file: !36, line: 435, baseType: !1122, size: 8, offset: 544)
!2546 = !DIDerivedType(tag: DW_TAG_member, name: "bd_part", scope: !2531, file: !36, line: 436, baseType: !2547, size: 32, offset: 576)
!2547 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2548, size: 32)
!2548 = !DICompositeType(tag: DW_TAG_structure_type, name: "hd_struct", file: !36, line: 436, flags: DIFlagFwdDecl)
!2549 = !DIDerivedType(tag: DW_TAG_member, name: "bd_part_count", scope: !2531, file: !36, line: 438, baseType: !7, size: 32, offset: 608)
!2550 = !DIDerivedType(tag: DW_TAG_member, name: "bd_invalidated", scope: !2531, file: !36, line: 439, baseType: !198, size: 32, offset: 640)
!2551 = !DIDerivedType(tag: DW_TAG_member, name: "bd_disk", scope: !2531, file: !36, line: 440, baseType: !2552, size: 32, offset: 672)
!2552 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2553, size: 32)
!2553 = !DICompositeType(tag: DW_TAG_structure_type, name: "gendisk", file: !36, line: 440, flags: DIFlagFwdDecl)
!2554 = !DIDerivedType(tag: DW_TAG_member, name: "bd_queue", scope: !2531, file: !36, line: 441, baseType: !2555, size: 32, offset: 704)
!2555 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2556, size: 32)
!2556 = !DICompositeType(tag: DW_TAG_structure_type, name: "request_queue", file: !36, line: 418, flags: DIFlagFwdDecl)
!2557 = !DIDerivedType(tag: DW_TAG_member, name: "bd_bdi", scope: !2531, file: !36, line: 442, baseType: !1570, size: 32, offset: 736)
!2558 = !DIDerivedType(tag: DW_TAG_member, name: "bd_list", scope: !2531, file: !36, line: 443, baseType: !547, size: 64, offset: 768)
!2559 = !DIDerivedType(tag: DW_TAG_member, name: "bd_private", scope: !2531, file: !36, line: 450, baseType: !259, size: 32, offset: 832)
!2560 = !DIDerivedType(tag: DW_TAG_member, name: "bd_fsfreeze_count", scope: !2531, file: !36, line: 453, baseType: !198, size: 32, offset: 864)
!2561 = !DIDerivedType(tag: DW_TAG_member, name: "bd_fsfreeze_mutex", scope: !2531, file: !36, line: 455, baseType: !815, size: 160, offset: 896)
!2562 = !DIDerivedType(tag: DW_TAG_member, name: "s_bdi", scope: !544, file: !36, line: 1368, baseType: !1570, size: 32, offset: 992)
!2563 = !DIDerivedType(tag: DW_TAG_member, name: "s_mtd", scope: !544, file: !36, line: 1369, baseType: !2564, size: 32, offset: 1024)
!2564 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2565, size: 32)
!2565 = !DICompositeType(tag: DW_TAG_structure_type, name: "mtd_info", file: !36, line: 1369, flags: DIFlagFwdDecl)
!2566 = !DIDerivedType(tag: DW_TAG_member, name: "s_instances", scope: !544, file: !36, line: 1370, baseType: !1256, size: 64, offset: 1056)
!2567 = !DIDerivedType(tag: DW_TAG_member, name: "s_quota_types", scope: !544, file: !36, line: 1371, baseType: !7, size: 32, offset: 1120)
!2568 = !DIDerivedType(tag: DW_TAG_member, name: "s_dquot", scope: !544, file: !36, line: 1372, baseType: !2569, size: 1792, offset: 1152)
!2569 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "quota_info", file: !20, line: 525, size: 1792, elements: !2570)
!2570 = !{!2571, !2572, !2573, !2575, !2607}
!2571 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2569, file: !20, line: 526, baseType: !7, size: 32)
!2572 = !DIDerivedType(tag: DW_TAG_member, name: "dqio_sem", scope: !2569, file: !20, line: 527, baseType: !970, size: 192, offset: 32)
!2573 = !DIDerivedType(tag: DW_TAG_member, name: "files", scope: !2569, file: !20, line: 528, baseType: !2574, size: 96, offset: 224)
!2574 = !DICompositeType(tag: DW_TAG_array_type, baseType: !348, size: 96, elements: !525)
!2575 = !DIDerivedType(tag: DW_TAG_member, name: "info", scope: !2569, file: !20, line: 529, baseType: !2576, size: 1344, offset: 320)
!2576 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2577, size: 1344, elements: !525)
!2577 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mem_dqinfo", file: !20, line: 222, size: 448, elements: !2578)
!2578 = !{!2579, !2599, !2600, !2601, !2602, !2603, !2604, !2605, !2606}
!2579 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_format", scope: !2577, file: !20, line: 223, baseType: !2580, size: 32)
!2580 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2581, size: 32)
!2581 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "quota_format_type", file: !20, line: 450, size: 128, elements: !2582)
!2582 = !{!2583, !2584, !2597, !2598}
!2583 = !DIDerivedType(tag: DW_TAG_member, name: "qf_fmt_id", scope: !2581, file: !20, line: 451, baseType: !198, size: 32)
!2584 = !DIDerivedType(tag: DW_TAG_member, name: "qf_ops", scope: !2581, file: !20, line: 452, baseType: !2585, size: 32, offset: 32)
!2585 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2586, size: 32)
!2586 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2587)
!2587 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "quota_format_ops", file: !20, line: 311, size: 256, elements: !2588)
!2588 = !{!2589, !2590, !2591, !2592, !2593, !2594, !2595, !2596}
!2589 = !DIDerivedType(tag: DW_TAG_member, name: "check_quota_file", scope: !2587, file: !20, line: 312, baseType: !2278, size: 32)
!2590 = !DIDerivedType(tag: DW_TAG_member, name: "read_file_info", scope: !2587, file: !20, line: 313, baseType: !2278, size: 32, offset: 32)
!2591 = !DIDerivedType(tag: DW_TAG_member, name: "write_file_info", scope: !2587, file: !20, line: 314, baseType: !2278, size: 32, offset: 64)
!2592 = !DIDerivedType(tag: DW_TAG_member, name: "free_file_info", scope: !2587, file: !20, line: 315, baseType: !2278, size: 32, offset: 96)
!2593 = !DIDerivedType(tag: DW_TAG_member, name: "read_dqblk", scope: !2587, file: !20, line: 316, baseType: !2387, size: 32, offset: 128)
!2594 = !DIDerivedType(tag: DW_TAG_member, name: "commit_dqblk", scope: !2587, file: !20, line: 317, baseType: !2387, size: 32, offset: 160)
!2595 = !DIDerivedType(tag: DW_TAG_member, name: "release_dqblk", scope: !2587, file: !20, line: 318, baseType: !2387, size: 32, offset: 192)
!2596 = !DIDerivedType(tag: DW_TAG_member, name: "get_next_id", scope: !2587, file: !20, line: 319, baseType: !2417, size: 32, offset: 224)
!2597 = !DIDerivedType(tag: DW_TAG_member, name: "qf_owner", scope: !2581, file: !20, line: 453, baseType: !571, size: 32, offset: 64)
!2598 = !DIDerivedType(tag: DW_TAG_member, name: "qf_next", scope: !2581, file: !20, line: 454, baseType: !2580, size: 32, offset: 96)
!2599 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_fmt_id", scope: !2577, file: !20, line: 224, baseType: !198, size: 32, offset: 32)
!2600 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_dirty_list", scope: !2577, file: !20, line: 226, baseType: !547, size: 64, offset: 64)
!2601 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_flags", scope: !2577, file: !20, line: 227, baseType: !259, size: 32, offset: 128)
!2602 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_bgrace", scope: !2577, file: !20, line: 228, baseType: !7, size: 32, offset: 160)
!2603 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_igrace", scope: !2577, file: !20, line: 229, baseType: !7, size: 32, offset: 192)
!2604 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_max_spc_limit", scope: !2577, file: !20, line: 230, baseType: !2352, size: 64, offset: 256)
!2605 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_max_ino_limit", scope: !2577, file: !20, line: 231, baseType: !2352, size: 64, offset: 320)
!2606 = !DIDerivedType(tag: DW_TAG_member, name: "dqi_priv", scope: !2577, file: !20, line: 232, baseType: !199, size: 32, offset: 384)
!2607 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !2569, file: !20, line: 530, baseType: !2608, size: 96, offset: 1664)
!2608 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2585, size: 96, elements: !525)
!2609 = !DIDerivedType(tag: DW_TAG_member, name: "s_writers", scope: !544, file: !36, line: 1374, baseType: !2610, size: 1856, offset: 2944)
!2610 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sb_writers", file: !36, line: 1334, size: 1856, elements: !2611)
!2611 = !{!2612, !2613, !2614}
!2612 = !DIDerivedType(tag: DW_TAG_member, name: "frozen", scope: !2610, file: !36, line: 1335, baseType: !198, size: 32)
!2613 = !DIDerivedType(tag: DW_TAG_member, name: "wait_unfrozen", scope: !2610, file: !36, line: 1336, baseType: !873, size: 96, offset: 32)
!2614 = !DIDerivedType(tag: DW_TAG_member, name: "rw_sem", scope: !2610, file: !36, line: 1337, baseType: !2615, size: 1728, offset: 128)
!2615 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2616, size: 1728, elements: !525)
!2616 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "percpu_rw_semaphore", file: !2617, line: 12, size: 576, elements: !2618)
!2617 = !DIFile(filename: "./include/linux/percpu-rwsem.h", directory: "/home/swb/ldr-linux")
!2618 = !{!2619, !2628, !2629, !2630, !2635}
!2619 = !DIDerivedType(tag: DW_TAG_member, name: "rss", scope: !2616, file: !2617, line: 13, baseType: !2620, size: 288)
!2620 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rcu_sync", file: !52, line: 32, size: 288, elements: !2621)
!2621 = !{!2622, !2623, !2624, !2625, !2626, !2627}
!2622 = !DIDerivedType(tag: DW_TAG_member, name: "gp_state", scope: !2620, file: !52, line: 33, baseType: !198, size: 32)
!2623 = !DIDerivedType(tag: DW_TAG_member, name: "gp_count", scope: !2620, file: !52, line: 34, baseType: !198, size: 32, offset: 32)
!2624 = !DIDerivedType(tag: DW_TAG_member, name: "gp_wait", scope: !2620, file: !52, line: 35, baseType: !873, size: 96, offset: 64)
!2625 = !DIDerivedType(tag: DW_TAG_member, name: "cb_state", scope: !2620, file: !52, line: 37, baseType: !198, size: 32, offset: 160)
!2626 = !DIDerivedType(tag: DW_TAG_member, name: "cb_head", scope: !2620, file: !52, line: 38, baseType: !293, size: 64, align: 32, offset: 192)
!2627 = !DIDerivedType(tag: DW_TAG_member, name: "gp_type", scope: !2620, file: !52, line: 40, baseType: !51, size: 32, offset: 256)
!2628 = !DIDerivedType(tag: DW_TAG_member, name: "read_count", scope: !2616, file: !2617, line: 14, baseType: !2142, size: 32, offset: 288)
!2629 = !DIDerivedType(tag: DW_TAG_member, name: "rw_sem", scope: !2616, file: !2617, line: 15, baseType: !970, size: 192, offset: 320)
!2630 = !DIDerivedType(tag: DW_TAG_member, name: "writer", scope: !2616, file: !2617, line: 16, baseType: !2631, size: 32, offset: 512)
!2631 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rcuwait", file: !2632, line: 20, size: 32, elements: !2633)
!2632 = !DIFile(filename: "./include/linux/rcuwait.h", directory: "/home/swb/ldr-linux")
!2633 = !{!2634}
!2634 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !2631, file: !2632, line: 21, baseType: !979, size: 32)
!2635 = !DIDerivedType(tag: DW_TAG_member, name: "readers_block", scope: !2616, file: !2617, line: 17, baseType: !198, size: 32, offset: 544)
!2636 = !DIDerivedType(tag: DW_TAG_member, name: "s_id", scope: !544, file: !36, line: 1376, baseType: !2637, size: 256, offset: 4800)
!2637 = !DICompositeType(tag: DW_TAG_array_type, baseType: !159, size: 256, elements: !650)
!2638 = !DIDerivedType(tag: DW_TAG_member, name: "s_uuid", scope: !544, file: !36, line: 1377, baseType: !2639, size: 128, offset: 5056)
!2639 = !DIDerivedType(tag: DW_TAG_typedef, name: "uuid_t", file: !2640, line: 25, baseType: !2641)
!2640 = !DIFile(filename: "./include/linux/uuid.h", directory: "/home/swb/ldr-linux")
!2641 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !2640, line: 23, size: 128, elements: !2642)
!2642 = !{!2643}
!2643 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !2641, file: !2640, line: 24, baseType: !2644, size: 128)
!2644 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2645, size: 128, elements: !1477)
!2645 = !DIDerivedType(tag: DW_TAG_typedef, name: "__u8", file: !435, line: 21, baseType: !346)
!2646 = !DIDerivedType(tag: DW_TAG_member, name: "s_fs_info", scope: !544, file: !36, line: 1379, baseType: !199, size: 32, offset: 5184)
!2647 = !DIDerivedType(tag: DW_TAG_member, name: "s_max_links", scope: !544, file: !36, line: 1380, baseType: !7, size: 32, offset: 5216)
!2648 = !DIDerivedType(tag: DW_TAG_member, name: "s_mode", scope: !544, file: !36, line: 1381, baseType: !2649, size: 32, offset: 5248)
!2649 = !DIDerivedType(tag: DW_TAG_typedef, name: "fmode_t", file: !144, line: 159, baseType: !7)
!2650 = !DIDerivedType(tag: DW_TAG_member, name: "s_time_gran", scope: !544, file: !36, line: 1385, baseType: !163, size: 32, offset: 5280)
!2651 = !DIDerivedType(tag: DW_TAG_member, name: "s_vfs_rename_mutex", scope: !544, file: !36, line: 1391, baseType: !815, size: 160, offset: 5312)
!2652 = !DIDerivedType(tag: DW_TAG_member, name: "s_subtype", scope: !544, file: !36, line: 1397, baseType: !254, size: 32, offset: 5472)
!2653 = !DIDerivedType(tag: DW_TAG_member, name: "s_d_op", scope: !544, file: !36, line: 1399, baseType: !2654, size: 32, offset: 5504)
!2654 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2655, size: 32)
!2655 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2656)
!2656 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dentry_operations", file: !308, line: 136, size: 512, align: 512, elements: !2657)
!2657 = !{!2658, !2662, !2663, !2670, !2676, !2680, !2684, !2688, !2689, !2693, !2697, !2702, !2706}
!2658 = !DIDerivedType(tag: DW_TAG_member, name: "d_revalidate", scope: !2656, file: !308, line: 137, baseType: !2659, size: 32)
!2659 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2660, size: 32)
!2660 = !DISubroutineType(types: !2661)
!2661 = !{!198, !310, !7}
!2662 = !DIDerivedType(tag: DW_TAG_member, name: "d_weak_revalidate", scope: !2656, file: !308, line: 138, baseType: !2659, size: 32, offset: 32)
!2663 = !DIDerivedType(tag: DW_TAG_member, name: "d_hash", scope: !2656, file: !308, line: 139, baseType: !2664, size: 32, offset: 64)
!2664 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2665, size: 32)
!2665 = !DISubroutineType(types: !2666)
!2666 = !{!198, !2667, !2669}
!2667 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2668, size: 32)
!2668 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !311)
!2669 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !330, size: 32)
!2670 = !DIDerivedType(tag: DW_TAG_member, name: "d_compare", scope: !2656, file: !308, line: 140, baseType: !2671, size: 32, offset: 96)
!2671 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2672, size: 32)
!2672 = !DISubroutineType(types: !2673)
!2673 = !{!198, !2667, !7, !157, !2674}
!2674 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2675, size: 32)
!2675 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !330)
!2676 = !DIDerivedType(tag: DW_TAG_member, name: "d_delete", scope: !2656, file: !308, line: 142, baseType: !2677, size: 32, offset: 128)
!2677 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2678, size: 32)
!2678 = !DISubroutineType(types: !2679)
!2679 = !{!198, !2667}
!2680 = !DIDerivedType(tag: DW_TAG_member, name: "d_init", scope: !2656, file: !308, line: 143, baseType: !2681, size: 32, offset: 160)
!2681 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2682, size: 32)
!2682 = !DISubroutineType(types: !2683)
!2683 = !{!198, !310}
!2684 = !DIDerivedType(tag: DW_TAG_member, name: "d_release", scope: !2656, file: !308, line: 144, baseType: !2685, size: 32, offset: 192)
!2685 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2686, size: 32)
!2686 = !DISubroutineType(types: !2687)
!2687 = !{null, !310}
!2688 = !DIDerivedType(tag: DW_TAG_member, name: "d_prune", scope: !2656, file: !308, line: 145, baseType: !2685, size: 32, offset: 224)
!2689 = !DIDerivedType(tag: DW_TAG_member, name: "d_iput", scope: !2656, file: !308, line: 146, baseType: !2690, size: 32, offset: 256)
!2690 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2691, size: 32)
!2691 = !DISubroutineType(types: !2692)
!2692 = !{null, !310, !348}
!2693 = !DIDerivedType(tag: DW_TAG_member, name: "d_dname", scope: !2656, file: !308, line: 147, baseType: !2694, size: 32, offset: 288)
!2694 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2695, size: 32)
!2695 = !DISubroutineType(types: !2696)
!2696 = !{!254, !310, !254, !198}
!2697 = !DIDerivedType(tag: DW_TAG_member, name: "d_automount", scope: !2656, file: !308, line: 148, baseType: !2698, size: 32, offset: 320)
!2698 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2699, size: 32)
!2699 = !DISubroutineType(types: !2700)
!2700 = !{!306, !2701}
!2701 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !302, size: 32)
!2702 = !DIDerivedType(tag: DW_TAG_member, name: "d_manage", scope: !2656, file: !308, line: 149, baseType: !2703, size: 32, offset: 352)
!2703 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2704, size: 32)
!2704 = !DISubroutineType(types: !2705)
!2705 = !{!198, !471, !186}
!2706 = !DIDerivedType(tag: DW_TAG_member, name: "d_real", scope: !2656, file: !308, line: 150, baseType: !2707, size: 32, offset: 384)
!2707 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2708, size: 32)
!2708 = !DISubroutineType(types: !2709)
!2709 = !{!310, !310, !2710, !7, !7}
!2710 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2711, size: 32)
!2711 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !349)
!2712 = !DIDerivedType(tag: DW_TAG_member, name: "cleancache_poolid", scope: !544, file: !36, line: 1404, baseType: !198, size: 32, offset: 5536)
!2713 = !DIDerivedType(tag: DW_TAG_member, name: "s_shrink", scope: !544, file: !36, line: 1406, baseType: !2714, size: 256, offset: 5568)
!2714 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "shrinker", file: !1877, line: 57, size: 256, elements: !2715)
!2715 = !{!2716, !2721, !2722, !2723, !2724, !2725, !2726}
!2716 = !DIDerivedType(tag: DW_TAG_member, name: "count_objects", scope: !2714, file: !1877, line: 58, baseType: !2717, size: 32)
!2717 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2718, size: 32)
!2718 = !DISubroutineType(types: !2719)
!2719 = !{!259, !2720, !2372}
!2720 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2714, size: 32)
!2721 = !DIDerivedType(tag: DW_TAG_member, name: "scan_objects", scope: !2714, file: !1877, line: 60, baseType: !2717, size: 32, offset: 32)
!2722 = !DIDerivedType(tag: DW_TAG_member, name: "seeks", scope: !2714, file: !1877, line: 63, baseType: !198, size: 32, offset: 64)
!2723 = !DIDerivedType(tag: DW_TAG_member, name: "batch", scope: !2714, file: !1877, line: 64, baseType: !462, size: 32, offset: 96)
!2724 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2714, file: !1877, line: 65, baseType: !259, size: 32, offset: 128)
!2725 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2714, file: !1877, line: 68, baseType: !547, size: 64, offset: 160)
!2726 = !DIDerivedType(tag: DW_TAG_member, name: "nr_deferred", scope: !2714, file: !1877, line: 70, baseType: !2727, size: 32, offset: 224)
!2727 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !819, size: 32)
!2728 = !DIDerivedType(tag: DW_TAG_member, name: "s_remove_count", scope: !544, file: !36, line: 1409, baseType: !819, size: 32, offset: 5824)
!2729 = !DIDerivedType(tag: DW_TAG_member, name: "s_readonly_remount", scope: !544, file: !36, line: 1412, baseType: !198, size: 32, offset: 5856)
!2730 = !DIDerivedType(tag: DW_TAG_member, name: "s_dio_done_wq", scope: !544, file: !36, line: 1415, baseType: !2731, size: 32, offset: 5888)
!2731 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2732, size: 32)
!2732 = !DICompositeType(tag: DW_TAG_structure_type, name: "workqueue_struct", file: !1984, line: 17, flags: DIFlagFwdDecl)
!2733 = !DIDerivedType(tag: DW_TAG_member, name: "s_pins", scope: !544, file: !36, line: 1416, baseType: !1270, size: 32, offset: 5920)
!2734 = !DIDerivedType(tag: DW_TAG_member, name: "s_user_ns", scope: !544, file: !36, line: 1423, baseType: !1460, size: 32, offset: 5952)
!2735 = !DIDerivedType(tag: DW_TAG_member, name: "s_dentry_lru", scope: !544, file: !36, line: 1429, baseType: !2736, size: 96, align: 512, offset: 6144)
!2736 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_lru", file: !2737, line: 51, size: 96, elements: !2738)
!2737 = !DIFile(filename: "./include/linux/list_lru.h", directory: "/home/swb/ldr-linux")
!2738 = !{!2739, !2757}
!2739 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !2736, file: !2737, line: 52, baseType: !2740, size: 32)
!2740 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2741, size: 32)
!2741 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_lru_node", file: !2737, line: 39, size: 512, align: 512, elements: !2742)
!2742 = !{!2743, !2744, !2749, !2756}
!2743 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !2741, file: !2737, line: 41, baseType: !597, size: 32)
!2744 = !DIDerivedType(tag: DW_TAG_member, name: "lru", scope: !2741, file: !2737, line: 43, baseType: !2745, size: 96, offset: 32)
!2745 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_lru_one", file: !2737, line: 28, size: 96, elements: !2746)
!2746 = !{!2747, !2748}
!2747 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2745, file: !2737, line: 29, baseType: !547, size: 64)
!2748 = !DIDerivedType(tag: DW_TAG_member, name: "nr_items", scope: !2745, file: !2737, line: 31, baseType: !462, size: 32, offset: 64)
!2749 = !DIDerivedType(tag: DW_TAG_member, name: "memcg_lrus", scope: !2741, file: !2737, line: 46, baseType: !2750, size: 32, offset: 128)
!2750 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2751, size: 32)
!2751 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_lru_memcg", file: !2737, line: 34, elements: !2752)
!2752 = !{!2753}
!2753 = !DIDerivedType(tag: DW_TAG_member, name: "lru", scope: !2751, file: !2737, line: 36, baseType: !2754)
!2754 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2755, elements: !1470)
!2755 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2745, size: 32)
!2756 = !DIDerivedType(tag: DW_TAG_member, name: "nr_items", scope: !2741, file: !2737, line: 48, baseType: !462, size: 32, offset: 160)
!2757 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2736, file: !2737, line: 54, baseType: !547, size: 64, offset: 32)
!2758 = !DIDerivedType(tag: DW_TAG_member, name: "s_inode_lru", scope: !544, file: !36, line: 1430, baseType: !2736, size: 96, align: 512, offset: 6656)
!2759 = !DIDerivedType(tag: DW_TAG_member, name: "rcu", scope: !544, file: !36, line: 1431, baseType: !293, size: 64, align: 32, offset: 6752)
!2760 = !DIDerivedType(tag: DW_TAG_member, name: "destroy_work", scope: !544, file: !36, line: 1432, baseType: !1983, size: 128, offset: 6816)
!2761 = !DIDerivedType(tag: DW_TAG_member, name: "s_sync_lock", scope: !544, file: !36, line: 1434, baseType: !815, size: 160, offset: 6944)
!2762 = !DIDerivedType(tag: DW_TAG_member, name: "s_stack_depth", scope: !544, file: !36, line: 1439, baseType: !198, size: 32, offset: 7104)
!2763 = !DIDerivedType(tag: DW_TAG_member, name: "s_inode_list_lock", scope: !544, file: !36, line: 1442, baseType: !597, size: 32, align: 512, offset: 7168)
!2764 = !DIDerivedType(tag: DW_TAG_member, name: "s_inodes", scope: !544, file: !36, line: 1443, baseType: !547, size: 64, offset: 7200)
!2765 = !DIDerivedType(tag: DW_TAG_member, name: "s_inode_wblist_lock", scope: !544, file: !36, line: 1445, baseType: !597, size: 32, offset: 7264)
!2766 = !DIDerivedType(tag: DW_TAG_member, name: "s_inodes_wb", scope: !544, file: !36, line: 1446, baseType: !547, size: 64, offset: 7296)
!2767 = !DIDerivedType(tag: DW_TAG_member, name: "i_mapping", scope: !349, file: !36, line: 586, baseType: !1691, size: 32, offset: 256)
!2768 = !DIDerivedType(tag: DW_TAG_member, name: "i_ino", scope: !349, file: !36, line: 593, baseType: !259, size: 32, offset: 288)
!2769 = !DIDerivedType(tag: DW_TAG_member, scope: !349, file: !36, line: 601, baseType: !2770, size: 32, offset: 320)
!2770 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !349, file: !36, line: 601, size: 32, elements: !2771)
!2771 = !{!2772, !2774}
!2772 = !DIDerivedType(tag: DW_TAG_member, name: "i_nlink", scope: !2770, file: !36, line: 602, baseType: !2773, size: 32)
!2773 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!2774 = !DIDerivedType(tag: DW_TAG_member, name: "__i_nlink", scope: !2770, file: !36, line: 603, baseType: !7, size: 32)
!2775 = !DIDerivedType(tag: DW_TAG_member, name: "i_rdev", scope: !349, file: !36, line: 605, baseType: !432, size: 32, offset: 352)
!2776 = !DIDerivedType(tag: DW_TAG_member, name: "i_size", scope: !349, file: !36, line: 606, baseType: !452, size: 64, offset: 384)
!2777 = !DIDerivedType(tag: DW_TAG_member, name: "i_atime", scope: !349, file: !36, line: 607, baseType: !456, size: 64, offset: 448)
!2778 = !DIDerivedType(tag: DW_TAG_member, name: "i_mtime", scope: !349, file: !36, line: 608, baseType: !456, size: 64, offset: 512)
!2779 = !DIDerivedType(tag: DW_TAG_member, name: "i_ctime", scope: !349, file: !36, line: 609, baseType: !456, size: 64, offset: 576)
!2780 = !DIDerivedType(tag: DW_TAG_member, name: "i_lock", scope: !349, file: !36, line: 610, baseType: !597, size: 32, offset: 640)
!2781 = !DIDerivedType(tag: DW_TAG_member, name: "i_bytes", scope: !349, file: !36, line: 611, baseType: !271, size: 16, offset: 672)
!2782 = !DIDerivedType(tag: DW_TAG_member, name: "i_blkbits", scope: !349, file: !36, line: 612, baseType: !7, size: 32, offset: 704)
!2783 = !DIDerivedType(tag: DW_TAG_member, name: "i_write_hint", scope: !349, file: !36, line: 613, baseType: !35, size: 32, offset: 736)
!2784 = !DIDerivedType(tag: DW_TAG_member, name: "i_blocks", scope: !349, file: !36, line: 614, baseType: !2501, size: 64, offset: 768)
!2785 = !DIDerivedType(tag: DW_TAG_member, name: "i_size_seqcount", scope: !349, file: !36, line: 617, baseType: !315, size: 32, offset: 832)
!2786 = !DIDerivedType(tag: DW_TAG_member, name: "i_state", scope: !349, file: !36, line: 621, baseType: !259, size: 32, offset: 864)
!2787 = !DIDerivedType(tag: DW_TAG_member, name: "i_rwsem", scope: !349, file: !36, line: 622, baseType: !970, size: 192, offset: 896)
!2788 = !DIDerivedType(tag: DW_TAG_member, name: "dirtied_when", scope: !349, file: !36, line: 624, baseType: !259, size: 32, offset: 1088)
!2789 = !DIDerivedType(tag: DW_TAG_member, name: "dirtied_time_when", scope: !349, file: !36, line: 625, baseType: !259, size: 32, offset: 1120)
!2790 = !DIDerivedType(tag: DW_TAG_member, name: "i_hash", scope: !349, file: !36, line: 627, baseType: !1256, size: 64, offset: 1152)
!2791 = !DIDerivedType(tag: DW_TAG_member, name: "i_io_list", scope: !349, file: !36, line: 628, baseType: !547, size: 64, offset: 1216)
!2792 = !DIDerivedType(tag: DW_TAG_member, name: "i_lru", scope: !349, file: !36, line: 637, baseType: !547, size: 64, offset: 1280)
!2793 = !DIDerivedType(tag: DW_TAG_member, name: "i_sb_list", scope: !349, file: !36, line: 638, baseType: !547, size: 64, offset: 1344)
!2794 = !DIDerivedType(tag: DW_TAG_member, name: "i_wb_list", scope: !349, file: !36, line: 639, baseType: !547, size: 64, offset: 1408)
!2795 = !DIDerivedType(tag: DW_TAG_member, scope: !349, file: !36, line: 640, baseType: !2796, size: 64, offset: 1472)
!2796 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !349, file: !36, line: 640, size: 64, elements: !2797)
!2797 = !{!2798, !2799}
!2798 = !DIDerivedType(tag: DW_TAG_member, name: "i_dentry", scope: !2796, file: !36, line: 641, baseType: !1270, size: 32)
!2799 = !DIDerivedType(tag: DW_TAG_member, name: "i_rcu", scope: !2796, file: !36, line: 642, baseType: !293, size: 64, align: 32)
!2800 = !DIDerivedType(tag: DW_TAG_member, name: "i_version", scope: !349, file: !36, line: 644, baseType: !341, size: 64, offset: 1536)
!2801 = !DIDerivedType(tag: DW_TAG_member, name: "i_count", scope: !349, file: !36, line: 645, baseType: !722, size: 32, offset: 1600)
!2802 = !DIDerivedType(tag: DW_TAG_member, name: "i_dio_count", scope: !349, file: !36, line: 646, baseType: !722, size: 32, offset: 1632)
!2803 = !DIDerivedType(tag: DW_TAG_member, name: "i_writecount", scope: !349, file: !36, line: 647, baseType: !722, size: 32, offset: 1664)
!2804 = !DIDerivedType(tag: DW_TAG_member, name: "i_fop", scope: !349, file: !36, line: 651, baseType: !2805, size: 32, offset: 1696)
!2805 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2806, size: 32)
!2806 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2807)
!2807 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_operations", file: !36, line: 1695, size: 960, elements: !2808)
!2808 = !{!2809, !2810, !2814, !2818, !2822, !2823, !2824, !2838, !2839, !2845, !2849, !2850, !2854, !2858, !2863, !2864, !2868, !2872, !2978, !2982, !2983, !2987, !2988, !2992, !2996, !3001, !3005, !3009, !3013, !3017}
!2809 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !2807, file: !36, line: 1696, baseType: !571, size: 32)
!2810 = !DIDerivedType(tag: DW_TAG_member, name: "llseek", scope: !2807, file: !36, line: 1697, baseType: !2811, size: 32, offset: 32)
!2811 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2812, size: 32)
!2812 = !DISubroutineType(types: !2813)
!2813 = !{!452, !280, !452, !198}
!2814 = !DIDerivedType(tag: DW_TAG_member, name: "read", scope: !2807, file: !36, line: 1698, baseType: !2815, size: 32, offset: 64)
!2815 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2816, size: 32)
!2816 = !DISubroutineType(types: !2817)
!2817 = !{!278, !280, !254, !200, !837}
!2818 = !DIDerivedType(tag: DW_TAG_member, name: "write", scope: !2807, file: !36, line: 1699, baseType: !2819, size: 32, offset: 96)
!2819 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2820, size: 32)
!2820 = !DISubroutineType(types: !2821)
!2821 = !{!278, !280, !157, !200, !837}
!2822 = !DIDerivedType(tag: DW_TAG_member, name: "read_iter", scope: !2807, file: !36, line: 1700, baseType: !1758, size: 32, offset: 128)
!2823 = !DIDerivedType(tag: DW_TAG_member, name: "write_iter", scope: !2807, file: !36, line: 1701, baseType: !1758, size: 32, offset: 160)
!2824 = !DIDerivedType(tag: DW_TAG_member, name: "iterate", scope: !2807, file: !36, line: 1702, baseType: !2825, size: 32, offset: 192)
!2825 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2826, size: 32)
!2826 = !DISubroutineType(types: !2827)
!2827 = !{!198, !280, !2828}
!2828 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2829, size: 32)
!2829 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dir_context", file: !36, line: 1660, size: 128, elements: !2830)
!2830 = !{!2831, !2837}
!2831 = !DIDerivedType(tag: DW_TAG_member, name: "actor", scope: !2829, file: !36, line: 1661, baseType: !2832, size: 32)
!2832 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2833)
!2833 = !DIDerivedType(tag: DW_TAG_typedef, name: "filldir_t", file: !36, line: 1657, baseType: !2834)
!2834 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2835, size: 32)
!2835 = !DISubroutineType(types: !2836)
!2836 = !{!198, !2828, !157, !198, !452, !341, !7}
!2837 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2829, file: !36, line: 1662, baseType: !452, size: 64, offset: 64)
!2838 = !DIDerivedType(tag: DW_TAG_member, name: "iterate_shared", scope: !2807, file: !36, line: 1703, baseType: !2825, size: 32, offset: 224)
!2839 = !DIDerivedType(tag: DW_TAG_member, name: "poll", scope: !2807, file: !36, line: 1704, baseType: !2840, size: 32, offset: 256)
!2840 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2841, size: 32)
!2841 = !DISubroutineType(types: !2842)
!2842 = !{!7, !280, !2843}
!2843 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2844, size: 32)
!2844 = !DICompositeType(tag: DW_TAG_structure_type, name: "poll_table_struct", file: !36, line: 51, flags: DIFlagFwdDecl)
!2845 = !DIDerivedType(tag: DW_TAG_member, name: "unlocked_ioctl", scope: !2807, file: !36, line: 1705, baseType: !2846, size: 32, offset: 288)
!2846 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2847, size: 32)
!2847 = !DISubroutineType(types: !2848)
!2848 = !{!462, !280, !7, !259}
!2849 = !DIDerivedType(tag: DW_TAG_member, name: "compat_ioctl", scope: !2807, file: !36, line: 1706, baseType: !2846, size: 32, offset: 320)
!2850 = !DIDerivedType(tag: DW_TAG_member, name: "mmap", scope: !2807, file: !36, line: 1707, baseType: !2851, size: 32, offset: 352)
!2851 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2852, size: 32)
!2852 = !DISubroutineType(types: !2853)
!2853 = !{!198, !280, !933}
!2854 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !2807, file: !36, line: 1708, baseType: !2855, size: 32, offset: 384)
!2855 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2856, size: 32)
!2856 = !DISubroutineType(types: !2857)
!2857 = !{!198, !348, !280}
!2858 = !DIDerivedType(tag: DW_TAG_member, name: "flush", scope: !2807, file: !36, line: 1709, baseType: !2859, size: 32, offset: 416)
!2859 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2860, size: 32)
!2860 = !DISubroutineType(types: !2861)
!2861 = !{!198, !280, !2862}
!2862 = !DIDerivedType(tag: DW_TAG_typedef, name: "fl_owner_t", file: !36, line: 943, baseType: !199)
!2863 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !2807, file: !36, line: 1710, baseType: !2855, size: 32, offset: 448)
!2864 = !DIDerivedType(tag: DW_TAG_member, name: "fsync", scope: !2807, file: !36, line: 1711, baseType: !2865, size: 32, offset: 480)
!2865 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2866, size: 32)
!2866 = !DISubroutineType(types: !2867)
!2867 = !{!198, !280, !452, !452, !198}
!2868 = !DIDerivedType(tag: DW_TAG_member, name: "fasync", scope: !2807, file: !36, line: 1712, baseType: !2869, size: 32, offset: 512)
!2869 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2870, size: 32)
!2870 = !DISubroutineType(types: !2871)
!2871 = !{!198, !198, !280, !198}
!2872 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !2807, file: !36, line: 1713, baseType: !2873, size: 32, offset: 544)
!2873 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2874, size: 32)
!2874 = !DISubroutineType(types: !2875)
!2875 = !{!198, !280, !198, !2876}
!2876 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2877, size: 32)
!2877 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_lock", file: !36, line: 999, size: 960, elements: !2878)
!2878 = !{!2879, !2880, !2881, !2882, !2883, !2884, !2885, !2886, !2887, !2888, !2889, !2890, !2891, !2892, !2902, !2903, !2904, !2917, !2955}
!2879 = !DIDerivedType(tag: DW_TAG_member, name: "fl_next", scope: !2877, file: !36, line: 1000, baseType: !2876, size: 32)
!2880 = !DIDerivedType(tag: DW_TAG_member, name: "fl_list", scope: !2877, file: !36, line: 1001, baseType: !547, size: 64, offset: 32)
!2881 = !DIDerivedType(tag: DW_TAG_member, name: "fl_link", scope: !2877, file: !36, line: 1002, baseType: !1256, size: 64, offset: 96)
!2882 = !DIDerivedType(tag: DW_TAG_member, name: "fl_block", scope: !2877, file: !36, line: 1003, baseType: !547, size: 64, offset: 160)
!2883 = !DIDerivedType(tag: DW_TAG_member, name: "fl_owner", scope: !2877, file: !36, line: 1004, baseType: !2862, size: 32, offset: 224)
!2884 = !DIDerivedType(tag: DW_TAG_member, name: "fl_flags", scope: !2877, file: !36, line: 1005, baseType: !7, size: 32, offset: 256)
!2885 = !DIDerivedType(tag: DW_TAG_member, name: "fl_type", scope: !2877, file: !36, line: 1006, baseType: !346, size: 8, offset: 288)
!2886 = !DIDerivedType(tag: DW_TAG_member, name: "fl_pid", scope: !2877, file: !36, line: 1007, baseType: !7, size: 32, offset: 320)
!2887 = !DIDerivedType(tag: DW_TAG_member, name: "fl_link_cpu", scope: !2877, file: !36, line: 1008, baseType: !198, size: 32, offset: 352)
!2888 = !DIDerivedType(tag: DW_TAG_member, name: "fl_wait", scope: !2877, file: !36, line: 1009, baseType: !873, size: 96, offset: 384)
!2889 = !DIDerivedType(tag: DW_TAG_member, name: "fl_file", scope: !2877, file: !36, line: 1010, baseType: !280, size: 32, offset: 480)
!2890 = !DIDerivedType(tag: DW_TAG_member, name: "fl_start", scope: !2877, file: !36, line: 1011, baseType: !452, size: 64, offset: 512)
!2891 = !DIDerivedType(tag: DW_TAG_member, name: "fl_end", scope: !2877, file: !36, line: 1012, baseType: !452, size: 64, offset: 576)
!2892 = !DIDerivedType(tag: DW_TAG_member, name: "fl_fasync", scope: !2877, file: !36, line: 1014, baseType: !2893, size: 32, offset: 640)
!2893 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2894, size: 32)
!2894 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fasync_struct", file: !36, line: 1249, size: 224, elements: !2895)
!2895 = !{!2896, !2897, !2898, !2899, !2900, !2901}
!2896 = !DIDerivedType(tag: DW_TAG_member, name: "fa_lock", scope: !2894, file: !36, line: 1250, baseType: !597, size: 32)
!2897 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !2894, file: !36, line: 1251, baseType: !198, size: 32, offset: 32)
!2898 = !DIDerivedType(tag: DW_TAG_member, name: "fa_fd", scope: !2894, file: !36, line: 1252, baseType: !198, size: 32, offset: 64)
!2899 = !DIDerivedType(tag: DW_TAG_member, name: "fa_next", scope: !2894, file: !36, line: 1253, baseType: !2893, size: 32, offset: 96)
!2900 = !DIDerivedType(tag: DW_TAG_member, name: "fa_file", scope: !2894, file: !36, line: 1254, baseType: !280, size: 32, offset: 128)
!2901 = !DIDerivedType(tag: DW_TAG_member, name: "fa_rcu", scope: !2894, file: !36, line: 1255, baseType: !293, size: 64, align: 32, offset: 160)
!2902 = !DIDerivedType(tag: DW_TAG_member, name: "fl_break_time", scope: !2877, file: !36, line: 1016, baseType: !259, size: 32, offset: 672)
!2903 = !DIDerivedType(tag: DW_TAG_member, name: "fl_downgrade_time", scope: !2877, file: !36, line: 1017, baseType: !259, size: 32, offset: 704)
!2904 = !DIDerivedType(tag: DW_TAG_member, name: "fl_ops", scope: !2877, file: !36, line: 1019, baseType: !2905, size: 32, offset: 736)
!2905 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2906, size: 32)
!2906 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2907)
!2907 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_lock_operations", file: !36, line: 947, size: 64, elements: !2908)
!2908 = !{!2909, !2913}
!2909 = !DIDerivedType(tag: DW_TAG_member, name: "fl_copy_lock", scope: !2907, file: !36, line: 948, baseType: !2910, size: 32)
!2910 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2911, size: 32)
!2911 = !DISubroutineType(types: !2912)
!2912 = !{null, !2876, !2876}
!2913 = !DIDerivedType(tag: DW_TAG_member, name: "fl_release_private", scope: !2907, file: !36, line: 949, baseType: !2914, size: 32, offset: 32)
!2914 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2915, size: 32)
!2915 = !DISubroutineType(types: !2916)
!2916 = !{null, !2876}
!2917 = !DIDerivedType(tag: DW_TAG_member, name: "fl_lmops", scope: !2877, file: !36, line: 1020, baseType: !2918, size: 32, offset: 768)
!2918 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2919, size: 32)
!2919 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2920)
!2920 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "lock_manager_operations", file: !36, line: 952, size: 288, elements: !2921)
!2921 = !{!2922, !2926, !2930, !2934, !2938, !2939, !2943, !2947, !2951}
!2922 = !DIDerivedType(tag: DW_TAG_member, name: "lm_compare_owner", scope: !2920, file: !36, line: 953, baseType: !2923, size: 32)
!2923 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2924, size: 32)
!2924 = !DISubroutineType(types: !2925)
!2925 = !{!198, !2876, !2876}
!2926 = !DIDerivedType(tag: DW_TAG_member, name: "lm_owner_key", scope: !2920, file: !36, line: 954, baseType: !2927, size: 32, offset: 32)
!2927 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2928, size: 32)
!2928 = !DISubroutineType(types: !2929)
!2929 = !{!259, !2876}
!2930 = !DIDerivedType(tag: DW_TAG_member, name: "lm_get_owner", scope: !2920, file: !36, line: 955, baseType: !2931, size: 32, offset: 64)
!2931 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2932, size: 32)
!2932 = !DISubroutineType(types: !2933)
!2933 = !{!2862, !2862}
!2934 = !DIDerivedType(tag: DW_TAG_member, name: "lm_put_owner", scope: !2920, file: !36, line: 956, baseType: !2935, size: 32, offset: 96)
!2935 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2936, size: 32)
!2936 = !DISubroutineType(types: !2937)
!2937 = !{null, !2862}
!2938 = !DIDerivedType(tag: DW_TAG_member, name: "lm_notify", scope: !2920, file: !36, line: 957, baseType: !2914, size: 32, offset: 128)
!2939 = !DIDerivedType(tag: DW_TAG_member, name: "lm_grant", scope: !2920, file: !36, line: 958, baseType: !2940, size: 32, offset: 160)
!2940 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2941, size: 32)
!2941 = !DISubroutineType(types: !2942)
!2942 = !{!198, !2876, !198}
!2943 = !DIDerivedType(tag: DW_TAG_member, name: "lm_break", scope: !2920, file: !36, line: 959, baseType: !2944, size: 32, offset: 192)
!2944 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2945, size: 32)
!2945 = !DISubroutineType(types: !2946)
!2946 = !{!186, !2876}
!2947 = !DIDerivedType(tag: DW_TAG_member, name: "lm_change", scope: !2920, file: !36, line: 960, baseType: !2948, size: 32, offset: 224)
!2948 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2949, size: 32)
!2949 = !DISubroutineType(types: !2950)
!2950 = !{!198, !2876, !198, !550}
!2951 = !DIDerivedType(tag: DW_TAG_member, name: "lm_setup", scope: !2920, file: !36, line: 961, baseType: !2952, size: 32, offset: 256)
!2952 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2953, size: 32)
!2953 = !DISubroutineType(types: !2954)
!2954 = !{null, !2876, !1735}
!2955 = !DIDerivedType(tag: DW_TAG_member, name: "fl_u", scope: !2877, file: !36, line: 1028, baseType: !2956, size: 128, offset: 800)
!2956 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !2877, file: !36, line: 1021, size: 128, elements: !2957)
!2957 = !{!2958, !2967, !2973}
!2958 = !DIDerivedType(tag: DW_TAG_member, name: "nfs_fl", scope: !2956, file: !36, line: 1022, baseType: !2959, size: 128)
!2959 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "nfs_lock_info", file: !2960, line: 10, size: 128, elements: !2961)
!2960 = !DIFile(filename: "./include/linux/nfs_fs_i.h", directory: "/home/swb/ldr-linux")
!2961 = !{!2962, !2963, !2966}
!2962 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !2959, file: !2960, line: 11, baseType: !163, size: 32)
!2963 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !2959, file: !2960, line: 12, baseType: !2964, size: 32, offset: 32)
!2964 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2965, size: 32)
!2965 = !DICompositeType(tag: DW_TAG_structure_type, name: "nlm_lockowner", file: !2960, line: 5, flags: DIFlagFwdDecl)
!2966 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2959, file: !2960, line: 13, baseType: !547, size: 64, offset: 64)
!2967 = !DIDerivedType(tag: DW_TAG_member, name: "nfs4_fl", scope: !2956, file: !36, line: 1023, baseType: !2968, size: 32)
!2968 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "nfs4_lock_info", file: !2960, line: 17, size: 32, elements: !2969)
!2969 = !{!2970}
!2970 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !2968, file: !2960, line: 18, baseType: !2971, size: 32)
!2971 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2972, size: 32)
!2972 = !DICompositeType(tag: DW_TAG_structure_type, name: "nfs4_lock_state", file: !2960, line: 16, flags: DIFlagFwdDecl)
!2973 = !DIDerivedType(tag: DW_TAG_member, name: "afs", scope: !2956, file: !36, line: 1027, baseType: !2974, size: 96)
!2974 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !2956, file: !36, line: 1024, size: 96, elements: !2975)
!2975 = !{!2976, !2977}
!2976 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !2974, file: !36, line: 1025, baseType: !547, size: 64)
!2977 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !2974, file: !36, line: 1026, baseType: !198, size: 32, offset: 64)
!2978 = !DIDerivedType(tag: DW_TAG_member, name: "sendpage", scope: !2807, file: !36, line: 1714, baseType: !2979, size: 32, offset: 576)
!2979 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2980, size: 32)
!2980 = !DISubroutineType(types: !2981)
!2981 = !{!278, !280, !1683, !198, !200, !837, !198}
!2982 = !DIDerivedType(tag: DW_TAG_member, name: "get_unmapped_area", scope: !2807, file: !36, line: 1715, baseType: !951, size: 32, offset: 608)
!2983 = !DIDerivedType(tag: DW_TAG_member, name: "check_flags", scope: !2807, file: !36, line: 1716, baseType: !2984, size: 32, offset: 640)
!2984 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2985, size: 32)
!2985 = !DISubroutineType(types: !2986)
!2986 = !{!198, !198}
!2987 = !DIDerivedType(tag: DW_TAG_member, name: "flock", scope: !2807, file: !36, line: 1717, baseType: !2873, size: 32, offset: 672)
!2988 = !DIDerivedType(tag: DW_TAG_member, name: "splice_write", scope: !2807, file: !36, line: 1718, baseType: !2989, size: 32, offset: 704)
!2989 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2990, size: 32)
!2990 = !DISubroutineType(types: !2991)
!2991 = !{!278, !1677, !280, !837, !200, !7}
!2992 = !DIDerivedType(tag: DW_TAG_member, name: "splice_read", scope: !2807, file: !36, line: 1719, baseType: !2993, size: 32, offset: 736)
!2993 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2994, size: 32)
!2994 = !DISubroutineType(types: !2995)
!2995 = !{!278, !280, !837, !1677, !200, !7}
!2996 = !DIDerivedType(tag: DW_TAG_member, name: "setlease", scope: !2807, file: !36, line: 1720, baseType: !2997, size: 32, offset: 768)
!2997 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2998, size: 32)
!2998 = !DISubroutineType(types: !2999)
!2999 = !{!198, !280, !462, !3000, !1735}
!3000 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2876, size: 32)
!3001 = !DIDerivedType(tag: DW_TAG_member, name: "fallocate", scope: !2807, file: !36, line: 1721, baseType: !3002, size: 32, offset: 800)
!3002 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3003, size: 32)
!3003 = !DISubroutineType(types: !3004)
!3004 = !{!462, !280, !198, !452, !452}
!3005 = !DIDerivedType(tag: DW_TAG_member, name: "show_fdinfo", scope: !2807, file: !36, line: 1723, baseType: !3006, size: 32, offset: 832)
!3006 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3007, size: 32)
!3007 = !DISubroutineType(types: !3008)
!3008 = !{null, !802, !280}
!3009 = !DIDerivedType(tag: DW_TAG_member, name: "copy_file_range", scope: !2807, file: !36, line: 1727, baseType: !3010, size: 32, offset: 864)
!3010 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3011, size: 32)
!3011 = !DISubroutineType(types: !3012)
!3012 = !{!278, !280, !452, !280, !452, !200, !7}
!3013 = !DIDerivedType(tag: DW_TAG_member, name: "clone_file_range", scope: !2807, file: !36, line: 1729, baseType: !3014, size: 32, offset: 896)
!3014 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3015, size: 32)
!3015 = !DISubroutineType(types: !3016)
!3016 = !{!198, !280, !452, !280, !452, !341}
!3017 = !DIDerivedType(tag: DW_TAG_member, name: "dedupe_file_range", scope: !2807, file: !36, line: 1731, baseType: !3018, size: 32, offset: 928)
!3018 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3019, size: 32)
!3019 = !DISubroutineType(types: !3020)
!3020 = !{!278, !280, !341, !341, !280, !341}
!3021 = !DIDerivedType(tag: DW_TAG_member, name: "i_flctx", scope: !349, file: !36, line: 652, baseType: !3022, size: 32, offset: 1728)
!3022 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3023, size: 32)
!3023 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_lock_context", file: !36, line: 1031, size: 224, elements: !3024)
!3024 = !{!3025, !3026, !3027, !3028}
!3025 = !DIDerivedType(tag: DW_TAG_member, name: "flc_lock", scope: !3023, file: !36, line: 1032, baseType: !597, size: 32)
!3026 = !DIDerivedType(tag: DW_TAG_member, name: "flc_flock", scope: !3023, file: !36, line: 1033, baseType: !547, size: 64, offset: 32)
!3027 = !DIDerivedType(tag: DW_TAG_member, name: "flc_posix", scope: !3023, file: !36, line: 1034, baseType: !547, size: 64, offset: 96)
!3028 = !DIDerivedType(tag: DW_TAG_member, name: "flc_lease", scope: !3023, file: !36, line: 1035, baseType: !547, size: 64, offset: 160)
!3029 = !DIDerivedType(tag: DW_TAG_member, name: "i_data", scope: !349, file: !36, line: 653, baseType: !1692, size: 768, align: 32, offset: 1760)
!3030 = !DIDerivedType(tag: DW_TAG_member, name: "i_devices", scope: !349, file: !36, line: 654, baseType: !547, size: 64, offset: 2528)
!3031 = !DIDerivedType(tag: DW_TAG_member, scope: !349, file: !36, line: 655, baseType: !3032, size: 32, offset: 2592)
!3032 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !349, file: !36, line: 655, size: 32, elements: !3033)
!3033 = !{!3034, !3035, !3036, !3039, !3040}
!3034 = !DIDerivedType(tag: DW_TAG_member, name: "i_pipe", scope: !3032, file: !36, line: 656, baseType: !1677, size: 32)
!3035 = !DIDerivedType(tag: DW_TAG_member, name: "i_bdev", scope: !3032, file: !36, line: 657, baseType: !2530, size: 32)
!3036 = !DIDerivedType(tag: DW_TAG_member, name: "i_cdev", scope: !3032, file: !36, line: 658, baseType: !3037, size: 32)
!3037 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3038, size: 32)
!3038 = !DICompositeType(tag: DW_TAG_structure_type, name: "cdev", file: !36, line: 658, flags: DIFlagFwdDecl)
!3039 = !DIDerivedType(tag: DW_TAG_member, name: "i_link", scope: !3032, file: !36, line: 659, baseType: !254, size: 32)
!3040 = !DIDerivedType(tag: DW_TAG_member, name: "i_dir_seq", scope: !3032, file: !36, line: 660, baseType: !7, size: 32)
!3041 = !DIDerivedType(tag: DW_TAG_member, name: "i_generation", scope: !349, file: !36, line: 663, baseType: !434, size: 32, offset: 2624)
!3042 = !DIDerivedType(tag: DW_TAG_member, name: "i_fsnotify_mask", scope: !349, file: !36, line: 666, baseType: !434, size: 32, offset: 2656)
!3043 = !DIDerivedType(tag: DW_TAG_member, name: "i_fsnotify_marks", scope: !349, file: !36, line: 667, baseType: !3044, size: 32, offset: 2688)
!3044 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3045, size: 32)
!3045 = !DICompositeType(tag: DW_TAG_structure_type, name: "fsnotify_mark_connector", file: !36, line: 565, flags: DIFlagFwdDecl)
!3046 = !DIDerivedType(tag: DW_TAG_member, name: "i_private", scope: !349, file: !36, line: 674, baseType: !199, size: 32, offset: 2720)
!3047 = !DIDerivedType(tag: DW_TAG_member, name: "d_iname", scope: !311, file: !308, line: 99, baseType: !3048, size: 288, offset: 352)
!3048 = !DICompositeType(tag: DW_TAG_array_type, baseType: !346, size: 288, elements: !3049)
!3049 = !{!3050}
!3050 = !DISubrange(count: 36)
!3051 = !DIDerivedType(tag: DW_TAG_member, name: "d_lockref", scope: !311, file: !308, line: 102, baseType: !3052, size: 64, offset: 640)
!3052 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "lockref", file: !3053, line: 25, size: 64, elements: !3054)
!3053 = !DIFile(filename: "./include/linux/lockref.h", directory: "/home/swb/ldr-linux")
!3054 = !{!3055}
!3055 = !DIDerivedType(tag: DW_TAG_member, scope: !3052, file: !3053, line: 26, baseType: !3056, size: 64)
!3056 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !3052, file: !3053, line: 26, size: 64, elements: !3057)
!3057 = !{!3058, !3059}
!3058 = !DIDerivedType(tag: DW_TAG_member, name: "lock_count", scope: !3056, file: !3053, line: 28, baseType: !515, size: 64, align: 64)
!3059 = !DIDerivedType(tag: DW_TAG_member, scope: !3056, file: !3053, line: 30, baseType: !3060, size: 64)
!3060 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !3056, file: !3053, line: 30, size: 64, elements: !3061)
!3061 = !{!3062, !3063}
!3062 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3060, file: !3053, line: 31, baseType: !597, size: 32)
!3063 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !3060, file: !3053, line: 32, baseType: !198, size: 32, offset: 32)
!3064 = !DIDerivedType(tag: DW_TAG_member, name: "d_op", scope: !311, file: !308, line: 103, baseType: !2654, size: 32, offset: 704)
!3065 = !DIDerivedType(tag: DW_TAG_member, name: "d_sb", scope: !311, file: !308, line: 104, baseType: !543, size: 32, offset: 736)
!3066 = !DIDerivedType(tag: DW_TAG_member, name: "d_time", scope: !311, file: !308, line: 105, baseType: !259, size: 32, offset: 768)
!3067 = !DIDerivedType(tag: DW_TAG_member, name: "d_fsdata", scope: !311, file: !308, line: 106, baseType: !199, size: 32, offset: 800)
!3068 = !DIDerivedType(tag: DW_TAG_member, scope: !311, file: !308, line: 108, baseType: !3069, size: 64, offset: 832)
!3069 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !311, file: !308, line: 108, size: 64, elements: !3070)
!3070 = !{!3071, !3072}
!3071 = !DIDerivedType(tag: DW_TAG_member, name: "d_lru", scope: !3069, file: !308, line: 109, baseType: !547, size: 64)
!3072 = !DIDerivedType(tag: DW_TAG_member, name: "d_wait", scope: !3069, file: !308, line: 110, baseType: !3073, size: 32)
!3073 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !873, size: 32)
!3074 = !DIDerivedType(tag: DW_TAG_member, name: "d_child", scope: !311, file: !308, line: 112, baseType: !547, size: 64, offset: 896)
!3075 = !DIDerivedType(tag: DW_TAG_member, name: "d_subdirs", scope: !311, file: !308, line: 113, baseType: !547, size: 64, offset: 960)
!3076 = !DIDerivedType(tag: DW_TAG_member, name: "d_u", scope: !311, file: !308, line: 121, baseType: !3077, size: 64, offset: 1024)
!3077 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !311, file: !308, line: 117, size: 64, elements: !3078)
!3078 = !{!3079, !3080, !3081}
!3079 = !DIDerivedType(tag: DW_TAG_member, name: "d_alias", scope: !3077, file: !308, line: 118, baseType: !1256, size: 64)
!3080 = !DIDerivedType(tag: DW_TAG_member, name: "d_in_lookup_hash", scope: !3077, file: !308, line: 119, baseType: !321, size: 64)
!3081 = !DIDerivedType(tag: DW_TAG_member, name: "d_rcu", scope: !3077, file: !308, line: 120, baseType: !293, size: 64, align: 32)
!3082 = !DIDerivedType(tag: DW_TAG_member, name: "f_inode", scope: !281, file: !36, line: 860, baseType: !348, size: 32, offset: 128)
!3083 = !DIDerivedType(tag: DW_TAG_member, name: "f_op", scope: !281, file: !36, line: 861, baseType: !2805, size: 32, offset: 160)
!3084 = !DIDerivedType(tag: DW_TAG_member, name: "f_lock", scope: !281, file: !36, line: 867, baseType: !597, size: 32, offset: 192)
!3085 = !DIDerivedType(tag: DW_TAG_member, name: "f_write_hint", scope: !281, file: !36, line: 868, baseType: !35, size: 32, offset: 224)
!3086 = !DIDerivedType(tag: DW_TAG_member, name: "f_count", scope: !281, file: !36, line: 869, baseType: !819, size: 32, offset: 256)
!3087 = !DIDerivedType(tag: DW_TAG_member, name: "f_flags", scope: !281, file: !36, line: 870, baseType: !7, size: 32, offset: 288)
!3088 = !DIDerivedType(tag: DW_TAG_member, name: "f_mode", scope: !281, file: !36, line: 871, baseType: !2649, size: 32, offset: 320)
!3089 = !DIDerivedType(tag: DW_TAG_member, name: "f_pos_lock", scope: !281, file: !36, line: 872, baseType: !815, size: 160, offset: 352)
!3090 = !DIDerivedType(tag: DW_TAG_member, name: "f_pos", scope: !281, file: !36, line: 873, baseType: !452, size: 64, offset: 512)
!3091 = !DIDerivedType(tag: DW_TAG_member, name: "f_owner", scope: !281, file: !36, line: 874, baseType: !3092, size: 192, offset: 576)
!3092 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "fown_struct", file: !36, line: 823, size: 192, elements: !3093)
!3093 = !{!3094, !3104, !3105, !3106, !3107, !3108}
!3094 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3092, file: !36, line: 824, baseType: !3095, size: 32)
!3095 = !DIDerivedType(tag: DW_TAG_typedef, name: "rwlock_t", file: !3096, line: 23, baseType: !3097)
!3096 = !DIFile(filename: "./include/linux/rwlock_types.h", directory: "/home/swb/ldr-linux")
!3097 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !3096, line: 11, size: 32, elements: !3098)
!3098 = !{!3099}
!3099 = !DIDerivedType(tag: DW_TAG_member, name: "raw_lock", scope: !3097, file: !3096, line: 12, baseType: !3100, size: 32)
!3100 = !DIDerivedType(tag: DW_TAG_typedef, name: "arch_rwlock_t", file: !609, line: 30, baseType: !3101)
!3101 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !609, line: 28, size: 32, elements: !3102)
!3102 = !{!3103}
!3103 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3101, file: !609, line: 29, baseType: !163, size: 32)
!3104 = !DIDerivedType(tag: DW_TAG_member, name: "pid", scope: !3092, file: !36, line: 825, baseType: !1263, size: 32, offset: 32)
!3105 = !DIDerivedType(tag: DW_TAG_member, name: "pid_type", scope: !3092, file: !36, line: 826, baseType: !57, size: 32, offset: 64)
!3106 = !DIDerivedType(tag: DW_TAG_member, name: "uid", scope: !3092, file: !36, line: 827, baseType: !354, size: 32, offset: 96)
!3107 = !DIDerivedType(tag: DW_TAG_member, name: "euid", scope: !3092, file: !36, line: 827, baseType: !354, size: 32, offset: 128)
!3108 = !DIDerivedType(tag: DW_TAG_member, name: "signum", scope: !3092, file: !36, line: 828, baseType: !198, size: 32, offset: 160)
!3109 = !DIDerivedType(tag: DW_TAG_member, name: "f_cred", scope: !281, file: !36, line: 875, baseType: !1318, size: 32, offset: 768)
!3110 = !DIDerivedType(tag: DW_TAG_member, name: "f_ra", scope: !281, file: !36, line: 876, baseType: !3111, size: 256, offset: 832)
!3111 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "file_ra_state", file: !36, line: 834, size: 256, elements: !3112)
!3112 = !{!3113, !3114, !3115, !3116, !3117, !3118}
!3113 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !3111, file: !36, line: 835, baseType: !259, size: 32)
!3114 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !3111, file: !36, line: 836, baseType: !7, size: 32, offset: 32)
!3115 = !DIDerivedType(tag: DW_TAG_member, name: "async_size", scope: !3111, file: !36, line: 837, baseType: !7, size: 32, offset: 64)
!3116 = !DIDerivedType(tag: DW_TAG_member, name: "ra_pages", scope: !3111, file: !36, line: 840, baseType: !7, size: 32, offset: 96)
!3117 = !DIDerivedType(tag: DW_TAG_member, name: "mmap_miss", scope: !3111, file: !36, line: 841, baseType: !7, size: 32, offset: 128)
!3118 = !DIDerivedType(tag: DW_TAG_member, name: "prev_pos", scope: !3111, file: !36, line: 842, baseType: !452, size: 64, offset: 192)
!3119 = !DIDerivedType(tag: DW_TAG_member, name: "f_version", scope: !281, file: !36, line: 878, baseType: !341, size: 64, offset: 1088)
!3120 = !DIDerivedType(tag: DW_TAG_member, name: "private_data", scope: !281, file: !36, line: 883, baseType: !199, size: 32, offset: 1152)
!3121 = !DIDerivedType(tag: DW_TAG_member, name: "f_ep_links", scope: !281, file: !36, line: 887, baseType: !547, size: 64, offset: 1184)
!3122 = !DIDerivedType(tag: DW_TAG_member, name: "f_tfile_llink", scope: !281, file: !36, line: 888, baseType: !547, size: 64, offset: 1248)
!3123 = !DIDerivedType(tag: DW_TAG_member, name: "f_mapping", scope: !281, file: !36, line: 890, baseType: !1691, size: 32, offset: 1312)
!3124 = !DIDerivedType(tag: DW_TAG_member, name: "f_wb_err", scope: !281, file: !36, line: 891, baseType: !1817, size: 32, offset: 1344)
!3125 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !262, size: 32)
!3126 = !DIDerivedType(tag: DW_TAG_member, name: "write", scope: !262, file: !263, line: 168, baseType: !275, size: 32, offset: 160)
!3127 = !DIDerivedType(tag: DW_TAG_member, name: "mmap", scope: !262, file: !263, line: 170, baseType: !3128, size: 32, offset: 192)
!3128 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3129, size: 32)
!3129 = !DISubroutineType(types: !3130)
!3130 = !{!198, !280, !590, !3125, !933}
!3131 = !DIDerivedType(tag: DW_TAG_member, name: "deadprops", scope: !153, file: !154, line: 57, baseType: !250, size: 32, offset: 224)
!3132 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !153, file: !154, line: 58, baseType: !152, size: 32, offset: 256)
!3133 = !DIDerivedType(tag: DW_TAG_member, name: "child", scope: !153, file: !154, line: 59, baseType: !152, size: 32, offset: 288)
!3134 = !DIDerivedType(tag: DW_TAG_member, name: "sibling", scope: !153, file: !154, line: 60, baseType: !152, size: 32, offset: 320)
!3135 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !153, file: !154, line: 61, baseType: !584, size: 288, offset: 352)
!3136 = !DIDerivedType(tag: DW_TAG_member, name: "_flags", scope: !153, file: !154, line: 62, baseType: !259, size: 32, offset: 640)
!3137 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !153, file: !154, line: 63, baseType: !199, size: 32, offset: 672)
!3138 = !DISubprogram(name: "dev_err", scope: !66, file: !66, line: 1289, type: !3139, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3139 = !DISubroutineType(types: !3140)
!3140 = !{null, !3141, !157, null}
!3141 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3142, size: 32)
!3142 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3143)
!3143 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device", file: !66, line: 888, size: 3136, elements: !3144)
!3144 = !{!3145, !3147, !3150, !3151, !3152, !3222, !3223, !3307, !3308, !3309, !3310, !3316, !3415, !3427, !3442, !3446, !3448, !3449, !3450, !3456, !3457, !3460, !3463, !3469, !3470, !3471, !3472, !3473, !3474, !3475, !3482, !3511, !3512, !3513, !3516, !3519, !3520, !3521}
!3145 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !3143, file: !66, line: 889, baseType: !3146, size: 32)
!3146 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3143, size: 32)
!3147 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !3143, file: !66, line: 891, baseType: !3148, size: 32, offset: 32)
!3148 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3149, size: 32)
!3149 = !DICompositeType(tag: DW_TAG_structure_type, name: "device_private", file: !66, line: 33, flags: DIFlagFwdDecl)
!3150 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !3143, file: !66, line: 893, baseType: !584, size: 288, offset: 64)
!3151 = !DIDerivedType(tag: DW_TAG_member, name: "init_name", scope: !3143, file: !66, line: 894, baseType: !157, size: 32, offset: 352)
!3152 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3143, file: !66, line: 895, baseType: !3153, size: 32, offset: 384)
!3153 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3154, size: 32)
!3154 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3155)
!3155 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_type", file: !66, line: 539, size: 192, elements: !3156)
!3156 = !{!3157, !3158, !3176, !3180, !3187, !3191}
!3157 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3155, file: !66, line: 540, baseType: !157, size: 32)
!3158 = !DIDerivedType(tag: DW_TAG_member, name: "groups", scope: !3155, file: !66, line: 541, baseType: !3159, size: 32, offset: 32)
!3159 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3160, size: 32)
!3160 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3161, size: 32)
!3161 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3162)
!3162 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "attribute_group", file: !263, line: 84, size: 160, elements: !3163)
!3163 = !{!3164, !3165, !3169, !3173, !3174}
!3164 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3162, file: !263, line: 85, baseType: !157, size: 32)
!3165 = !DIDerivedType(tag: DW_TAG_member, name: "is_visible", scope: !3162, file: !263, line: 86, baseType: !3166, size: 32, offset: 32)
!3166 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3167, size: 32)
!3167 = !DISubroutineType(types: !3168)
!3168 = !{!270, !590, !675, !198}
!3169 = !DIDerivedType(tag: DW_TAG_member, name: "is_bin_visible", scope: !3162, file: !263, line: 88, baseType: !3170, size: 32, offset: 64)
!3170 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3171, size: 32)
!3171 = !DISubroutineType(types: !3172)
!3172 = !{!270, !590, !3125, !198}
!3173 = !DIDerivedType(tag: DW_TAG_member, name: "attrs", scope: !3162, file: !263, line: 90, baseType: !681, size: 32, offset: 96)
!3174 = !DIDerivedType(tag: DW_TAG_member, name: "bin_attrs", scope: !3162, file: !263, line: 91, baseType: !3175, size: 32, offset: 128)
!3175 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3125, size: 32)
!3176 = !DIDerivedType(tag: DW_TAG_member, name: "uevent", scope: !3155, file: !66, line: 542, baseType: !3177, size: 32, offset: 64)
!3177 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3178, size: 32)
!3178 = !DISubroutineType(types: !3179)
!3179 = !{!198, !3146, !643}
!3180 = !DIDerivedType(tag: DW_TAG_member, name: "devnode", scope: !3155, file: !66, line: 543, baseType: !3181, size: 32, offset: 96)
!3181 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3182, size: 32)
!3182 = !DISubroutineType(types: !3183)
!3183 = !{!254, !3146, !3184, !3185, !3186}
!3184 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !270, size: 32)
!3185 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !354, size: 32)
!3186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !362, size: 32)
!3187 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !3155, file: !66, line: 545, baseType: !3188, size: 32, offset: 128)
!3188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3189, size: 32)
!3189 = !DISubroutineType(types: !3190)
!3190 = !{null, !3146}
!3191 = !DIDerivedType(tag: DW_TAG_member, name: "pm", scope: !3155, file: !66, line: 547, baseType: !3192, size: 32, offset: 160)
!3192 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3193, size: 32)
!3193 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3194)
!3194 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pm_ops", file: !78, line: 290, size: 736, elements: !3195)
!3195 = !{!3196, !3200, !3201, !3202, !3203, !3204, !3205, !3206, !3207, !3208, !3209, !3210, !3211, !3212, !3213, !3214, !3215, !3216, !3217, !3218, !3219, !3220, !3221}
!3196 = !DIDerivedType(tag: DW_TAG_member, name: "prepare", scope: !3194, file: !78, line: 291, baseType: !3197, size: 32)
!3197 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3198, size: 32)
!3198 = !DISubroutineType(types: !3199)
!3199 = !{!198, !3146}
!3200 = !DIDerivedType(tag: DW_TAG_member, name: "complete", scope: !3194, file: !78, line: 292, baseType: !3188, size: 32, offset: 32)
!3201 = !DIDerivedType(tag: DW_TAG_member, name: "suspend", scope: !3194, file: !78, line: 293, baseType: !3197, size: 32, offset: 64)
!3202 = !DIDerivedType(tag: DW_TAG_member, name: "resume", scope: !3194, file: !78, line: 294, baseType: !3197, size: 32, offset: 96)
!3203 = !DIDerivedType(tag: DW_TAG_member, name: "freeze", scope: !3194, file: !78, line: 295, baseType: !3197, size: 32, offset: 128)
!3204 = !DIDerivedType(tag: DW_TAG_member, name: "thaw", scope: !3194, file: !78, line: 296, baseType: !3197, size: 32, offset: 160)
!3205 = !DIDerivedType(tag: DW_TAG_member, name: "poweroff", scope: !3194, file: !78, line: 297, baseType: !3197, size: 32, offset: 192)
!3206 = !DIDerivedType(tag: DW_TAG_member, name: "restore", scope: !3194, file: !78, line: 298, baseType: !3197, size: 32, offset: 224)
!3207 = !DIDerivedType(tag: DW_TAG_member, name: "suspend_late", scope: !3194, file: !78, line: 299, baseType: !3197, size: 32, offset: 256)
!3208 = !DIDerivedType(tag: DW_TAG_member, name: "resume_early", scope: !3194, file: !78, line: 300, baseType: !3197, size: 32, offset: 288)
!3209 = !DIDerivedType(tag: DW_TAG_member, name: "freeze_late", scope: !3194, file: !78, line: 301, baseType: !3197, size: 32, offset: 320)
!3210 = !DIDerivedType(tag: DW_TAG_member, name: "thaw_early", scope: !3194, file: !78, line: 302, baseType: !3197, size: 32, offset: 352)
!3211 = !DIDerivedType(tag: DW_TAG_member, name: "poweroff_late", scope: !3194, file: !78, line: 303, baseType: !3197, size: 32, offset: 384)
!3212 = !DIDerivedType(tag: DW_TAG_member, name: "restore_early", scope: !3194, file: !78, line: 304, baseType: !3197, size: 32, offset: 416)
!3213 = !DIDerivedType(tag: DW_TAG_member, name: "suspend_noirq", scope: !3194, file: !78, line: 305, baseType: !3197, size: 32, offset: 448)
!3214 = !DIDerivedType(tag: DW_TAG_member, name: "resume_noirq", scope: !3194, file: !78, line: 306, baseType: !3197, size: 32, offset: 480)
!3215 = !DIDerivedType(tag: DW_TAG_member, name: "freeze_noirq", scope: !3194, file: !78, line: 307, baseType: !3197, size: 32, offset: 512)
!3216 = !DIDerivedType(tag: DW_TAG_member, name: "thaw_noirq", scope: !3194, file: !78, line: 308, baseType: !3197, size: 32, offset: 544)
!3217 = !DIDerivedType(tag: DW_TAG_member, name: "poweroff_noirq", scope: !3194, file: !78, line: 309, baseType: !3197, size: 32, offset: 576)
!3218 = !DIDerivedType(tag: DW_TAG_member, name: "restore_noirq", scope: !3194, file: !78, line: 310, baseType: !3197, size: 32, offset: 608)
!3219 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_suspend", scope: !3194, file: !78, line: 311, baseType: !3197, size: 32, offset: 640)
!3220 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_resume", scope: !3194, file: !78, line: 312, baseType: !3197, size: 32, offset: 672)
!3221 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_idle", scope: !3194, file: !78, line: 313, baseType: !3197, size: 32, offset: 704)
!3222 = !DIDerivedType(tag: DW_TAG_member, name: "mutex", scope: !3143, file: !66, line: 897, baseType: !815, size: 160, offset: 416)
!3223 = !DIDerivedType(tag: DW_TAG_member, name: "bus", scope: !3143, file: !66, line: 901, baseType: !3224, size: 32, offset: 576)
!3224 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3225, size: 32)
!3225 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bus_type", file: !66, line: 110, size: 608, elements: !3226)
!3226 = !{!3227, !3228, !3229, !3230, !3231, !3232, !3233, !3289, !3290, !3291, !3292, !3293, !3294, !3295, !3296, !3297, !3298, !3299, !3303, !3306}
!3227 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3225, file: !66, line: 111, baseType: !157, size: 32)
!3228 = !DIDerivedType(tag: DW_TAG_member, name: "dev_name", scope: !3225, file: !66, line: 112, baseType: !157, size: 32, offset: 32)
!3229 = !DIDerivedType(tag: DW_TAG_member, name: "dev_root", scope: !3225, file: !66, line: 113, baseType: !3146, size: 32, offset: 64)
!3230 = !DIDerivedType(tag: DW_TAG_member, name: "bus_groups", scope: !3225, file: !66, line: 114, baseType: !3159, size: 32, offset: 96)
!3231 = !DIDerivedType(tag: DW_TAG_member, name: "dev_groups", scope: !3225, file: !66, line: 115, baseType: !3159, size: 32, offset: 128)
!3232 = !DIDerivedType(tag: DW_TAG_member, name: "drv_groups", scope: !3225, file: !66, line: 116, baseType: !3159, size: 32, offset: 160)
!3233 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !3225, file: !66, line: 118, baseType: !3234, size: 32, offset: 192)
!3234 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3235, size: 32)
!3235 = !DISubroutineType(types: !3236)
!3236 = !{!198, !3146, !3237}
!3237 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3238, size: 32)
!3238 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_driver", file: !66, line: 266, size: 512, elements: !3239)
!3239 = !{!3240, !3241, !3242, !3243, !3244, !3245, !3246, !3259, !3272, !3273, !3274, !3275, !3283, !3284, !3285, !3286}
!3240 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3238, file: !66, line: 267, baseType: !157, size: 32)
!3241 = !DIDerivedType(tag: DW_TAG_member, name: "bus", scope: !3238, file: !66, line: 268, baseType: !3224, size: 32, offset: 32)
!3242 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3238, file: !66, line: 270, baseType: !571, size: 32, offset: 64)
!3243 = !DIDerivedType(tag: DW_TAG_member, name: "mod_name", scope: !3238, file: !66, line: 271, baseType: !157, size: 32, offset: 96)
!3244 = !DIDerivedType(tag: DW_TAG_member, name: "suppress_bind_attrs", scope: !3238, file: !66, line: 273, baseType: !186, size: 8, offset: 128)
!3245 = !DIDerivedType(tag: DW_TAG_member, name: "probe_type", scope: !3238, file: !66, line: 274, baseType: !65, size: 32, offset: 160)
!3246 = !DIDerivedType(tag: DW_TAG_member, name: "of_match_table", scope: !3238, file: !66, line: 276, baseType: !3247, size: 32, offset: 192)
!3247 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3248, size: 32)
!3248 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3249)
!3249 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "of_device_id", file: !3250, line: 235, size: 1568, elements: !3251)
!3250 = !DIFile(filename: "./include/linux/mod_devicetable.h", directory: "/home/swb/ldr-linux")
!3251 = !{!3252, !3253, !3254, !3258}
!3252 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3249, file: !3250, line: 236, baseType: !2637, size: 256)
!3253 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3249, file: !3250, line: 237, baseType: !2637, size: 256, offset: 256)
!3254 = !DIDerivedType(tag: DW_TAG_member, name: "compatible", scope: !3249, file: !3250, line: 238, baseType: !3255, size: 1024, offset: 512)
!3255 = !DICompositeType(tag: DW_TAG_array_type, baseType: !159, size: 1024, elements: !3256)
!3256 = !{!3257}
!3257 = !DISubrange(count: 128)
!3258 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !3249, file: !3250, line: 239, baseType: !703, size: 32, offset: 1536)
!3259 = !DIDerivedType(tag: DW_TAG_member, name: "acpi_match_table", scope: !3238, file: !66, line: 277, baseType: !3260, size: 32, offset: 224)
!3260 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3261, size: 32)
!3261 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3262)
!3262 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "acpi_device_id", file: !3250, line: 191, size: 192, elements: !3263)
!3263 = !{!3264, !3268, !3270, !3271}
!3264 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !3262, file: !3250, line: 192, baseType: !3265, size: 72)
!3265 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2645, size: 72, elements: !3266)
!3266 = !{!3267}
!3267 = !DISubrange(count: 9)
!3268 = !DIDerivedType(tag: DW_TAG_member, name: "driver_data", scope: !3262, file: !3250, line: 193, baseType: !3269, size: 32, offset: 96)
!3269 = !DIDerivedType(tag: DW_TAG_typedef, name: "kernel_ulong_t", file: !3250, line: 14, baseType: !259)
!3270 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !3262, file: !3250, line: 194, baseType: !434, size: 32, offset: 128)
!3271 = !DIDerivedType(tag: DW_TAG_member, name: "cls_msk", scope: !3262, file: !3250, line: 195, baseType: !434, size: 32, offset: 160)
!3272 = !DIDerivedType(tag: DW_TAG_member, name: "probe", scope: !3238, file: !66, line: 279, baseType: !3197, size: 32, offset: 256)
!3273 = !DIDerivedType(tag: DW_TAG_member, name: "remove", scope: !3238, file: !66, line: 280, baseType: !3197, size: 32, offset: 288)
!3274 = !DIDerivedType(tag: DW_TAG_member, name: "shutdown", scope: !3238, file: !66, line: 281, baseType: !3188, size: 32, offset: 320)
!3275 = !DIDerivedType(tag: DW_TAG_member, name: "suspend", scope: !3238, file: !66, line: 282, baseType: !3276, size: 32, offset: 352)
!3276 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3277, size: 32)
!3277 = !DISubroutineType(types: !3278)
!3278 = !{!198, !3146, !3279}
!3279 = !DIDerivedType(tag: DW_TAG_typedef, name: "pm_message_t", file: !78, line: 64, baseType: !3280)
!3280 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "pm_message", file: !78, line: 62, size: 32, elements: !3281)
!3281 = !{!3282}
!3282 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !3280, file: !78, line: 63, baseType: !198, size: 32)
!3283 = !DIDerivedType(tag: DW_TAG_member, name: "resume", scope: !3238, file: !66, line: 283, baseType: !3197, size: 32, offset: 384)
!3284 = !DIDerivedType(tag: DW_TAG_member, name: "groups", scope: !3238, file: !66, line: 284, baseType: !3159, size: 32, offset: 416)
!3285 = !DIDerivedType(tag: DW_TAG_member, name: "pm", scope: !3238, file: !66, line: 286, baseType: !3192, size: 32, offset: 448)
!3286 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !3238, file: !66, line: 288, baseType: !3287, size: 32, offset: 480)
!3287 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3288, size: 32)
!3288 = !DICompositeType(tag: DW_TAG_structure_type, name: "driver_private", file: !66, line: 35, flags: DIFlagFwdDecl)
!3289 = !DIDerivedType(tag: DW_TAG_member, name: "uevent", scope: !3225, file: !66, line: 119, baseType: !3177, size: 32, offset: 224)
!3290 = !DIDerivedType(tag: DW_TAG_member, name: "probe", scope: !3225, file: !66, line: 120, baseType: !3197, size: 32, offset: 256)
!3291 = !DIDerivedType(tag: DW_TAG_member, name: "remove", scope: !3225, file: !66, line: 121, baseType: !3197, size: 32, offset: 288)
!3292 = !DIDerivedType(tag: DW_TAG_member, name: "shutdown", scope: !3225, file: !66, line: 122, baseType: !3188, size: 32, offset: 320)
!3293 = !DIDerivedType(tag: DW_TAG_member, name: "online", scope: !3225, file: !66, line: 124, baseType: !3197, size: 32, offset: 352)
!3294 = !DIDerivedType(tag: DW_TAG_member, name: "offline", scope: !3225, file: !66, line: 125, baseType: !3197, size: 32, offset: 384)
!3295 = !DIDerivedType(tag: DW_TAG_member, name: "suspend", scope: !3225, file: !66, line: 127, baseType: !3276, size: 32, offset: 416)
!3296 = !DIDerivedType(tag: DW_TAG_member, name: "resume", scope: !3225, file: !66, line: 128, baseType: !3197, size: 32, offset: 448)
!3297 = !DIDerivedType(tag: DW_TAG_member, name: "num_vf", scope: !3225, file: !66, line: 130, baseType: !3197, size: 32, offset: 480)
!3298 = !DIDerivedType(tag: DW_TAG_member, name: "pm", scope: !3225, file: !66, line: 132, baseType: !3192, size: 32, offset: 512)
!3299 = !DIDerivedType(tag: DW_TAG_member, name: "iommu_ops", scope: !3225, file: !66, line: 134, baseType: !3300, size: 32, offset: 544)
!3300 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3301, size: 32)
!3301 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3302)
!3302 = !DICompositeType(tag: DW_TAG_structure_type, name: "iommu_ops", file: !66, line: 42, flags: DIFlagFwdDecl)
!3303 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !3225, file: !66, line: 136, baseType: !3304, size: 32, offset: 576)
!3304 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3305, size: 32)
!3305 = !DICompositeType(tag: DW_TAG_structure_type, name: "subsys_private", file: !66, line: 38, flags: DIFlagFwdDecl)
!3306 = !DIDerivedType(tag: DW_TAG_member, name: "lock_key", scope: !3225, file: !66, line: 137, baseType: !2241, offset: 608)
!3307 = !DIDerivedType(tag: DW_TAG_member, name: "driver", scope: !3143, file: !66, line: 902, baseType: !3237, size: 32, offset: 608)
!3308 = !DIDerivedType(tag: DW_TAG_member, name: "platform_data", scope: !3143, file: !66, line: 904, baseType: !199, size: 32, offset: 640)
!3309 = !DIDerivedType(tag: DW_TAG_member, name: "driver_data", scope: !3143, file: !66, line: 906, baseType: !199, size: 32, offset: 672)
!3310 = !DIDerivedType(tag: DW_TAG_member, name: "links", scope: !3143, file: !66, line: 908, baseType: !3311, size: 160, offset: 704)
!3311 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_links_info", file: !66, line: 806, size: 160, elements: !3312)
!3312 = !{!3313, !3314, !3315}
!3313 = !DIDerivedType(tag: DW_TAG_member, name: "suppliers", scope: !3311, file: !66, line: 807, baseType: !547, size: 64)
!3314 = !DIDerivedType(tag: DW_TAG_member, name: "consumers", scope: !3311, file: !66, line: 808, baseType: !547, size: 64, offset: 64)
!3315 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !3311, file: !66, line: 809, baseType: !71, size: 32, offset: 128)
!3316 = !DIDerivedType(tag: DW_TAG_member, name: "power", scope: !3143, file: !66, line: 909, baseType: !3317, size: 1312, offset: 864)
!3317 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pm_info", file: !78, line: 553, size: 1312, elements: !3318)
!3318 = !{!3319, !3320, !3321, !3322, !3323, !3324, !3325, !3326, !3327, !3328, !3329, !3330, !3331, !3332, !3368, !3369, !3370, !3371, !3372, !3373, !3374, !3375, !3376, !3377, !3378, !3379, !3380, !3381, !3382, !3383, !3384, !3385, !3386, !3387, !3388, !3389, !3390, !3391, !3392, !3393, !3394, !3395, !3396, !3397, !3398, !3408, !3412}
!3319 = !DIDerivedType(tag: DW_TAG_member, name: "power_state", scope: !3317, file: !78, line: 554, baseType: !3279, size: 32)
!3320 = !DIDerivedType(tag: DW_TAG_member, name: "can_wakeup", scope: !3317, file: !78, line: 555, baseType: !7, size: 1, offset: 32, flags: DIFlagBitField, extraData: i64 32)
!3321 = !DIDerivedType(tag: DW_TAG_member, name: "async_suspend", scope: !3317, file: !78, line: 556, baseType: !7, size: 1, offset: 33, flags: DIFlagBitField, extraData: i64 32)
!3322 = !DIDerivedType(tag: DW_TAG_member, name: "in_dpm_list", scope: !3317, file: !78, line: 557, baseType: !186, size: 1, offset: 34, flags: DIFlagBitField, extraData: i64 32)
!3323 = !DIDerivedType(tag: DW_TAG_member, name: "is_prepared", scope: !3317, file: !78, line: 558, baseType: !186, size: 1, offset: 35, flags: DIFlagBitField, extraData: i64 32)
!3324 = !DIDerivedType(tag: DW_TAG_member, name: "is_suspended", scope: !3317, file: !78, line: 559, baseType: !186, size: 1, offset: 36, flags: DIFlagBitField, extraData: i64 32)
!3325 = !DIDerivedType(tag: DW_TAG_member, name: "is_noirq_suspended", scope: !3317, file: !78, line: 560, baseType: !186, size: 1, offset: 37, flags: DIFlagBitField, extraData: i64 32)
!3326 = !DIDerivedType(tag: DW_TAG_member, name: "is_late_suspended", scope: !3317, file: !78, line: 561, baseType: !186, size: 1, offset: 38, flags: DIFlagBitField, extraData: i64 32)
!3327 = !DIDerivedType(tag: DW_TAG_member, name: "early_init", scope: !3317, file: !78, line: 562, baseType: !186, size: 1, offset: 39, flags: DIFlagBitField, extraData: i64 32)
!3328 = !DIDerivedType(tag: DW_TAG_member, name: "direct_complete", scope: !3317, file: !78, line: 563, baseType: !186, size: 1, offset: 40, flags: DIFlagBitField, extraData: i64 32)
!3329 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3317, file: !78, line: 564, baseType: !597, size: 32, offset: 64)
!3330 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !3317, file: !78, line: 566, baseType: !547, size: 64, offset: 96)
!3331 = !DIDerivedType(tag: DW_TAG_member, name: "completion", scope: !3317, file: !78, line: 567, baseType: !1287, size: 128, offset: 160)
!3332 = !DIDerivedType(tag: DW_TAG_member, name: "wakeup", scope: !3317, file: !78, line: 568, baseType: !3333, size: 32, offset: 288)
!3333 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3334, size: 32)
!3334 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "wakeup_source", file: !3335, line: 54, size: 896, elements: !3336)
!3335 = !DIFile(filename: "./include/linux/pm_wakeup.h", directory: "/home/swb/ldr-linux")
!3336 = !{!3337, !3338, !3339, !3340, !3343, !3355, !3356, !3357, !3358, !3359, !3360, !3361, !3362, !3363, !3364, !3365, !3366, !3367}
!3337 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3334, file: !3335, line: 55, baseType: !157, size: 32)
!3338 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !3334, file: !3335, line: 56, baseType: !547, size: 64, offset: 32)
!3339 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3334, file: !3335, line: 57, baseType: !597, size: 32, offset: 96)
!3340 = !DIDerivedType(tag: DW_TAG_member, name: "wakeirq", scope: !3334, file: !3335, line: 58, baseType: !3341, size: 32, offset: 128)
!3341 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3342, size: 32)
!3342 = !DICompositeType(tag: DW_TAG_structure_type, name: "wake_irq", file: !78, line: 539, flags: DIFlagFwdDecl)
!3343 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !3334, file: !3335, line: 59, baseType: !3344, size: 192, offset: 160)
!3344 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timer_list", file: !3345, line: 13, size: 192, elements: !3346)
!3345 = !DIFile(filename: "./include/linux/timer.h", directory: "/home/swb/ldr-linux")
!3346 = !{!3347, !3348, !3349, !3353, !3354}
!3347 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !3344, file: !3345, line: 18, baseType: !1256, size: 64)
!3348 = !DIDerivedType(tag: DW_TAG_member, name: "expires", scope: !3344, file: !3345, line: 19, baseType: !259, size: 32, offset: 64)
!3349 = !DIDerivedType(tag: DW_TAG_member, name: "function", scope: !3344, file: !3345, line: 20, baseType: !3350, size: 32, offset: 96)
!3350 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3351, size: 32)
!3351 = !DISubroutineType(types: !3352)
!3352 = !{null, !259}
!3353 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !3344, file: !3345, line: 21, baseType: !259, size: 32, offset: 128)
!3354 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3344, file: !3345, line: 22, baseType: !163, size: 32, offset: 160)
!3355 = !DIDerivedType(tag: DW_TAG_member, name: "timer_expires", scope: !3334, file: !3335, line: 60, baseType: !259, size: 32, offset: 352)
!3356 = !DIDerivedType(tag: DW_TAG_member, name: "total_time", scope: !3334, file: !3335, line: 61, baseType: !1069, size: 64, offset: 384)
!3357 = !DIDerivedType(tag: DW_TAG_member, name: "max_time", scope: !3334, file: !3335, line: 62, baseType: !1069, size: 64, offset: 448)
!3358 = !DIDerivedType(tag: DW_TAG_member, name: "last_time", scope: !3334, file: !3335, line: 63, baseType: !1069, size: 64, offset: 512)
!3359 = !DIDerivedType(tag: DW_TAG_member, name: "start_prevent_time", scope: !3334, file: !3335, line: 64, baseType: !1069, size: 64, offset: 576)
!3360 = !DIDerivedType(tag: DW_TAG_member, name: "prevent_sleep_time", scope: !3334, file: !3335, line: 65, baseType: !1069, size: 64, offset: 640)
!3361 = !DIDerivedType(tag: DW_TAG_member, name: "event_count", scope: !3334, file: !3335, line: 66, baseType: !259, size: 32, offset: 704)
!3362 = !DIDerivedType(tag: DW_TAG_member, name: "active_count", scope: !3334, file: !3335, line: 67, baseType: !259, size: 32, offset: 736)
!3363 = !DIDerivedType(tag: DW_TAG_member, name: "relax_count", scope: !3334, file: !3335, line: 68, baseType: !259, size: 32, offset: 768)
!3364 = !DIDerivedType(tag: DW_TAG_member, name: "expire_count", scope: !3334, file: !3335, line: 69, baseType: !259, size: 32, offset: 800)
!3365 = !DIDerivedType(tag: DW_TAG_member, name: "wakeup_count", scope: !3334, file: !3335, line: 70, baseType: !259, size: 32, offset: 832)
!3366 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !3334, file: !3335, line: 71, baseType: !186, size: 1, offset: 864, flags: DIFlagBitField, extraData: i64 864)
!3367 = !DIDerivedType(tag: DW_TAG_member, name: "autosleep_enabled", scope: !3334, file: !3335, line: 72, baseType: !186, size: 1, offset: 865, flags: DIFlagBitField, extraData: i64 864)
!3368 = !DIDerivedType(tag: DW_TAG_member, name: "wakeup_path", scope: !3317, file: !78, line: 569, baseType: !186, size: 1, offset: 320, flags: DIFlagBitField, extraData: i64 320)
!3369 = !DIDerivedType(tag: DW_TAG_member, name: "syscore", scope: !3317, file: !78, line: 570, baseType: !186, size: 1, offset: 321, flags: DIFlagBitField, extraData: i64 320)
!3370 = !DIDerivedType(tag: DW_TAG_member, name: "no_pm_callbacks", scope: !3317, file: !78, line: 571, baseType: !186, size: 1, offset: 322, flags: DIFlagBitField, extraData: i64 320)
!3371 = !DIDerivedType(tag: DW_TAG_member, name: "suspend_timer", scope: !3317, file: !78, line: 576, baseType: !3344, size: 192, offset: 352)
!3372 = !DIDerivedType(tag: DW_TAG_member, name: "timer_expires", scope: !3317, file: !78, line: 577, baseType: !259, size: 32, offset: 544)
!3373 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !3317, file: !78, line: 578, baseType: !1983, size: 128, offset: 576)
!3374 = !DIDerivedType(tag: DW_TAG_member, name: "wait_queue", scope: !3317, file: !78, line: 579, baseType: !873, size: 96, offset: 704)
!3375 = !DIDerivedType(tag: DW_TAG_member, name: "wakeirq", scope: !3317, file: !78, line: 580, baseType: !3341, size: 32, offset: 800)
!3376 = !DIDerivedType(tag: DW_TAG_member, name: "usage_count", scope: !3317, file: !78, line: 581, baseType: !722, size: 32, offset: 832)
!3377 = !DIDerivedType(tag: DW_TAG_member, name: "child_count", scope: !3317, file: !78, line: 582, baseType: !722, size: 32, offset: 864)
!3378 = !DIDerivedType(tag: DW_TAG_member, name: "disable_depth", scope: !3317, file: !78, line: 583, baseType: !7, size: 3, offset: 896, flags: DIFlagBitField, extraData: i64 896)
!3379 = !DIDerivedType(tag: DW_TAG_member, name: "idle_notification", scope: !3317, file: !78, line: 584, baseType: !7, size: 1, offset: 899, flags: DIFlagBitField, extraData: i64 896)
!3380 = !DIDerivedType(tag: DW_TAG_member, name: "request_pending", scope: !3317, file: !78, line: 585, baseType: !7, size: 1, offset: 900, flags: DIFlagBitField, extraData: i64 896)
!3381 = !DIDerivedType(tag: DW_TAG_member, name: "deferred_resume", scope: !3317, file: !78, line: 586, baseType: !7, size: 1, offset: 901, flags: DIFlagBitField, extraData: i64 896)
!3382 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_auto", scope: !3317, file: !78, line: 587, baseType: !7, size: 1, offset: 902, flags: DIFlagBitField, extraData: i64 896)
!3383 = !DIDerivedType(tag: DW_TAG_member, name: "ignore_children", scope: !3317, file: !78, line: 588, baseType: !186, size: 1, offset: 903, flags: DIFlagBitField, extraData: i64 896)
!3384 = !DIDerivedType(tag: DW_TAG_member, name: "no_callbacks", scope: !3317, file: !78, line: 589, baseType: !7, size: 1, offset: 904, flags: DIFlagBitField, extraData: i64 896)
!3385 = !DIDerivedType(tag: DW_TAG_member, name: "irq_safe", scope: !3317, file: !78, line: 590, baseType: !7, size: 1, offset: 905, flags: DIFlagBitField, extraData: i64 896)
!3386 = !DIDerivedType(tag: DW_TAG_member, name: "use_autosuspend", scope: !3317, file: !78, line: 591, baseType: !7, size: 1, offset: 906, flags: DIFlagBitField, extraData: i64 896)
!3387 = !DIDerivedType(tag: DW_TAG_member, name: "timer_autosuspends", scope: !3317, file: !78, line: 592, baseType: !7, size: 1, offset: 907, flags: DIFlagBitField, extraData: i64 896)
!3388 = !DIDerivedType(tag: DW_TAG_member, name: "memalloc_noio", scope: !3317, file: !78, line: 593, baseType: !7, size: 1, offset: 908, flags: DIFlagBitField, extraData: i64 896)
!3389 = !DIDerivedType(tag: DW_TAG_member, name: "links_count", scope: !3317, file: !78, line: 594, baseType: !7, size: 32, offset: 928)
!3390 = !DIDerivedType(tag: DW_TAG_member, name: "request", scope: !3317, file: !78, line: 595, baseType: !77, size: 32, offset: 960)
!3391 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_status", scope: !3317, file: !78, line: 596, baseType: !85, size: 32, offset: 992)
!3392 = !DIDerivedType(tag: DW_TAG_member, name: "runtime_error", scope: !3317, file: !78, line: 597, baseType: !198, size: 32, offset: 1024)
!3393 = !DIDerivedType(tag: DW_TAG_member, name: "autosuspend_delay", scope: !3317, file: !78, line: 598, baseType: !198, size: 32, offset: 1056)
!3394 = !DIDerivedType(tag: DW_TAG_member, name: "last_busy", scope: !3317, file: !78, line: 599, baseType: !259, size: 32, offset: 1088)
!3395 = !DIDerivedType(tag: DW_TAG_member, name: "active_jiffies", scope: !3317, file: !78, line: 600, baseType: !259, size: 32, offset: 1120)
!3396 = !DIDerivedType(tag: DW_TAG_member, name: "suspended_jiffies", scope: !3317, file: !78, line: 601, baseType: !259, size: 32, offset: 1152)
!3397 = !DIDerivedType(tag: DW_TAG_member, name: "accounting_timestamp", scope: !3317, file: !78, line: 602, baseType: !259, size: 32, offset: 1184)
!3398 = !DIDerivedType(tag: DW_TAG_member, name: "subsys_data", scope: !3317, file: !78, line: 604, baseType: !3399, size: 32, offset: 1216)
!3399 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3400, size: 32)
!3400 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "pm_subsys_data", file: !78, line: 542, size: 160, elements: !3401)
!3401 = !{!3402, !3403, !3404, !3405}
!3402 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3400, file: !78, line: 543, baseType: !597, size: 32)
!3403 = !DIDerivedType(tag: DW_TAG_member, name: "refcount", scope: !3400, file: !78, line: 544, baseType: !7, size: 32, offset: 32)
!3404 = !DIDerivedType(tag: DW_TAG_member, name: "clock_list", scope: !3400, file: !78, line: 546, baseType: !547, size: 64, offset: 64)
!3405 = !DIDerivedType(tag: DW_TAG_member, name: "domain_data", scope: !3400, file: !78, line: 549, baseType: !3406, size: 32, offset: 128)
!3406 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3407, size: 32)
!3407 = !DICompositeType(tag: DW_TAG_structure_type, name: "pm_domain_data", file: !78, line: 540, flags: DIFlagFwdDecl)
!3408 = !DIDerivedType(tag: DW_TAG_member, name: "set_latency_tolerance", scope: !3317, file: !78, line: 605, baseType: !3409, size: 32, offset: 1248)
!3409 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3410, size: 32)
!3410 = !DISubroutineType(types: !3411)
!3411 = !{null, !3146, !2090}
!3412 = !DIDerivedType(tag: DW_TAG_member, name: "qos", scope: !3317, file: !78, line: 606, baseType: !3413, size: 32, offset: 1280)
!3413 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3414, size: 32)
!3414 = !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pm_qos", file: !78, line: 606, flags: DIFlagFwdDecl)
!3415 = !DIDerivedType(tag: DW_TAG_member, name: "pm_domain", scope: !3143, file: !66, line: 910, baseType: !3416, size: 32, offset: 2176)
!3416 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3417, size: 32)
!3417 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pm_domain", file: !78, line: 626, size: 864, elements: !3418)
!3418 = !{!3419, !3420, !3424, !3425, !3426}
!3419 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !3417, file: !78, line: 627, baseType: !3194, size: 736)
!3420 = !DIDerivedType(tag: DW_TAG_member, name: "detach", scope: !3417, file: !78, line: 628, baseType: !3421, size: 32, offset: 736)
!3421 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3422, size: 32)
!3422 = !DISubroutineType(types: !3423)
!3423 = !{null, !3146, !186}
!3424 = !DIDerivedType(tag: DW_TAG_member, name: "activate", scope: !3417, file: !78, line: 629, baseType: !3197, size: 32, offset: 768)
!3425 = !DIDerivedType(tag: DW_TAG_member, name: "sync", scope: !3417, file: !78, line: 630, baseType: !3188, size: 32, offset: 800)
!3426 = !DIDerivedType(tag: DW_TAG_member, name: "dismiss", scope: !3417, file: !78, line: 631, baseType: !3188, size: 32, offset: 832)
!3427 = !DIDerivedType(tag: DW_TAG_member, name: "pins", scope: !3143, file: !66, line: 916, baseType: !3428, size: 32, offset: 2208)
!3428 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3429, size: 32)
!3429 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_pin_info", file: !3430, line: 31, size: 160, elements: !3431)
!3430 = !DIFile(filename: "./include/linux/pinctrl/devinfo.h", directory: "/home/swb/ldr-linux")
!3431 = !{!3432, !3436, !3439, !3440, !3441}
!3432 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !3429, file: !3430, line: 32, baseType: !3433, size: 32)
!3433 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3434, size: 32)
!3434 = !DICompositeType(tag: DW_TAG_structure_type, name: "pinctrl", file: !3435, line: 21, flags: DIFlagFwdDecl)
!3435 = !DIFile(filename: "./include/linux/pinctrl/consumer.h", directory: "/home/swb/ldr-linux")
!3436 = !DIDerivedType(tag: DW_TAG_member, name: "default_state", scope: !3429, file: !3430, line: 33, baseType: !3437, size: 32, offset: 32)
!3437 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3438, size: 32)
!3438 = !DICompositeType(tag: DW_TAG_structure_type, name: "pinctrl_state", file: !3435, line: 22, flags: DIFlagFwdDecl)
!3439 = !DIDerivedType(tag: DW_TAG_member, name: "init_state", scope: !3429, file: !3430, line: 34, baseType: !3437, size: 32, offset: 64)
!3440 = !DIDerivedType(tag: DW_TAG_member, name: "sleep_state", scope: !3429, file: !3430, line: 36, baseType: !3437, size: 32, offset: 96)
!3441 = !DIDerivedType(tag: DW_TAG_member, name: "idle_state", scope: !3429, file: !3430, line: 37, baseType: !3437, size: 32, offset: 128)
!3442 = !DIDerivedType(tag: DW_TAG_member, name: "dma_ops", scope: !3143, file: !66, line: 925, baseType: !3443, size: 32, offset: 2240)
!3443 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3444, size: 32)
!3444 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3445)
!3445 = !DICompositeType(tag: DW_TAG_structure_type, name: "dma_map_ops", file: !66, line: 925, flags: DIFlagFwdDecl)
!3446 = !DIDerivedType(tag: DW_TAG_member, name: "dma_mask", scope: !3143, file: !66, line: 926, baseType: !3447, size: 32, offset: 2272)
!3447 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !341, size: 32)
!3448 = !DIDerivedType(tag: DW_TAG_member, name: "coherent_dma_mask", scope: !3143, file: !66, line: 927, baseType: !341, size: 64, offset: 2304)
!3449 = !DIDerivedType(tag: DW_TAG_member, name: "dma_pfn_offset", scope: !3143, file: !66, line: 932, baseType: !259, size: 32, offset: 2368)
!3450 = !DIDerivedType(tag: DW_TAG_member, name: "dma_parms", scope: !3143, file: !66, line: 934, baseType: !3451, size: 32, offset: 2400)
!3451 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3452, size: 32)
!3452 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_dma_parameters", file: !66, line: 722, size: 64, elements: !3453)
!3453 = !{!3454, !3455}
!3454 = !DIDerivedType(tag: DW_TAG_member, name: "max_segment_size", scope: !3452, file: !66, line: 727, baseType: !7, size: 32)
!3455 = !DIDerivedType(tag: DW_TAG_member, name: "segment_boundary_mask", scope: !3452, file: !66, line: 728, baseType: !259, size: 32, offset: 32)
!3456 = !DIDerivedType(tag: DW_TAG_member, name: "dma_pools", scope: !3143, file: !66, line: 936, baseType: !547, size: 64, offset: 2432)
!3457 = !DIDerivedType(tag: DW_TAG_member, name: "dma_mem", scope: !3143, file: !66, line: 938, baseType: !3458, size: 32, offset: 2496)
!3458 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3459, size: 32)
!3459 = !DICompositeType(tag: DW_TAG_structure_type, name: "dma_coherent_mem", file: !66, line: 938, flags: DIFlagFwdDecl)
!3460 = !DIDerivedType(tag: DW_TAG_member, name: "cma_area", scope: !3143, file: !66, line: 941, baseType: !3461, size: 32, offset: 2528)
!3461 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3462, size: 32)
!3462 = !DICompositeType(tag: DW_TAG_structure_type, name: "cma", file: !66, line: 941, flags: DIFlagFwdDecl)
!3463 = !DIDerivedType(tag: DW_TAG_member, name: "archdata", scope: !3143, file: !66, line: 945, baseType: !3464, size: 32, offset: 2560)
!3464 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dev_archdata", file: !3465, line: 9, size: 32, elements: !3466)
!3465 = !DIFile(filename: "./arch/arm/include/asm/device.h", directory: "/home/swb/ldr-linux")
!3466 = !{!3467, !3468}
!3467 = !DIDerivedType(tag: DW_TAG_member, name: "dma_coherent", scope: !3464, file: !3465, line: 22, baseType: !7, size: 1, flags: DIFlagBitField, extraData: i64 0)
!3468 = !DIDerivedType(tag: DW_TAG_member, name: "dma_ops_setup", scope: !3464, file: !3465, line: 23, baseType: !7, size: 1, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!3469 = !DIDerivedType(tag: DW_TAG_member, name: "of_node", scope: !3143, file: !66, line: 947, baseType: !152, size: 32, offset: 2592)
!3470 = !DIDerivedType(tag: DW_TAG_member, name: "fwnode", scope: !3143, file: !66, line: 948, baseType: !171, size: 32, offset: 2624)
!3471 = !DIDerivedType(tag: DW_TAG_member, name: "devt", scope: !3143, file: !66, line: 950, baseType: !432, size: 32, offset: 2656)
!3472 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !3143, file: !66, line: 951, baseType: !163, size: 32, offset: 2688)
!3473 = !DIDerivedType(tag: DW_TAG_member, name: "devres_lock", scope: !3143, file: !66, line: 953, baseType: !597, size: 32, offset: 2720)
!3474 = !DIDerivedType(tag: DW_TAG_member, name: "devres_head", scope: !3143, file: !66, line: 954, baseType: !547, size: 64, offset: 2752)
!3475 = !DIDerivedType(tag: DW_TAG_member, name: "knode_class", scope: !3143, file: !66, line: 956, baseType: !3476, size: 128, offset: 2816)
!3476 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "klist_node", file: !3477, line: 39, size: 128, elements: !3478)
!3477 = !DIFile(filename: "./include/linux/klist.h", directory: "/home/swb/ldr-linux")
!3478 = !{!3479, !3480, !3481}
!3479 = !DIDerivedType(tag: DW_TAG_member, name: "n_klist", scope: !3476, file: !3477, line: 40, baseType: !199, size: 32)
!3480 = !DIDerivedType(tag: DW_TAG_member, name: "n_node", scope: !3476, file: !3477, line: 41, baseType: !547, size: 64, offset: 32)
!3481 = !DIDerivedType(tag: DW_TAG_member, name: "n_ref", scope: !3476, file: !3477, line: 42, baseType: !2035, size: 32, offset: 96)
!3482 = !DIDerivedType(tag: DW_TAG_member, name: "class", scope: !3143, file: !66, line: 957, baseType: !3483, size: 32, offset: 2944)
!3483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3484, size: 32)
!3484 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "class", file: !66, line: 389, size: 512, elements: !3485)
!3485 = !{!3486, !3487, !3488, !3489, !3490, !3491, !3492, !3496, !3500, !3501, !3502, !3503, !3504, !3505, !3509, !3510}
!3486 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3484, file: !66, line: 390, baseType: !157, size: 32)
!3487 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3484, file: !66, line: 391, baseType: !571, size: 32, offset: 32)
!3488 = !DIDerivedType(tag: DW_TAG_member, name: "class_groups", scope: !3484, file: !66, line: 393, baseType: !3159, size: 32, offset: 64)
!3489 = !DIDerivedType(tag: DW_TAG_member, name: "dev_groups", scope: !3484, file: !66, line: 394, baseType: !3159, size: 32, offset: 96)
!3490 = !DIDerivedType(tag: DW_TAG_member, name: "dev_kobj", scope: !3484, file: !66, line: 395, baseType: !590, size: 32, offset: 128)
!3491 = !DIDerivedType(tag: DW_TAG_member, name: "dev_uevent", scope: !3484, file: !66, line: 397, baseType: !3177, size: 32, offset: 160)
!3492 = !DIDerivedType(tag: DW_TAG_member, name: "devnode", scope: !3484, file: !66, line: 398, baseType: !3493, size: 32, offset: 192)
!3493 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3494, size: 32)
!3494 = !DISubroutineType(types: !3495)
!3495 = !{!254, !3146, !3184}
!3496 = !DIDerivedType(tag: DW_TAG_member, name: "class_release", scope: !3484, file: !66, line: 400, baseType: !3497, size: 32, offset: 224)
!3497 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3498, size: 32)
!3498 = !DISubroutineType(types: !3499)
!3499 = !{null, !3483}
!3500 = !DIDerivedType(tag: DW_TAG_member, name: "dev_release", scope: !3484, file: !66, line: 401, baseType: !3188, size: 32, offset: 256)
!3501 = !DIDerivedType(tag: DW_TAG_member, name: "suspend", scope: !3484, file: !66, line: 403, baseType: !3276, size: 32, offset: 288)
!3502 = !DIDerivedType(tag: DW_TAG_member, name: "resume", scope: !3484, file: !66, line: 404, baseType: !3197, size: 32, offset: 320)
!3503 = !DIDerivedType(tag: DW_TAG_member, name: "shutdown_pre", scope: !3484, file: !66, line: 405, baseType: !3197, size: 32, offset: 352)
!3504 = !DIDerivedType(tag: DW_TAG_member, name: "ns_type", scope: !3484, file: !66, line: 407, baseType: !686, size: 32, offset: 384)
!3505 = !DIDerivedType(tag: DW_TAG_member, name: "namespace", scope: !3484, file: !66, line: 408, baseType: !3506, size: 32, offset: 416)
!3506 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3507, size: 32)
!3507 = !DISubroutineType(types: !3508)
!3508 = !{!703, !3146}
!3509 = !DIDerivedType(tag: DW_TAG_member, name: "pm", scope: !3484, file: !66, line: 410, baseType: !3192, size: 32, offset: 448)
!3510 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !3484, file: !66, line: 412, baseType: !3304, size: 32, offset: 480)
!3511 = !DIDerivedType(tag: DW_TAG_member, name: "groups", scope: !3143, file: !66, line: 958, baseType: !3159, size: 32, offset: 2976)
!3512 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !3143, file: !66, line: 960, baseType: !3188, size: 32, offset: 3008)
!3513 = !DIDerivedType(tag: DW_TAG_member, name: "iommu_group", scope: !3143, file: !66, line: 961, baseType: !3514, size: 32, offset: 3040)
!3514 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3515, size: 32)
!3515 = !DICompositeType(tag: DW_TAG_structure_type, name: "iommu_group", file: !66, line: 43, flags: DIFlagFwdDecl)
!3516 = !DIDerivedType(tag: DW_TAG_member, name: "iommu_fwspec", scope: !3143, file: !66, line: 962, baseType: !3517, size: 32, offset: 3072)
!3517 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3518, size: 32)
!3518 = !DICompositeType(tag: DW_TAG_structure_type, name: "iommu_fwspec", file: !66, line: 44, flags: DIFlagFwdDecl)
!3519 = !DIDerivedType(tag: DW_TAG_member, name: "offline_disabled", scope: !3143, file: !66, line: 964, baseType: !186, size: 1, offset: 3104, flags: DIFlagBitField, extraData: i64 3104)
!3520 = !DIDerivedType(tag: DW_TAG_member, name: "offline", scope: !3143, file: !66, line: 965, baseType: !186, size: 1, offset: 3105, flags: DIFlagBitField, extraData: i64 3104)
!3521 = !DIDerivedType(tag: DW_TAG_member, name: "of_node_reused", scope: !3143, file: !66, line: 966, baseType: !186, size: 1, offset: 3106, flags: DIFlagBitField, extraData: i64 3104)
!3522 = !DISubprogram(name: "of_device_get_match_data", scope: !3523, file: !3523, line: 36, type: !3524, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3523 = !DIFile(filename: "./include/linux/of_device.h", directory: "/home/swb/ldr-linux")
!3524 = !DISubroutineType(types: !3525)
!3525 = !{!703, !3141}
!3526 = !DISubprogram(name: "regmap_write", scope: !3527, file: !3527, line: 797, type: !3528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3527 = !DIFile(filename: "./include/linux/regmap.h", directory: "/home/swb/ldr-linux")
!3528 = !DISubroutineType(types: !3529)
!3529 = !{!198, !149, !7, !7}
!3530 = !DISubprogram(name: "platform_get_irq", scope: !3531, file: !3531, line: 54, type: !3532, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3531 = !DIFile(filename: "./include/linux/platform_device.h", directory: "/home/swb/ldr-linux")
!3532 = !DISubroutineType(types: !3533)
!3533 = !{!198, !3534, !7}
!3534 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3535, size: 32)
!3535 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "platform_device", file: !3531, line: 23, size: 3456, elements: !3536)
!3536 = !{!3537, !3538, !3539, !3540, !3541, !3542, !3557, !3567, !3568, !3571}
!3537 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3535, file: !3531, line: 24, baseType: !157, size: 32)
!3538 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !3535, file: !3531, line: 25, baseType: !198, size: 32, offset: 32)
!3539 = !DIDerivedType(tag: DW_TAG_member, name: "id_auto", scope: !3535, file: !3531, line: 26, baseType: !186, size: 8, offset: 64)
!3540 = !DIDerivedType(tag: DW_TAG_member, name: "dev", scope: !3535, file: !3531, line: 27, baseType: !3143, size: 3136, offset: 128)
!3541 = !DIDerivedType(tag: DW_TAG_member, name: "num_resources", scope: !3535, file: !3531, line: 28, baseType: !163, size: 32, offset: 3264)
!3542 = !DIDerivedType(tag: DW_TAG_member, name: "resource", scope: !3535, file: !3531, line: 29, baseType: !3543, size: 32, offset: 3296)
!3543 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3544, size: 32)
!3544 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "resource", file: !3545, line: 19, size: 256, elements: !3546)
!3545 = !DIFile(filename: "./include/linux/ioport.h", directory: "/home/swb/ldr-linux")
!3546 = !{!3547, !3550, !3551, !3552, !3553, !3554, !3555, !3556}
!3547 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !3544, file: !3545, line: 20, baseType: !3548, size: 32)
!3548 = !DIDerivedType(tag: DW_TAG_typedef, name: "resource_size_t", file: !144, line: 167, baseType: !3549)
!3549 = !DIDerivedType(tag: DW_TAG_typedef, name: "phys_addr_t", file: !144, line: 164, baseType: !163)
!3550 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !3544, file: !3545, line: 21, baseType: !3548, size: 32, offset: 32)
!3551 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3544, file: !3545, line: 22, baseType: !157, size: 32, offset: 64)
!3552 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3544, file: !3545, line: 23, baseType: !259, size: 32, offset: 96)
!3553 = !DIDerivedType(tag: DW_TAG_member, name: "desc", scope: !3544, file: !3545, line: 24, baseType: !259, size: 32, offset: 128)
!3554 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !3544, file: !3545, line: 25, baseType: !3543, size: 32, offset: 160)
!3555 = !DIDerivedType(tag: DW_TAG_member, name: "sibling", scope: !3544, file: !3545, line: 25, baseType: !3543, size: 32, offset: 192)
!3556 = !DIDerivedType(tag: DW_TAG_member, name: "child", scope: !3544, file: !3545, line: 25, baseType: !3543, size: 32, offset: 224)
!3557 = !DIDerivedType(tag: DW_TAG_member, name: "id_entry", scope: !3535, file: !3531, line: 31, baseType: !3558, size: 32, offset: 3328)
!3558 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3559, size: 32)
!3559 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3560)
!3560 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "platform_device_id", file: !3250, line: 514, size: 192, elements: !3561)
!3561 = !{!3562, !3566}
!3562 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3560, file: !3250, line: 515, baseType: !3563, size: 160)
!3563 = !DICompositeType(tag: DW_TAG_array_type, baseType: !159, size: 160, elements: !3564)
!3564 = !{!3565}
!3565 = !DISubrange(count: 20)
!3566 = !DIDerivedType(tag: DW_TAG_member, name: "driver_data", scope: !3560, file: !3250, line: 516, baseType: !3269, size: 32, offset: 160)
!3567 = !DIDerivedType(tag: DW_TAG_member, name: "driver_override", scope: !3535, file: !3531, line: 32, baseType: !254, size: 32, offset: 3360)
!3568 = !DIDerivedType(tag: DW_TAG_member, name: "mfd_cell", scope: !3535, file: !3531, line: 35, baseType: !3569, size: 32, offset: 3392)
!3569 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3570, size: 32)
!3570 = !DICompositeType(tag: DW_TAG_structure_type, name: "mfd_cell", file: !3531, line: 20, flags: DIFlagFwdDecl)
!3571 = !DIDerivedType(tag: DW_TAG_member, name: "archdata", scope: !3535, file: !3531, line: 38, baseType: !3572, offset: 3424)
!3572 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "pdev_archdata", file: !3465, line: 28, elements: !1022)
!3573 = !DISubprogram(name: "regmap_read", scope: !3527, file: !3527, line: 810, type: !3574, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3574 = !DISubroutineType(types: !3575)
!3575 = !{!198, !149, !7, !2142}
!3576 = !DISubprogram(name: "cpufreq_cpu_get", scope: !92, file: !92, line: 164, type: !3577, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3577 = !DISubroutineType(types: !3578)
!3578 = !{!3579, !7}
!3579 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3580, size: 32)
!3580 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cpufreq_policy", file: !92, line: 65, size: 2048, elements: !3581)
!3581 = !{!3582, !3583, !3584, !3585, !3586, !3587, !3591, !3597, !3598, !3599, !3600, !3601, !3602, !3603, !3604, !3631, !3632, !3633, !3634, !3639, !3646, !3647, !3648, !3649, !3650, !3651, !3652, !3653, !3654, !3655, !3656, !3657, !3658, !3659, !3660, !3661, !3664}
!3582 = !DIDerivedType(tag: DW_TAG_member, name: "cpus", scope: !3580, file: !92, line: 67, baseType: !1941, size: 32)
!3583 = !DIDerivedType(tag: DW_TAG_member, name: "related_cpus", scope: !3580, file: !92, line: 68, baseType: !1941, size: 32, offset: 32)
!3584 = !DIDerivedType(tag: DW_TAG_member, name: "real_cpus", scope: !3580, file: !92, line: 69, baseType: !1941, size: 32, offset: 64)
!3585 = !DIDerivedType(tag: DW_TAG_member, name: "shared_type", scope: !3580, file: !92, line: 71, baseType: !7, size: 32, offset: 96)
!3586 = !DIDerivedType(tag: DW_TAG_member, name: "cpu", scope: !3580, file: !92, line: 73, baseType: !7, size: 32, offset: 128)
!3587 = !DIDerivedType(tag: DW_TAG_member, name: "clk", scope: !3580, file: !92, line: 75, baseType: !3588, size: 32, offset: 160)
!3588 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3589, size: 32)
!3589 = !DICompositeType(tag: DW_TAG_structure_type, name: "clk", file: !3590, line: 20, flags: DIFlagFwdDecl)
!3590 = !DIFile(filename: "./include/linux/clk.h", directory: "/home/swb/ldr-linux")
!3591 = !DIDerivedType(tag: DW_TAG_member, name: "cpuinfo", scope: !3580, file: !92, line: 76, baseType: !3592, size: 96, offset: 192)
!3592 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cpufreq_cpuinfo", file: !92, line: 52, size: 96, elements: !3593)
!3593 = !{!3594, !3595, !3596}
!3594 = !DIDerivedType(tag: DW_TAG_member, name: "max_freq", scope: !3592, file: !92, line: 53, baseType: !7, size: 32)
!3595 = !DIDerivedType(tag: DW_TAG_member, name: "min_freq", scope: !3592, file: !92, line: 54, baseType: !7, size: 32, offset: 32)
!3596 = !DIDerivedType(tag: DW_TAG_member, name: "transition_latency", scope: !3592, file: !92, line: 57, baseType: !7, size: 32, offset: 64)
!3597 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !3580, file: !92, line: 78, baseType: !7, size: 32, offset: 288)
!3598 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !3580, file: !92, line: 79, baseType: !7, size: 32, offset: 320)
!3599 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !3580, file: !92, line: 80, baseType: !7, size: 32, offset: 352)
!3600 = !DIDerivedType(tag: DW_TAG_member, name: "restore_freq", scope: !3580, file: !92, line: 82, baseType: !7, size: 32, offset: 384)
!3601 = !DIDerivedType(tag: DW_TAG_member, name: "suspend_freq", scope: !3580, file: !92, line: 83, baseType: !7, size: 32, offset: 416)
!3602 = !DIDerivedType(tag: DW_TAG_member, name: "policy", scope: !3580, file: !92, line: 85, baseType: !7, size: 32, offset: 448)
!3603 = !DIDerivedType(tag: DW_TAG_member, name: "last_policy", scope: !3580, file: !92, line: 86, baseType: !7, size: 32, offset: 480)
!3604 = !DIDerivedType(tag: DW_TAG_member, name: "governor", scope: !3580, file: !92, line: 87, baseType: !3605, size: 32, offset: 512)
!3605 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3606, size: 32)
!3606 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cpufreq_governor", file: !92, line: 508, size: 480, elements: !3607)
!3607 = !{!3608, !3609, !3613, !3617, !3618, !3619, !3620, !3624, !3628, !3629, !3630}
!3608 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3606, file: !92, line: 509, baseType: !1476, size: 128)
!3609 = !DIDerivedType(tag: DW_TAG_member, name: "init", scope: !3606, file: !92, line: 510, baseType: !3610, size: 32, offset: 128)
!3610 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3611, size: 32)
!3611 = !DISubroutineType(types: !3612)
!3612 = !{!198, !3579}
!3613 = !DIDerivedType(tag: DW_TAG_member, name: "exit", scope: !3606, file: !92, line: 511, baseType: !3614, size: 32, offset: 160)
!3614 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3615, size: 32)
!3615 = !DISubroutineType(types: !3616)
!3616 = !{null, !3579}
!3617 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !3606, file: !92, line: 512, baseType: !3610, size: 32, offset: 192)
!3618 = !DIDerivedType(tag: DW_TAG_member, name: "stop", scope: !3606, file: !92, line: 513, baseType: !3614, size: 32, offset: 224)
!3619 = !DIDerivedType(tag: DW_TAG_member, name: "limits", scope: !3606, file: !92, line: 514, baseType: !3614, size: 32, offset: 256)
!3620 = !DIDerivedType(tag: DW_TAG_member, name: "show_setspeed", scope: !3606, file: !92, line: 515, baseType: !3621, size: 32, offset: 288)
!3621 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3622, size: 32)
!3622 = !DISubroutineType(types: !3623)
!3623 = !{!278, !3579, !254}
!3624 = !DIDerivedType(tag: DW_TAG_member, name: "store_setspeed", scope: !3606, file: !92, line: 517, baseType: !3625, size: 32, offset: 320)
!3625 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3626, size: 32)
!3626 = !DISubroutineType(types: !3627)
!3627 = !{!198, !3579, !7}
!3628 = !DIDerivedType(tag: DW_TAG_member, name: "dynamic_switching", scope: !3606, file: !92, line: 520, baseType: !186, size: 8, offset: 352)
!3629 = !DIDerivedType(tag: DW_TAG_member, name: "governor_list", scope: !3606, file: !92, line: 521, baseType: !547, size: 64, offset: 384)
!3630 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3606, file: !92, line: 522, baseType: !571, size: 32, offset: 448)
!3631 = !DIDerivedType(tag: DW_TAG_member, name: "governor_data", scope: !3580, file: !92, line: 88, baseType: !199, size: 32, offset: 544)
!3632 = !DIDerivedType(tag: DW_TAG_member, name: "last_governor", scope: !3580, file: !92, line: 89, baseType: !1476, size: 128, offset: 576)
!3633 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !3580, file: !92, line: 91, baseType: !1983, size: 128, offset: 704)
!3634 = !DIDerivedType(tag: DW_TAG_member, name: "user_policy", scope: !3580, file: !92, line: 94, baseType: !3635, size: 64, offset: 832)
!3635 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cpufreq_user_policy", file: !92, line: 60, size: 64, elements: !3636)
!3636 = !{!3637, !3638}
!3637 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !3635, file: !92, line: 61, baseType: !7, size: 32)
!3638 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !3635, file: !92, line: 62, baseType: !7, size: 32, offset: 32)
!3639 = !DIDerivedType(tag: DW_TAG_member, name: "freq_table", scope: !3580, file: !92, line: 95, baseType: !3640, size: 32, offset: 896)
!3640 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3641, size: 32)
!3641 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cpufreq_frequency_table", file: !92, line: 607, size: 96, elements: !3642)
!3642 = !{!3643, !3644, !3645}
!3643 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3641, file: !92, line: 608, baseType: !7, size: 32)
!3644 = !DIDerivedType(tag: DW_TAG_member, name: "driver_data", scope: !3641, file: !92, line: 609, baseType: !7, size: 32, offset: 32)
!3645 = !DIDerivedType(tag: DW_TAG_member, name: "frequency", scope: !3641, file: !92, line: 610, baseType: !7, size: 32, offset: 64)
!3646 = !DIDerivedType(tag: DW_TAG_member, name: "freq_table_sorted", scope: !3580, file: !92, line: 96, baseType: !91, size: 32, offset: 928)
!3647 = !DIDerivedType(tag: DW_TAG_member, name: "policy_list", scope: !3580, file: !92, line: 98, baseType: !547, size: 64, offset: 960)
!3648 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !3580, file: !92, line: 99, baseType: !584, size: 288, offset: 1024)
!3649 = !DIDerivedType(tag: DW_TAG_member, name: "kobj_unregister", scope: !3580, file: !92, line: 100, baseType: !1287, size: 128, offset: 1312)
!3650 = !DIDerivedType(tag: DW_TAG_member, name: "rwsem", scope: !3580, file: !92, line: 110, baseType: !970, size: 192, offset: 1440)
!3651 = !DIDerivedType(tag: DW_TAG_member, name: "fast_switch_possible", scope: !3580, file: !92, line: 120, baseType: !186, size: 8, offset: 1632)
!3652 = !DIDerivedType(tag: DW_TAG_member, name: "fast_switch_enabled", scope: !3580, file: !92, line: 121, baseType: !186, size: 8, offset: 1640)
!3653 = !DIDerivedType(tag: DW_TAG_member, name: "transition_delay_us", scope: !3580, file: !92, line: 128, baseType: !7, size: 32, offset: 1664)
!3654 = !DIDerivedType(tag: DW_TAG_member, name: "dvfs_possible_from_any_cpu", scope: !3580, file: !92, line: 137, baseType: !186, size: 8, offset: 1696)
!3655 = !DIDerivedType(tag: DW_TAG_member, name: "cached_target_freq", scope: !3580, file: !92, line: 140, baseType: !7, size: 32, offset: 1728)
!3656 = !DIDerivedType(tag: DW_TAG_member, name: "cached_resolved_idx", scope: !3580, file: !92, line: 141, baseType: !198, size: 32, offset: 1760)
!3657 = !DIDerivedType(tag: DW_TAG_member, name: "transition_ongoing", scope: !3580, file: !92, line: 144, baseType: !186, size: 8, offset: 1792)
!3658 = !DIDerivedType(tag: DW_TAG_member, name: "transition_lock", scope: !3580, file: !92, line: 145, baseType: !597, size: 32, offset: 1824)
!3659 = !DIDerivedType(tag: DW_TAG_member, name: "transition_wait", scope: !3580, file: !92, line: 146, baseType: !873, size: 96, offset: 1856)
!3660 = !DIDerivedType(tag: DW_TAG_member, name: "transition_task", scope: !3580, file: !92, line: 147, baseType: !979, size: 32, offset: 1952)
!3661 = !DIDerivedType(tag: DW_TAG_member, name: "stats", scope: !3580, file: !92, line: 150, baseType: !3662, size: 32, offset: 1984)
!3662 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3663, size: 32)
!3663 = !DICompositeType(tag: DW_TAG_structure_type, name: "cpufreq_stats", file: !92, line: 150, flags: DIFlagFwdDecl)
!3664 = !DIDerivedType(tag: DW_TAG_member, name: "driver_data", scope: !3580, file: !92, line: 153, baseType: !199, size: 32, offset: 2016)
!3665 = !DISubprogram(name: "cpufreq_cooling_register", scope: !3666, file: !3666, line: 42, type: !3667, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3666 = !DIFile(filename: "./include/linux/cpu_cooling.h", directory: "/home/swb/ldr-linux")
!3667 = !DISubroutineType(types: !3668)
!3668 = !{!3669, !3579}
!3669 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3670, size: 32)
!3670 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "thermal_cooling_device", file: !98, line: 145, size: 3776, elements: !3671)
!3671 = !{!3672, !3673, !3674, !3675, !3676, !3677, !3851, !3852, !3853, !3854}
!3672 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !3670, file: !98, line: 146, baseType: !198, size: 32)
!3673 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3670, file: !98, line: 147, baseType: !3563, size: 160, offset: 32)
!3674 = !DIDerivedType(tag: DW_TAG_member, name: "device", scope: !3670, file: !98, line: 148, baseType: !3143, size: 3136, offset: 192)
!3675 = !DIDerivedType(tag: DW_TAG_member, name: "np", scope: !3670, file: !98, line: 149, baseType: !152, size: 32, offset: 3328)
!3676 = !DIDerivedType(tag: DW_TAG_member, name: "devdata", scope: !3670, file: !98, line: 150, baseType: !199, size: 32, offset: 3360)
!3677 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !3670, file: !98, line: 151, baseType: !3678, size: 32, offset: 3392)
!3678 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3679, size: 32)
!3679 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3680)
!3680 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "thermal_cooling_device_ops", file: !98, line: 133, size: 192, elements: !3681)
!3681 = !{!3682, !3687, !3688, !3692, !3843, !3847}
!3682 = !DIDerivedType(tag: DW_TAG_member, name: "get_max_state", scope: !3680, file: !98, line: 134, baseType: !3683, size: 32)
!3683 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3684, size: 32)
!3684 = !DISubroutineType(types: !3685)
!3685 = !{!198, !3669, !3686}
!3686 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !259, size: 32)
!3687 = !DIDerivedType(tag: DW_TAG_member, name: "get_cur_state", scope: !3680, file: !98, line: 135, baseType: !3683, size: 32, offset: 32)
!3688 = !DIDerivedType(tag: DW_TAG_member, name: "set_cur_state", scope: !3680, file: !98, line: 136, baseType: !3689, size: 32, offset: 64)
!3689 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3690, size: 32)
!3690 = !DISubroutineType(types: !3691)
!3691 = !{!198, !3669, !259}
!3692 = !DIDerivedType(tag: DW_TAG_member, name: "get_requested_power", scope: !3680, file: !98, line: 137, baseType: !3693, size: 32, offset: 96)
!3693 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3694, size: 32)
!3694 = !DISubroutineType(types: !3695)
!3695 = !{!198, !3669, !3696, !1214}
!3696 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3697, size: 32)
!3697 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "thermal_zone_device", file: !98, line: 205, size: 4928, elements: !3698)
!3698 = !{!3699, !3700, !3701, !3702, !3703, !3721, !3722, !3723, !3724, !3725, !3726, !3727, !3728, !3729, !3730, !3731, !3732, !3733, !3734, !3735, !3736, !3788, !3812, !3827, !3828, !3829, !3833, !3834, !3835, !3842}
!3699 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !3697, file: !98, line: 206, baseType: !198, size: 32)
!3700 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3697, file: !98, line: 207, baseType: !3563, size: 160, offset: 32)
!3701 = !DIDerivedType(tag: DW_TAG_member, name: "device", scope: !3697, file: !98, line: 208, baseType: !3143, size: 3136, offset: 192)
!3702 = !DIDerivedType(tag: DW_TAG_member, name: "trips_attribute_group", scope: !3697, file: !98, line: 209, baseType: !3162, size: 160, offset: 3328)
!3703 = !DIDerivedType(tag: DW_TAG_member, name: "trip_temp_attrs", scope: !3697, file: !98, line: 210, baseType: !3704, size: 32, offset: 3488)
!3704 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3705, size: 32)
!3705 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "thermal_attr", file: !98, line: 158, size: 288, elements: !3706)
!3706 = !{!3707, !3720}
!3707 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !3705, file: !98, line: 159, baseType: !3708, size: 128)
!3708 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_attribute", file: !66, line: 551, size: 128, elements: !3709)
!3709 = !{!3710, !3711, !3716}
!3710 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !3708, file: !66, line: 552, baseType: !266, size: 64)
!3711 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !3708, file: !66, line: 553, baseType: !3712, size: 32, offset: 64)
!3712 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3713, size: 32)
!3713 = !DISubroutineType(types: !3714)
!3714 = !{!278, !3146, !3715, !254}
!3715 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3708, size: 32)
!3716 = !DIDerivedType(tag: DW_TAG_member, name: "store", scope: !3708, file: !66, line: 555, baseType: !3717, size: 32, offset: 96)
!3717 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3718, size: 32)
!3718 = !DISubroutineType(types: !3719)
!3719 = !{!278, !3146, !3715, !157, !200}
!3720 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3705, file: !98, line: 160, baseType: !3563, size: 160, offset: 128)
!3721 = !DIDerivedType(tag: DW_TAG_member, name: "trip_type_attrs", scope: !3697, file: !98, line: 211, baseType: !3704, size: 32, offset: 3520)
!3722 = !DIDerivedType(tag: DW_TAG_member, name: "trip_hyst_attrs", scope: !3697, file: !98, line: 212, baseType: !3704, size: 32, offset: 3552)
!3723 = !DIDerivedType(tag: DW_TAG_member, name: "devdata", scope: !3697, file: !98, line: 213, baseType: !199, size: 32, offset: 3584)
!3724 = !DIDerivedType(tag: DW_TAG_member, name: "trips", scope: !3697, file: !98, line: 214, baseType: !198, size: 32, offset: 3616)
!3725 = !DIDerivedType(tag: DW_TAG_member, name: "trips_disabled", scope: !3697, file: !98, line: 215, baseType: !259, size: 32, offset: 3648)
!3726 = !DIDerivedType(tag: DW_TAG_member, name: "passive_delay", scope: !3697, file: !98, line: 216, baseType: !198, size: 32, offset: 3680)
!3727 = !DIDerivedType(tag: DW_TAG_member, name: "polling_delay", scope: !3697, file: !98, line: 217, baseType: !198, size: 32, offset: 3712)
!3728 = !DIDerivedType(tag: DW_TAG_member, name: "temperature", scope: !3697, file: !98, line: 218, baseType: !198, size: 32, offset: 3744)
!3729 = !DIDerivedType(tag: DW_TAG_member, name: "last_temperature", scope: !3697, file: !98, line: 219, baseType: !198, size: 32, offset: 3776)
!3730 = !DIDerivedType(tag: DW_TAG_member, name: "emul_temperature", scope: !3697, file: !98, line: 220, baseType: !198, size: 32, offset: 3808)
!3731 = !DIDerivedType(tag: DW_TAG_member, name: "passive", scope: !3697, file: !98, line: 221, baseType: !198, size: 32, offset: 3840)
!3732 = !DIDerivedType(tag: DW_TAG_member, name: "prev_low_trip", scope: !3697, file: !98, line: 222, baseType: !198, size: 32, offset: 3872)
!3733 = !DIDerivedType(tag: DW_TAG_member, name: "prev_high_trip", scope: !3697, file: !98, line: 223, baseType: !198, size: 32, offset: 3904)
!3734 = !DIDerivedType(tag: DW_TAG_member, name: "forced_passive", scope: !3697, file: !98, line: 224, baseType: !7, size: 32, offset: 3936)
!3735 = !DIDerivedType(tag: DW_TAG_member, name: "need_update", scope: !3697, file: !98, line: 225, baseType: !722, size: 32, offset: 3968)
!3736 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !3697, file: !98, line: 226, baseType: !3737, size: 32, offset: 4000)
!3737 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3738, size: 32)
!3738 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "thermal_zone_device_ops", file: !98, line: 108, size: 480, elements: !3739)
!3739 = !{!3740, !3744, !3745, !3749, !3753, !3758, !3762, !3767, !3771, !3772, !3773, !3774, !3775, !3779, !3784}
!3740 = !DIDerivedType(tag: DW_TAG_member, name: "bind", scope: !3738, file: !98, line: 109, baseType: !3741, size: 32)
!3741 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3742, size: 32)
!3742 = !DISubroutineType(types: !3743)
!3743 = !{!198, !3696, !3669}
!3744 = !DIDerivedType(tag: DW_TAG_member, name: "unbind", scope: !3738, file: !98, line: 111, baseType: !3741, size: 32, offset: 32)
!3745 = !DIDerivedType(tag: DW_TAG_member, name: "get_temp", scope: !3738, file: !98, line: 113, baseType: !3746, size: 32, offset: 64)
!3746 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3747, size: 32)
!3747 = !DISubroutineType(types: !3748)
!3748 = !{!198, !3696, !536}
!3749 = !DIDerivedType(tag: DW_TAG_member, name: "set_trips", scope: !3738, file: !98, line: 114, baseType: !3750, size: 32, offset: 96)
!3750 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3751, size: 32)
!3751 = !DISubroutineType(types: !3752)
!3752 = !{!198, !3696, !198, !198}
!3753 = !DIDerivedType(tag: DW_TAG_member, name: "get_mode", scope: !3738, file: !98, line: 115, baseType: !3754, size: 32, offset: 128)
!3754 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3755, size: 32)
!3755 = !DISubroutineType(types: !3756)
!3756 = !{!198, !3696, !3757}
!3757 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !97, size: 32)
!3758 = !DIDerivedType(tag: DW_TAG_member, name: "set_mode", scope: !3738, file: !98, line: 117, baseType: !3759, size: 32, offset: 160)
!3759 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3760, size: 32)
!3760 = !DISubroutineType(types: !3761)
!3761 = !{!198, !3696, !97}
!3762 = !DIDerivedType(tag: DW_TAG_member, name: "get_trip_type", scope: !3738, file: !98, line: 119, baseType: !3763, size: 32, offset: 192)
!3763 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3764, size: 32)
!3764 = !DISubroutineType(types: !3765)
!3765 = !{!198, !3696, !198, !3766}
!3766 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 32)
!3767 = !DIDerivedType(tag: DW_TAG_member, name: "get_trip_temp", scope: !3738, file: !98, line: 121, baseType: !3768, size: 32, offset: 224)
!3768 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3769, size: 32)
!3769 = !DISubroutineType(types: !3770)
!3770 = !{!198, !3696, !198, !536}
!3771 = !DIDerivedType(tag: DW_TAG_member, name: "set_trip_temp", scope: !3738, file: !98, line: 122, baseType: !3750, size: 32, offset: 256)
!3772 = !DIDerivedType(tag: DW_TAG_member, name: "get_trip_hyst", scope: !3738, file: !98, line: 123, baseType: !3768, size: 32, offset: 288)
!3773 = !DIDerivedType(tag: DW_TAG_member, name: "set_trip_hyst", scope: !3738, file: !98, line: 124, baseType: !3750, size: 32, offset: 320)
!3774 = !DIDerivedType(tag: DW_TAG_member, name: "get_crit_temp", scope: !3738, file: !98, line: 125, baseType: !3746, size: 32, offset: 352)
!3775 = !DIDerivedType(tag: DW_TAG_member, name: "set_emul_temp", scope: !3738, file: !98, line: 126, baseType: !3776, size: 32, offset: 384)
!3776 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3777, size: 32)
!3777 = !DISubroutineType(types: !3778)
!3778 = !{!198, !3696, !198}
!3779 = !DIDerivedType(tag: DW_TAG_member, name: "get_trend", scope: !3738, file: !98, line: 127, baseType: !3780, size: 32, offset: 416)
!3780 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3781, size: 32)
!3781 = !DISubroutineType(types: !3782)
!3782 = !{!198, !3696, !198, !3783}
!3783 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !108, size: 32)
!3784 = !DIDerivedType(tag: DW_TAG_member, name: "notify", scope: !3738, file: !98, line: 129, baseType: !3785, size: 32, offset: 448)
!3785 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3786, size: 32)
!3786 = !DISubroutineType(types: !3787)
!3787 = !{!198, !3696, !198, !102}
!3788 = !DIDerivedType(tag: DW_TAG_member, name: "tzp", scope: !3697, file: !98, line: 227, baseType: !3789, size: 32, offset: 4032)
!3789 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3790, size: 32)
!3790 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "thermal_zone_params", file: !98, line: 294, size: 512, elements: !3791)
!3791 = !{!3792, !3793, !3794, !3795, !3804, !3805, !3806, !3807, !3808, !3809, !3810, !3811}
!3792 = !DIDerivedType(tag: DW_TAG_member, name: "governor_name", scope: !3790, file: !98, line: 295, baseType: !3563, size: 160)
!3793 = !DIDerivedType(tag: DW_TAG_member, name: "no_hwmon", scope: !3790, file: !98, line: 302, baseType: !186, size: 8, offset: 160)
!3794 = !DIDerivedType(tag: DW_TAG_member, name: "num_tbps", scope: !3790, file: !98, line: 304, baseType: !198, size: 32, offset: 192)
!3795 = !DIDerivedType(tag: DW_TAG_member, name: "tbp", scope: !3790, file: !98, line: 305, baseType: !3796, size: 32, offset: 224)
!3796 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3797, size: 32)
!3797 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "thermal_bind_params", file: !98, line: 259, size: 160, elements: !3798)
!3798 = !{!3799, !3800, !3801, !3802, !3803}
!3799 = !DIDerivedType(tag: DW_TAG_member, name: "cdev", scope: !3797, file: !98, line: 260, baseType: !3669, size: 32)
!3800 = !DIDerivedType(tag: DW_TAG_member, name: "weight", scope: !3797, file: !98, line: 271, baseType: !198, size: 32, offset: 32)
!3801 = !DIDerivedType(tag: DW_TAG_member, name: "trip_mask", scope: !3797, file: !98, line: 278, baseType: !198, size: 32, offset: 64)
!3802 = !DIDerivedType(tag: DW_TAG_member, name: "binding_limits", scope: !3797, file: !98, line: 288, baseType: !3686, size: 32, offset: 96)
!3803 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !3797, file: !98, line: 289, baseType: !3741, size: 32, offset: 128)
!3804 = !DIDerivedType(tag: DW_TAG_member, name: "sustainable_power", scope: !3790, file: !98, line: 311, baseType: !163, size: 32, offset: 256)
!3805 = !DIDerivedType(tag: DW_TAG_member, name: "k_po", scope: !3790, file: !98, line: 317, baseType: !2090, size: 32, offset: 288)
!3806 = !DIDerivedType(tag: DW_TAG_member, name: "k_pu", scope: !3790, file: !98, line: 323, baseType: !2090, size: 32, offset: 320)
!3807 = !DIDerivedType(tag: DW_TAG_member, name: "k_i", scope: !3790, file: !98, line: 326, baseType: !2090, size: 32, offset: 352)
!3808 = !DIDerivedType(tag: DW_TAG_member, name: "k_d", scope: !3790, file: !98, line: 329, baseType: !2090, size: 32, offset: 384)
!3809 = !DIDerivedType(tag: DW_TAG_member, name: "integral_cutoff", scope: !3790, file: !98, line: 332, baseType: !2090, size: 32, offset: 416)
!3810 = !DIDerivedType(tag: DW_TAG_member, name: "slope", scope: !3790, file: !98, line: 338, baseType: !198, size: 32, offset: 448)
!3811 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !3790, file: !98, line: 343, baseType: !198, size: 32, offset: 480)
!3812 = !DIDerivedType(tag: DW_TAG_member, name: "governor", scope: !3697, file: !98, line: 228, baseType: !3813, size: 32, offset: 4064)
!3813 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3814, size: 32)
!3814 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "thermal_governor", file: !98, line: 250, size: 320, elements: !3815)
!3815 = !{!3816, !3817, !3821, !3825, !3826}
!3816 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !3814, file: !98, line: 251, baseType: !3563, size: 160)
!3817 = !DIDerivedType(tag: DW_TAG_member, name: "bind_to_tz", scope: !3814, file: !98, line: 252, baseType: !3818, size: 32, offset: 160)
!3818 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3819, size: 32)
!3819 = !DISubroutineType(types: !3820)
!3820 = !{!198, !3696}
!3821 = !DIDerivedType(tag: DW_TAG_member, name: "unbind_from_tz", scope: !3814, file: !98, line: 253, baseType: !3822, size: 32, offset: 192)
!3822 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3823, size: 32)
!3823 = !DISubroutineType(types: !3824)
!3824 = !{null, !3696}
!3825 = !DIDerivedType(tag: DW_TAG_member, name: "throttle", scope: !3814, file: !98, line: 254, baseType: !3776, size: 32, offset: 224)
!3826 = !DIDerivedType(tag: DW_TAG_member, name: "governor_list", scope: !3814, file: !98, line: 255, baseType: !547, size: 64, offset: 256)
!3827 = !DIDerivedType(tag: DW_TAG_member, name: "governor_data", scope: !3697, file: !98, line: 229, baseType: !199, size: 32, offset: 4096)
!3828 = !DIDerivedType(tag: DW_TAG_member, name: "thermal_instances", scope: !3697, file: !98, line: 230, baseType: !547, size: 64, offset: 4128)
!3829 = !DIDerivedType(tag: DW_TAG_member, name: "ida", scope: !3697, file: !98, line: 231, baseType: !3830, size: 64, offset: 4192)
!3830 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ida", file: !758, line: 240, size: 64, elements: !3831)
!3831 = !{!3832}
!3832 = !DIDerivedType(tag: DW_TAG_member, name: "ida_rt", scope: !3830, file: !758, line: 241, baseType: !761, size: 64)
!3833 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3697, file: !98, line: 232, baseType: !815, size: 160, offset: 4256)
!3834 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !3697, file: !98, line: 233, baseType: !547, size: 64, offset: 4416)
!3835 = !DIDerivedType(tag: DW_TAG_member, name: "poll_queue", scope: !3697, file: !98, line: 234, baseType: !3836, size: 384, offset: 4480)
!3836 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "delayed_work", file: !1984, line: 114, size: 384, elements: !3837)
!3837 = !{!3838, !3839, !3840, !3841}
!3838 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !3836, file: !1984, line: 115, baseType: !1983, size: 128)
!3839 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !3836, file: !1984, line: 116, baseType: !3344, size: 192, offset: 128)
!3840 = !DIDerivedType(tag: DW_TAG_member, name: "wq", scope: !3836, file: !1984, line: 119, baseType: !2731, size: 32, offset: 320)
!3841 = !DIDerivedType(tag: DW_TAG_member, name: "cpu", scope: !3836, file: !1984, line: 120, baseType: !198, size: 32, offset: 352)
!3842 = !DIDerivedType(tag: DW_TAG_member, name: "notify_event", scope: !3697, file: !98, line: 235, baseType: !115, size: 32, offset: 4864)
!3843 = !DIDerivedType(tag: DW_TAG_member, name: "state2power", scope: !3680, file: !98, line: 139, baseType: !3844, size: 32, offset: 128)
!3844 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3845, size: 32)
!3845 = !DISubroutineType(types: !3846)
!3846 = !{!198, !3669, !3696, !259, !1214}
!3847 = !DIDerivedType(tag: DW_TAG_member, name: "power2state", scope: !3680, file: !98, line: 141, baseType: !3848, size: 32, offset: 160)
!3848 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3849, size: 32)
!3849 = !DISubroutineType(types: !3850)
!3850 = !{!198, !3669, !3696, !163, !3686}
!3851 = !DIDerivedType(tag: DW_TAG_member, name: "updated", scope: !3670, file: !98, line: 152, baseType: !186, size: 8, offset: 3424)
!3852 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !3670, file: !98, line: 153, baseType: !815, size: 160, offset: 3456)
!3853 = !DIDerivedType(tag: DW_TAG_member, name: "thermal_instances", scope: !3670, file: !98, line: 154, baseType: !547, size: 64, offset: 3616)
!3854 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !3670, file: !98, line: 155, baseType: !547, size: 64, offset: 3680)
!3855 = !DISubprogram(name: "devfreq_cooling_register", scope: !3856, file: !3856, line: 18, type: !3857, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3856 = !DIFile(filename: "./include/linux/device_cooling.h", directory: "/home/swb/ldr-linux")
!3857 = !DISubroutineType(types: !3858)
!3858 = !{!3669}
!3859 = !DISubprogram(name: "cpufreq_cooling_unregister", scope: !3666, file: !3666, line: 85, type: !3860, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3860 = !DISubroutineType(types: !3861)
!3861 = !{null, !3669}
!3862 = !DISubprogram(name: "devm_clk_get", scope: !3590, file: !3590, line: 316, type: !3863, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3863 = !DISubroutineType(types: !3864)
!3864 = !{!3588, !3146, !157}
!3865 = !DISubprogram(name: "cpufreq_cpu_put", scope: !92, file: !92, line: 165, type: !3615, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3866 = !DISubprogram(name: "devfreq_cooling_unregister", scope: !3856, file: !3856, line: 19, type: !3860, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3867 = !DISubprogram(name: "thermal_zone_device_register", scope: !98, file: !98, line: 444, type: !3868, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3868 = !DISubroutineType(types: !3869)
!3869 = !{!3696, !157, !198, !198, !199, !3737, !3789, !198, !198}
!3870 = !DISubprogram(name: "_dev_info", scope: !66, file: !66, line: 1295, type: !3139, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3871 = !DISubprogram(name: "devm_request_threaded_irq", scope: !3872, file: !3872, line: 175, type: !3873, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3872 = !DIFile(filename: "./include/linux/interrupt.h", directory: "/home/swb/ldr-linux")
!3873 = !DISubroutineType(types: !3874)
!3874 = !{!198, !3146, !7, !3875, !3875, !259, !157, !199}
!3875 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3876, size: 32)
!3876 = !DISubroutineType(types: !3877)
!3877 = !{!136, !198, !199}
!3878 = !DISubprogram(name: "thermal_zone_device_unregister", scope: !98, file: !98, line: 447, type: !3823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3879 = !DISubprogram(name: "register_busfreq_notifier", scope: !3880, file: !3880, line: 50, type: !3881, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3880 = !DIFile(filename: "./include/linux/busfreq-imx.h", directory: "/home/swb/ldr-linux")
!3881 = !DISubroutineType(types: !3882)
!3882 = !{!198, !3883}
!3883 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3884, size: 32)
!3884 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "notifier_block", file: !3885, line: 56, size: 96, elements: !3886)
!3885 = !DIFile(filename: "./include/linux/notifier.h", directory: "/home/swb/ldr-linux")
!3886 = !{!3887, !3892, !3893}
!3887 = !DIDerivedType(tag: DW_TAG_member, name: "notifier_call", scope: !3884, file: !3885, line: 57, baseType: !3888, size: 32)
!3888 = !DIDerivedType(tag: DW_TAG_typedef, name: "notifier_fn_t", file: !3885, line: 53, baseType: !3889)
!3889 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3890, size: 32)
!3890 = !DISubroutineType(types: !3891)
!3891 = !{!198, !3883, !259, !199}
!3892 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !3884, file: !3885, line: 58, baseType: !3883, size: 32, offset: 32)
!3893 = !DIDerivedType(tag: DW_TAG_member, name: "priority", scope: !3884, file: !3885, line: 59, baseType: !198, size: 32, offset: 64)
!3894 = !DISubprogram(name: "devm_kmalloc", scope: !66, file: !66, line: 654, type: !3895, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3895 = !DISubroutineType(types: !3896)
!3896 = !{!199, !3146, !7, !7}
!3897 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3898, size: 32)
!3898 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !144, line: 112, baseType: !515)
!3899 = !DISubprogram(name: "clk_prepare", scope: !3590, file: !3590, line: 202, type: !3900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3900 = !DISubroutineType(types: !3901)
!3901 = !{!198, !3588}
!3902 = !DISubprogram(name: "clk_enable", scope: !3590, file: !3590, line: 345, type: !3900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3903 = !DISubprogram(name: "clk_unprepare", scope: !3590, file: !3590, line: 229, type: !3904, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3904 = !DISubroutineType(types: !3905)
!3905 = !{null, !3588}
!3906 = !DISubprogram(name: "thermal_zone_bind_cooling_device", scope: !98, file: !98, line: 449, type: !3907, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3907 = !DISubroutineType(types: !3908)
!3908 = !{!198, !3696, !198, !3669, !259, !259, !7}
!3909 = !DISubprogram(name: "thermal_zone_unbind_cooling_device", scope: !98, file: !98, line: 453, type: !3910, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3910 = !DISubroutineType(types: !3911)
!3911 = !{!198, !3696, !198, !3669}
!3912 = !DISubprogram(name: "mutex_lock", scope: !816, file: !816, line: 177, type: !3913, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3913 = !DISubroutineType(types: !3914)
!3914 = !{null, !3915}
!3915 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !815, size: 32)
!3916 = !DISubprogram(name: "msleep", scope: !3917, file: !3917, line: 58, type: !3918, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3917 = !DIFile(filename: "./include/linux/delay.h", directory: "/home/swb/ldr-linux")
!3918 = !DISubroutineType(types: !3919)
!3919 = !{null, !7}
!3920 = !DISubprogram(name: "usleep_range", scope: !3917, file: !3917, line: 60, type: !3921, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3921 = !DISubroutineType(types: !3922)
!3922 = !{null, !259, !259}
!3923 = !DISubprogram(name: "mutex_unlock", scope: !816, file: !816, line: 196, type: !3913, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3924 = !DISubprogram(name: "enable_irq", scope: !3872, file: !3872, line: 217, type: !3918, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3925 = !DISubprogram(name: "disable_irq", scope: !3872, file: !3872, line: 215, type: !3918, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3926 = !DISubprogram(name: "thermal_zone_device_update", scope: !98, file: !98, line: 455, type: !3927, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3927 = !DISubroutineType(types: !3928)
!3928 = !{null, !3696, !115}
!3929 = !DISubprogram(name: "clk_disable", scope: !3590, file: !3590, line: 373, type: !3904, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3930 = !DISubprogram(name: "disable_irq_nosync", scope: !3872, file: !3872, line: 213, type: !3918, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3931 = !DISubprogram(name: "unregister_busfreq_notifier", scope: !3880, file: !3880, line: 51, type: !3881, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3932 = !DISubprogram(name: "platform_driver_unregister", scope: !3531, file: !3531, line: 201, type: !3933, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !1022)
!3933 = !DISubroutineType(types: !3934)
!3934 = !{null, !3935}
!3935 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3936, size: 32)
!3936 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "platform_driver", file: !3531, line: 180, size: 736, elements: !3937)
!3937 = !{!3938, !3942, !3943, !3947, !3951, !3952, !3953, !3954}
!3938 = !DIDerivedType(tag: DW_TAG_member, name: "probe", scope: !3936, file: !3531, line: 181, baseType: !3939, size: 32)
!3939 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3940, size: 32)
!3940 = !DISubroutineType(types: !3941)
!3941 = !{!198, !3534}
!3942 = !DIDerivedType(tag: DW_TAG_member, name: "remove", scope: !3936, file: !3531, line: 182, baseType: !3939, size: 32, offset: 32)
!3943 = !DIDerivedType(tag: DW_TAG_member, name: "shutdown", scope: !3936, file: !3531, line: 183, baseType: !3944, size: 32, offset: 64)
!3944 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3945, size: 32)
!3945 = !DISubroutineType(types: !3946)
!3946 = !{null, !3534}
!3947 = !DIDerivedType(tag: DW_TAG_member, name: "suspend", scope: !3936, file: !3531, line: 184, baseType: !3948, size: 32, offset: 96)
!3948 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3949, size: 32)
!3949 = !DISubroutineType(types: !3950)
!3950 = !{!198, !3534, !3279}
!3951 = !DIDerivedType(tag: DW_TAG_member, name: "resume", scope: !3936, file: !3531, line: 185, baseType: !3939, size: 32, offset: 128)
!3952 = !DIDerivedType(tag: DW_TAG_member, name: "driver", scope: !3936, file: !3531, line: 186, baseType: !3238, size: 512, offset: 160)
!3953 = !DIDerivedType(tag: DW_TAG_member, name: "id_table", scope: !3936, file: !3531, line: 187, baseType: !3558, size: 32, offset: 672)
!3954 = !DIDerivedType(tag: DW_TAG_member, name: "prevent_deferred_probe", scope: !3936, file: !3531, line: 188, baseType: !186, size: 8, offset: 704)
!3955 = !{!3956, !3961, !3966, !0, !3971, !3974, !3998, !4000, !4002, !4004, !4038, !4040, !4042, !4044, !4046, !4048}
!3956 = !DIGlobalVariableExpression(var: !3957, expr: !DIExpression())
!3957 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_author20", scope: !2, file: !126, line: 1035, type: !3958, isLocal: true, isDefinition: true, align: 8)
!3958 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 296, elements: !3959)
!3959 = !{!3960}
!3960 = !DISubrange(count: 37)
!3961 = !DIGlobalVariableExpression(var: !3962, expr: !DIExpression())
!3962 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_description21", scope: !2, file: !126, line: 1036, type: !3963, isLocal: true, isDefinition: true, align: 8)
!3963 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 408, elements: !3964)
!3964 = !{!3965}
!3965 = !DISubrange(count: 51)
!3966 = !DIGlobalVariableExpression(var: !3967, expr: !DIExpression())
!3967 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_license22", scope: !2, file: !126, line: 1037, type: !3968, isLocal: true, isDefinition: true, align: 8)
!3968 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 120, elements: !3969)
!3969 = !{!3970}
!3970 = !DISubrange(count: 15)
!3971 = !DIGlobalVariableExpression(var: !3972, expr: !DIExpression())
!3972 = distinct !DIGlobalVariable(name: "of_imx_thermal_match", scope: !2, file: !126, line: 695, type: !3973, isLocal: true, isDefinition: true)
!3973 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3248, size: 6272, elements: !1104)
!3974 = !DIGlobalVariableExpression(var: !3975, expr: !DIExpression())
!3975 = distinct !DIGlobalVariable(name: "thermal_imx6q_data", scope: !2, file: !126, line: 145, type: !3976, isLocal: true, isDefinition: true)
!3976 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "thermal_soc_data", file: !126, line: 116, size: 640, elements: !3977)
!3977 = !{!3978, !3979, !3980, !3981, !3982, !3983, !3984, !3985, !3986, !3987, !3988, !3989, !3990, !3991, !3992, !3993, !3994, !3995, !3996, !3997}
!3978 = !DIDerivedType(tag: DW_TAG_member, name: "sensor_ctrl", scope: !3976, file: !126, line: 117, baseType: !163, size: 32)
!3979 = !DIDerivedType(tag: DW_TAG_member, name: "power_down_mask", scope: !3976, file: !126, line: 118, baseType: !163, size: 32, offset: 32)
!3980 = !DIDerivedType(tag: DW_TAG_member, name: "measure_temp_mask", scope: !3976, file: !126, line: 119, baseType: !163, size: 32, offset: 64)
!3981 = !DIDerivedType(tag: DW_TAG_member, name: "measure_freq_ctrl", scope: !3976, file: !126, line: 121, baseType: !163, size: 32, offset: 96)
!3982 = !DIDerivedType(tag: DW_TAG_member, name: "measure_freq_mask", scope: !3976, file: !126, line: 122, baseType: !163, size: 32, offset: 128)
!3983 = !DIDerivedType(tag: DW_TAG_member, name: "measure_freq_shift", scope: !3976, file: !126, line: 123, baseType: !163, size: 32, offset: 160)
!3984 = !DIDerivedType(tag: DW_TAG_member, name: "temp_data", scope: !3976, file: !126, line: 125, baseType: !163, size: 32, offset: 192)
!3985 = !DIDerivedType(tag: DW_TAG_member, name: "temp_value_mask", scope: !3976, file: !126, line: 126, baseType: !163, size: 32, offset: 224)
!3986 = !DIDerivedType(tag: DW_TAG_member, name: "temp_value_shift", scope: !3976, file: !126, line: 127, baseType: !163, size: 32, offset: 256)
!3987 = !DIDerivedType(tag: DW_TAG_member, name: "temp_valid_mask", scope: !3976, file: !126, line: 128, baseType: !163, size: 32, offset: 288)
!3988 = !DIDerivedType(tag: DW_TAG_member, name: "panic_alarm_ctrl", scope: !3976, file: !126, line: 130, baseType: !163, size: 32, offset: 320)
!3989 = !DIDerivedType(tag: DW_TAG_member, name: "panic_alarm_mask", scope: !3976, file: !126, line: 131, baseType: !163, size: 32, offset: 352)
!3990 = !DIDerivedType(tag: DW_TAG_member, name: "panic_alarm_shift", scope: !3976, file: !126, line: 132, baseType: !163, size: 32, offset: 384)
!3991 = !DIDerivedType(tag: DW_TAG_member, name: "high_alarm_ctrl", scope: !3976, file: !126, line: 134, baseType: !163, size: 32, offset: 416)
!3992 = !DIDerivedType(tag: DW_TAG_member, name: "high_alarm_mask", scope: !3976, file: !126, line: 135, baseType: !163, size: 32, offset: 448)
!3993 = !DIDerivedType(tag: DW_TAG_member, name: "high_alarm_shift", scope: !3976, file: !126, line: 136, baseType: !163, size: 32, offset: 480)
!3994 = !DIDerivedType(tag: DW_TAG_member, name: "low_alarm_ctrl", scope: !3976, file: !126, line: 138, baseType: !163, size: 32, offset: 512)
!3995 = !DIDerivedType(tag: DW_TAG_member, name: "low_alarm_mask", scope: !3976, file: !126, line: 139, baseType: !163, size: 32, offset: 544)
!3996 = !DIDerivedType(tag: DW_TAG_member, name: "low_alarm_shift", scope: !3976, file: !126, line: 140, baseType: !163, size: 32, offset: 576)
!3997 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !3976, file: !126, line: 142, baseType: !163, size: 32, offset: 608)
!3998 = !DIGlobalVariableExpression(var: !3999, expr: !DIExpression())
!3999 = distinct !DIGlobalVariable(name: "thermal_imx6sx_data", scope: !2, file: !126, line: 166, type: !3976, isLocal: true, isDefinition: true)
!4000 = !DIGlobalVariableExpression(var: !4001, expr: !DIExpression())
!4001 = distinct !DIGlobalVariable(name: "thermal_imx7d_data", scope: !2, file: !126, line: 191, type: !3976, isLocal: true, isDefinition: true)
!4002 = !DIGlobalVariableExpression(var: !4003, expr: !DIExpression())
!4003 = distinct !DIGlobalVariable(name: "imx_thermal", scope: !2, file: !126, line: 1024, type: !3936, isLocal: true, isDefinition: true)
!4004 = !DIGlobalVariableExpression(var: !4005, expr: !DIExpression())
!4005 = distinct !DIGlobalVariable(name: "__key", scope: !4006, file: !126, line: 874, type: !2241, isLocal: true, isDefinition: true)
!4006 = distinct !DISubprogram(name: "imx_thermal_probe", scope: !126, file: !126, line: 749, type: !3940, scopeLine: 750, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4007)
!4007 = !{!4008, !4009, !4034, !4035, !4036, !4037}
!4008 = !DILocalVariable(name: "pdev", arg: 1, scope: !4006, file: !126, line: 749, type: !3534)
!4009 = !DILocalVariable(name: "data", scope: !4006, file: !126, line: 751, type: !4010)
!4010 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4011, size: 32)
!4011 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "imx_thermal_data", file: !126, line: 221, size: 736, elements: !4012)
!4012 = !{!4013, !4014, !4015, !4017, !4018, !4019, !4020, !4021, !4022, !4023, !4024, !4025, !4026, !4027, !4028, !4029, !4030, !4033}
!4013 = !DIDerivedType(tag: DW_TAG_member, name: "policy", scope: !4011, file: !126, line: 222, baseType: !3579, size: 32)
!4014 = !DIDerivedType(tag: DW_TAG_member, name: "tz", scope: !4011, file: !126, line: 223, baseType: !3696, size: 32, offset: 32)
!4015 = !DIDerivedType(tag: DW_TAG_member, name: "cdev", scope: !4011, file: !126, line: 224, baseType: !4016, size: 64, offset: 64)
!4016 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3669, size: 64, elements: !520)
!4017 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !4011, file: !126, line: 225, baseType: !97, size: 32, offset: 128)
!4018 = !DIDerivedType(tag: DW_TAG_member, name: "tempmon", scope: !4011, file: !126, line: 226, baseType: !149, size: 32, offset: 160)
!4019 = !DIDerivedType(tag: DW_TAG_member, name: "c1", scope: !4011, file: !126, line: 227, baseType: !163, size: 32, offset: 192)
!4020 = !DIDerivedType(tag: DW_TAG_member, name: "c2", scope: !4011, file: !126, line: 227, baseType: !163, size: 32, offset: 224)
!4021 = !DIDerivedType(tag: DW_TAG_member, name: "temp_passive", scope: !4011, file: !126, line: 228, baseType: !198, size: 32, offset: 256)
!4022 = !DIDerivedType(tag: DW_TAG_member, name: "temp_critical", scope: !4011, file: !126, line: 229, baseType: !198, size: 32, offset: 288)
!4023 = !DIDerivedType(tag: DW_TAG_member, name: "temp_max", scope: !4011, file: !126, line: 230, baseType: !198, size: 32, offset: 320)
!4024 = !DIDerivedType(tag: DW_TAG_member, name: "alarm_temp", scope: !4011, file: !126, line: 231, baseType: !198, size: 32, offset: 352)
!4025 = !DIDerivedType(tag: DW_TAG_member, name: "last_temp", scope: !4011, file: !126, line: 232, baseType: !198, size: 32, offset: 384)
!4026 = !DIDerivedType(tag: DW_TAG_member, name: "irq_enabled", scope: !4011, file: !126, line: 233, baseType: !186, size: 8, offset: 416)
!4027 = !DIDerivedType(tag: DW_TAG_member, name: "irq", scope: !4011, file: !126, line: 234, baseType: !198, size: 32, offset: 448)
!4028 = !DIDerivedType(tag: DW_TAG_member, name: "thermal_clk", scope: !4011, file: !126, line: 235, baseType: !3588, size: 32, offset: 480)
!4029 = !DIDerivedType(tag: DW_TAG_member, name: "mutex", scope: !4011, file: !126, line: 236, baseType: !815, size: 160, offset: 512)
!4030 = !DIDerivedType(tag: DW_TAG_member, name: "socdata", scope: !4011, file: !126, line: 237, baseType: !4031, size: 32, offset: 672)
!4031 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4032, size: 32)
!4032 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3976)
!4033 = !DIDerivedType(tag: DW_TAG_member, name: "temp_grade", scope: !4011, file: !126, line: 238, baseType: !157, size: 32, offset: 704)
!4034 = !DILocalVariable(name: "map", scope: !4006, file: !126, line: 752, type: !149)
!4035 = !DILocalVariable(name: "measure_freq", scope: !4006, file: !126, line: 753, type: !198)
!4036 = !DILocalVariable(name: "ret", scope: !4006, file: !126, line: 754, type: !198)
!4037 = !DILocalVariable(name: "revision", scope: !4006, file: !126, line: 754, type: !198)
!4038 = !DIGlobalVariableExpression(var: !4039, expr: !DIExpression())
!4039 = distinct !DIGlobalVariable(name: "imx_thermal_data", scope: !2, file: !126, line: 241, type: !4010, isLocal: true, isDefinition: true)
!4040 = !DIGlobalVariableExpression(var: !4041, expr: !DIExpression())
!4041 = distinct !DIGlobalVariable(name: "skip_finish_check", scope: !2, file: !126, line: 242, type: !198, isLocal: true, isDefinition: true)
!4042 = !DIGlobalVariableExpression(var: !4043, expr: !DIExpression())
!4043 = distinct !DIGlobalVariable(name: "imx_tz_ops", scope: !2, file: !126, line: 532, type: !3738, isLocal: true, isDefinition: true)
!4044 = !DIGlobalVariableExpression(var: !4045, expr: !DIExpression())
!4045 = distinct !DIGlobalVariable(name: "thermal_notifier", scope: !2, file: !126, line: 745, type: !3884, isLocal: true, isDefinition: true)
!4046 = !DIGlobalVariableExpression(var: !4047, expr: !DIExpression())
!4047 = distinct !DIGlobalVariable(name: "imx_thermal_pm_ops", scope: !2, file: !126, line: 1021, type: !3193, isLocal: true, isDefinition: true)
!4048 = !DIGlobalVariableExpression(var: !4049, expr: !DIExpression())
!4049 = distinct !DIGlobalVariable(name: "imx7_lpsr_save", scope: !2, file: !126, line: 245, type: !4050, isLocal: true, isDefinition: true)
!4050 = !DICompositeType(tag: DW_TAG_array_type, baseType: !163, size: 64, elements: !520)
!4051 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 216, elements: !4052)
!4052 = !{!4053}
!4053 = !DISubrange(count: 27)
!4054 = !DIGlobalVariableExpression(var: !4041, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!4055 = !DIGlobalVariableExpression(var: !4056, expr: !DIExpression())
!4056 = distinct !DIGlobalVariable(name: "__this_module", scope: !4057, file: !4063, line: 8, type: !4105, isLocal: false, isDefinition: true)
!4057 = distinct !DICompileUnit(language: DW_LANG_C89, file: !4058, producer: "clang version 10.0.1 ", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4059, globals: !4060, splitDebugInlining: false, nameTableKind: None)
!4058 = !DIFile(filename: "/home/swb/pdg/arm_drivers/im_thermal_drv.mod.c", directory: "/home/swb/ldr-linux")
!4059 = !{!12, !5}
!4060 = !{!4061, !4065, !4055, !4068, !4078, !4081, !4084, !4089, !4094, !4099, !4101, !4103}
!4061 = !DIGlobalVariableExpression(var: !4062, expr: !DIExpression())
!4062 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_vermagic8", scope: !4057, file: !4063, line: 5, type: !4064, isLocal: true, isDefinition: true, align: 8)
!4063 = !DIFile(filename: "pdg/arm_drivers/im_thermal_drv.mod.c", directory: "/home/swb")
!4064 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 512, elements: !783)
!4065 = !DIGlobalVariableExpression(var: !4066, expr: !DIExpression())
!4066 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_name9", scope: !4057, file: !4063, line: 6, type: !4067, isLocal: true, isDefinition: true, align: 8)
!4067 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 160, elements: !3564)
!4068 = !DIGlobalVariableExpression(var: !4069, expr: !DIExpression())
!4069 = distinct !DIGlobalVariable(name: "____versions", scope: !4057, file: !4063, line: 22, type: !4070, isLocal: true, isDefinition: true)
!4070 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4071, size: 19456, elements: !4076)
!4071 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4072)
!4072 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "modversion_info", file: !13, line: 34, size: 512, elements: !4073)
!4073 = !{!4074, !4075}
!4074 = !DIDerivedType(tag: DW_TAG_member, name: "crc", scope: !4072, file: !13, line: 35, baseType: !259, size: 32)
!4075 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4072, file: !13, line: 36, baseType: !577, size: 480, offset: 32)
!4076 = !{!4077}
!4077 = !DISubrange(count: 38)
!4078 = !DIGlobalVariableExpression(var: !4079, expr: !DIExpression())
!4079 = distinct !DIGlobalVariable(name: "__module_depends", scope: !4057, file: !4063, line: 65, type: !4080, isLocal: true, isDefinition: true)
!4080 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 72, elements: !3266)
!4081 = !DIGlobalVariableExpression(var: !4082, expr: !DIExpression())
!4082 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_alias10", scope: !4057, file: !4063, line: 70, type: !4083, isLocal: true, isDefinition: true, align: 8)
!4083 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 256, elements: !650)
!4084 = !DIGlobalVariableExpression(var: !4085, expr: !DIExpression())
!4085 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_alias11", scope: !4057, file: !4063, line: 71, type: !4086, isLocal: true, isDefinition: true, align: 8)
!4086 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 272, elements: !4087)
!4087 = !{!4088}
!4088 = !DISubrange(count: 34)
!4089 = !DIGlobalVariableExpression(var: !4090, expr: !DIExpression())
!4090 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_alias12", scope: !4057, file: !4063, line: 72, type: !4091, isLocal: true, isDefinition: true, align: 8)
!4091 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 264, elements: !4092)
!4092 = !{!4093}
!4093 = !DISubrange(count: 33)
!4094 = !DIGlobalVariableExpression(var: !4095, expr: !DIExpression())
!4095 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_alias13", scope: !4057, file: !4063, line: 73, type: !4096, isLocal: true, isDefinition: true, align: 8)
!4096 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 280, elements: !4097)
!4097 = !{!4098}
!4098 = !DISubrange(count: 35)
!4099 = !DIGlobalVariableExpression(var: !4100, expr: !DIExpression())
!4100 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_alias14", scope: !4057, file: !4063, line: 74, type: !4083, isLocal: true, isDefinition: true, align: 8)
!4101 = !DIGlobalVariableExpression(var: !4102, expr: !DIExpression())
!4102 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_alias15", scope: !4057, file: !4063, line: 75, type: !4086, isLocal: true, isDefinition: true, align: 8)
!4103 = !DIGlobalVariableExpression(var: !4104, expr: !DIExpression())
!4104 = distinct !DIGlobalVariable(name: "__UNIQUE_ID_srcversion16", scope: !4057, file: !4063, line: 77, type: !4096, isLocal: true, isDefinition: true, align: 8)
!4105 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module", file: !13, line: 328, size: 4096, align: 512, elements: !4106)
!4106 = !{!4107, !4108, !4114, !4115, !4457, !4483, !4484, !4485, !4486, !4493, !4494, !4495, !4496, !4543, !4544, !4545, !4546, !4547, !4548, !4549, !4550, !4551, !4552, !4553, !4554, !4571, !4572, !4576, !4577, !4578, !4579, !4585, !4602, !4603, !4604, !4605, !4606, !4607, !4608, !4609, !4610, !4611}
!4107 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !4105, file: !13, line: 329, baseType: !12, size: 32)
!4108 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !4105, file: !13, line: 332, baseType: !4109, size: 64, offset: 32)
!4109 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "list_head", file: !144, line: 185, size: 64, elements: !4110)
!4110 = !{!4111, !4113}
!4111 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !4109, file: !144, line: 186, baseType: !4112, size: 32)
!4112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4109, size: 32)
!4113 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !4109, file: !144, line: 186, baseType: !4112, size: 32, offset: 32)
!4114 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4105, file: !13, line: 335, baseType: !577, size: 480, offset: 96)
!4115 = !DIDerivedType(tag: DW_TAG_member, name: "mkobj", scope: !4105, file: !13, line: 338, baseType: !4116, size: 416, offset: 576)
!4116 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_kobject", file: !13, line: 42, size: 416, elements: !4117)
!4117 = !{!4118, !4447, !4449, !4450, !4451}
!4118 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !4116, file: !13, line: 43, baseType: !4119, size: 288)
!4119 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobject", file: !585, line: 65, size: 288, elements: !4120)
!4120 = !{!4121, !4122, !4123, !4125, !4182, !4228, !4434, !4442, !4443, !4444, !4445, !4446}
!4121 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4119, file: !585, line: 66, baseType: !157, size: 32)
!4122 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !4119, file: !585, line: 67, baseType: !4109, size: 64, offset: 32)
!4123 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !4119, file: !585, line: 68, baseType: !4124, size: 32, offset: 96)
!4124 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4119, size: 32)
!4125 = !DIDerivedType(tag: DW_TAG_member, name: "kset", scope: !4119, file: !585, line: 69, baseType: !4126, size: 32, offset: 128)
!4126 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4127, size: 32)
!4127 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kset", file: !585, line: 189, size: 416, elements: !4128)
!4128 = !{!4129, !4130, !4153, !4154}
!4129 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !4127, file: !585, line: 190, baseType: !4109, size: 64)
!4130 = !DIDerivedType(tag: DW_TAG_member, name: "list_lock", scope: !4127, file: !585, line: 191, baseType: !4131, size: 32, offset: 64)
!4131 = !DIDerivedType(tag: DW_TAG_typedef, name: "spinlock_t", file: !598, line: 76, baseType: !4132)
!4132 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "spinlock", file: !598, line: 64, size: 32, elements: !4133)
!4133 = !{!4134}
!4134 = !DIDerivedType(tag: DW_TAG_member, scope: !4132, file: !598, line: 65, baseType: !4135, size: 32)
!4135 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4132, file: !598, line: 65, size: 32, elements: !4136)
!4136 = !{!4137}
!4137 = !DIDerivedType(tag: DW_TAG_member, name: "rlock", scope: !4135, file: !598, line: 66, baseType: !4138, size: 32)
!4138 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "raw_spinlock", file: !598, line: 20, size: 32, elements: !4139)
!4139 = !{!4140}
!4140 = !DIDerivedType(tag: DW_TAG_member, name: "raw_lock", scope: !4138, file: !598, line: 21, baseType: !4141, size: 32)
!4141 = !DIDerivedType(tag: DW_TAG_typedef, name: "arch_spinlock_t", file: !609, line: 24, baseType: !4142)
!4142 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !609, line: 11, size: 32, elements: !4143)
!4143 = !{!4144}
!4144 = !DIDerivedType(tag: DW_TAG_member, scope: !4142, file: !609, line: 12, baseType: !4145, size: 32)
!4145 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4142, file: !609, line: 12, size: 32, elements: !4146)
!4146 = !{!4147, !4148}
!4147 = !DIDerivedType(tag: DW_TAG_member, name: "slock", scope: !4145, file: !609, line: 13, baseType: !163, size: 32)
!4148 = !DIDerivedType(tag: DW_TAG_member, name: "tickets", scope: !4145, file: !609, line: 22, baseType: !4149, size: 32)
!4149 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__raw_tickets", file: !609, line: 14, size: 32, elements: !4150)
!4150 = !{!4151, !4152}
!4151 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !4149, file: !609, line: 19, baseType: !620, size: 16)
!4152 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !4149, file: !609, line: 20, baseType: !620, size: 16, offset: 16)
!4153 = !DIDerivedType(tag: DW_TAG_member, name: "kobj", scope: !4127, file: !585, line: 192, baseType: !4119, size: 288, offset: 96)
!4154 = !DIDerivedType(tag: DW_TAG_member, name: "uevent_ops", scope: !4127, file: !585, line: 193, baseType: !4155, size: 32, offset: 384)
!4155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4156, size: 32)
!4156 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4157)
!4157 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kset_uevent_ops", file: !585, line: 153, size: 96, elements: !4158)
!4158 = !{!4159, !4164, !4169}
!4159 = !DIDerivedType(tag: DW_TAG_member, name: "filter", scope: !4157, file: !585, line: 154, baseType: !4160, size: 32)
!4160 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4161)
!4161 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4162, size: 32)
!4162 = !DISubroutineType(types: !4163)
!4163 = !{!198, !4126, !4124}
!4164 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4157, file: !585, line: 155, baseType: !4165, size: 32, offset: 32)
!4165 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4166)
!4166 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4167, size: 32)
!4167 = !DISubroutineType(types: !4168)
!4168 = !{!157, !4126, !4124}
!4169 = !DIDerivedType(tag: DW_TAG_member, name: "uevent", scope: !4157, file: !585, line: 156, baseType: !4170, size: 32, offset: 64)
!4170 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4171)
!4171 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4172, size: 32)
!4172 = !DISubroutineType(types: !4173)
!4173 = !{!198, !4126, !4124, !4174}
!4174 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4175, size: 32)
!4175 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_uevent_env", file: !585, line: 145, size: 17568, elements: !4176)
!4176 = !{!4177, !4178, !4179, !4180, !4181}
!4177 = !DIDerivedType(tag: DW_TAG_member, name: "argv", scope: !4175, file: !585, line: 146, baseType: !647, size: 96)
!4178 = !DIDerivedType(tag: DW_TAG_member, name: "envp", scope: !4175, file: !585, line: 147, baseType: !649, size: 1024, offset: 96)
!4179 = !DIDerivedType(tag: DW_TAG_member, name: "envp_idx", scope: !4175, file: !585, line: 148, baseType: !198, size: 32, offset: 1120)
!4180 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !4175, file: !585, line: 149, baseType: !654, size: 16384, offset: 1152)
!4181 = !DIDerivedType(tag: DW_TAG_member, name: "buflen", scope: !4175, file: !585, line: 150, baseType: !198, size: 32, offset: 17536)
!4182 = !DIDerivedType(tag: DW_TAG_member, name: "ktype", scope: !4119, file: !585, line: 70, baseType: !4183, size: 32, offset: 160)
!4183 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4184, size: 32)
!4184 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_type", file: !585, line: 137, size: 160, elements: !4185)
!4185 = !{!4186, !4190, !4208, !4210, !4224}
!4186 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !4184, file: !585, line: 138, baseType: !4187, size: 32)
!4187 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4188, size: 32)
!4188 = !DISubroutineType(types: !4189)
!4189 = !{null, !4124}
!4190 = !DIDerivedType(tag: DW_TAG_member, name: "sysfs_ops", scope: !4184, file: !585, line: 139, baseType: !4191, size: 32, offset: 32)
!4191 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4192, size: 32)
!4192 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4193)
!4193 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sysfs_ops", file: !263, line: 216, size: 64, elements: !4194)
!4194 = !{!4195, !4204}
!4195 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !4193, file: !263, line: 217, baseType: !4196, size: 32)
!4196 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4197, size: 32)
!4197 = !DISubroutineType(types: !4198)
!4198 = !{!278, !4124, !4199, !254}
!4199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4200, size: 32)
!4200 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "attribute", file: !263, line: 30, size: 64, elements: !4201)
!4201 = !{!4202, !4203}
!4202 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4200, file: !263, line: 31, baseType: !157, size: 32)
!4203 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !4200, file: !263, line: 32, baseType: !270, size: 16, offset: 32)
!4204 = !DIDerivedType(tag: DW_TAG_member, name: "store", scope: !4193, file: !263, line: 218, baseType: !4205, size: 32, offset: 32)
!4205 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4206, size: 32)
!4206 = !DISubroutineType(types: !4207)
!4207 = !{!278, !4124, !4199, !157, !200}
!4208 = !DIDerivedType(tag: DW_TAG_member, name: "default_attrs", scope: !4184, file: !585, line: 140, baseType: !4209, size: 32, offset: 64)
!4209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4199, size: 32)
!4210 = !DIDerivedType(tag: DW_TAG_member, name: "child_ns_type", scope: !4184, file: !585, line: 141, baseType: !4211, size: 32, offset: 96)
!4211 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4212, size: 32)
!4212 = !DISubroutineType(types: !4213)
!4213 = !{!4214, !4124}
!4214 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4215, size: 32)
!4215 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4216)
!4216 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kobj_ns_type_operations", file: !6, line: 40, size: 192, elements: !4217)
!4217 = !{!4218, !4219, !4220, !4221, !4222, !4223}
!4218 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !4216, file: !6, line: 41, baseType: !5, size: 32)
!4219 = !DIDerivedType(tag: DW_TAG_member, name: "current_may_mount", scope: !4216, file: !6, line: 42, baseType: !692, size: 32, offset: 32)
!4220 = !DIDerivedType(tag: DW_TAG_member, name: "grab_current_ns", scope: !4216, file: !6, line: 43, baseType: !696, size: 32, offset: 64)
!4221 = !DIDerivedType(tag: DW_TAG_member, name: "netlink_ns", scope: !4216, file: !6, line: 44, baseType: !700, size: 32, offset: 96)
!4222 = !DIDerivedType(tag: DW_TAG_member, name: "initial_ns", scope: !4216, file: !6, line: 45, baseType: !708, size: 32, offset: 128)
!4223 = !DIDerivedType(tag: DW_TAG_member, name: "drop_ns", scope: !4216, file: !6, line: 46, baseType: !391, size: 32, offset: 160)
!4224 = !DIDerivedType(tag: DW_TAG_member, name: "namespace", scope: !4184, file: !585, line: 142, baseType: !4225, size: 32, offset: 128)
!4225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4226, size: 32)
!4226 = !DISubroutineType(types: !4227)
!4227 = !{!703, !4124}
!4228 = !DIDerivedType(tag: DW_TAG_member, name: "sd", scope: !4119, file: !585, line: 71, baseType: !4229, size: 32, offset: 192)
!4229 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4230, size: 32)
!4230 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_node", file: !719, line: 128, size: 704, elements: !4231)
!4231 = !{!4232, !4237, !4238, !4239, !4240, !4247, !4248, !4249, !4421, !4422, !4431, !4432, !4433}
!4232 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !4230, file: !719, line: 129, baseType: !4233, size: 32)
!4233 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_t", file: !144, line: 177, baseType: !4234)
!4234 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !144, line: 175, size: 32, elements: !4235)
!4235 = !{!4236}
!4236 = !DIDerivedType(tag: DW_TAG_member, name: "counter", scope: !4234, file: !144, line: 176, baseType: !198, size: 32)
!4237 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !4230, file: !719, line: 130, baseType: !4233, size: 32, offset: 32)
!4238 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !4230, file: !719, line: 140, baseType: !4229, size: 32, offset: 64)
!4239 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4230, file: !719, line: 141, baseType: !157, size: 32, offset: 96)
!4240 = !DIDerivedType(tag: DW_TAG_member, name: "rb", scope: !4230, file: !719, line: 143, baseType: !4241, size: 96, align: 32, offset: 128)
!4241 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rb_node", file: !731, line: 36, size: 96, align: 32, elements: !4242)
!4242 = !{!4243, !4244, !4246}
!4243 = !DIDerivedType(tag: DW_TAG_member, name: "__rb_parent_color", scope: !4241, file: !731, line: 37, baseType: !259, size: 32)
!4244 = !DIDerivedType(tag: DW_TAG_member, name: "rb_right", scope: !4241, file: !731, line: 38, baseType: !4245, size: 32, offset: 32)
!4245 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4241, size: 32)
!4246 = !DIDerivedType(tag: DW_TAG_member, name: "rb_left", scope: !4241, file: !731, line: 39, baseType: !4245, size: 32, offset: 64)
!4247 = !DIDerivedType(tag: DW_TAG_member, name: "ns", scope: !4230, file: !719, line: 145, baseType: !703, size: 32, offset: 224)
!4248 = !DIDerivedType(tag: DW_TAG_member, name: "hash", scope: !4230, file: !719, line: 146, baseType: !7, size: 32, offset: 256)
!4249 = !DIDerivedType(tag: DW_TAG_member, scope: !4230, file: !719, line: 147, baseType: !4250, size: 192, offset: 320)
!4250 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4230, file: !719, line: 147, size: 192, elements: !4251)
!4251 = !{!4252, !4339, !4343}
!4252 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !4250, file: !719, line: 148, baseType: !4253, size: 96)
!4253 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_dir", file: !719, line: 81, size: 96, elements: !4254)
!4254 = !{!4255, !4256, !4260}
!4255 = !DIDerivedType(tag: DW_TAG_member, name: "subdirs", scope: !4253, file: !719, line: 82, baseType: !259, size: 32)
!4256 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !4253, file: !719, line: 84, baseType: !4257, size: 32, offset: 32)
!4257 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rb_root", file: !731, line: 43, size: 32, elements: !4258)
!4258 = !{!4259}
!4259 = !DIDerivedType(tag: DW_TAG_member, name: "rb_node", scope: !4257, file: !731, line: 44, baseType: !4245, size: 32)
!4260 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !4253, file: !719, line: 90, baseType: !4261, size: 32, offset: 64)
!4261 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4262, size: 32)
!4262 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_root", file: !719, line: 181, size: 384, elements: !4263)
!4263 = !{!4264, !4265, !4266, !4300, !4301, !4332, !4333}
!4264 = !DIDerivedType(tag: DW_TAG_member, name: "kn", scope: !4262, file: !719, line: 183, baseType: !4229, size: 32)
!4265 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4262, file: !719, line: 184, baseType: !7, size: 32, offset: 32)
!4266 = !DIDerivedType(tag: DW_TAG_member, name: "ino_idr", scope: !4262, file: !719, line: 187, baseType: !4267, size: 96, offset: 64)
!4267 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "idr", file: !758, line: 19, size: 96, elements: !4268)
!4268 = !{!4269, !4299}
!4269 = !DIDerivedType(tag: DW_TAG_member, name: "idr_rt", scope: !4267, file: !758, line: 20, baseType: !4270, size: 64)
!4270 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "radix_tree_root", file: !762, line: 112, size: 64, elements: !4271)
!4271 = !{!4272, !4273}
!4272 = !DIDerivedType(tag: DW_TAG_member, name: "gfp_mask", scope: !4270, file: !762, line: 113, baseType: !143, size: 32)
!4273 = !DIDerivedType(tag: DW_TAG_member, name: "rnode", scope: !4270, file: !762, line: 114, baseType: !4274, size: 32, offset: 32)
!4274 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4275, size: 32)
!4275 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "radix_tree_node", file: !762, line: 93, size: 2400, elements: !4276)
!4276 = !{!4277, !4278, !4279, !4280, !4281, !4282, !4284, !4297, !4298}
!4277 = !DIDerivedType(tag: DW_TAG_member, name: "shift", scope: !4275, file: !762, line: 94, baseType: !346, size: 8)
!4278 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !4275, file: !762, line: 95, baseType: !346, size: 8, offset: 8)
!4279 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !4275, file: !762, line: 96, baseType: !346, size: 8, offset: 16)
!4280 = !DIDerivedType(tag: DW_TAG_member, name: "exceptional", scope: !4275, file: !762, line: 97, baseType: !346, size: 8, offset: 24)
!4281 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !4275, file: !762, line: 98, baseType: !4274, size: 32, offset: 32)
!4282 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !4275, file: !762, line: 99, baseType: !4283, size: 32, offset: 64)
!4283 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4270, size: 32)
!4284 = !DIDerivedType(tag: DW_TAG_member, scope: !4275, file: !762, line: 100, baseType: !4285, size: 64, offset: 96)
!4285 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4275, file: !762, line: 100, size: 64, elements: !4286)
!4286 = !{!4287, !4288}
!4287 = !DIDerivedType(tag: DW_TAG_member, name: "private_list", scope: !4285, file: !762, line: 101, baseType: !4109, size: 64)
!4288 = !DIDerivedType(tag: DW_TAG_member, name: "callback_head", scope: !4285, file: !762, line: 102, baseType: !4289, size: 64, align: 32)
!4289 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "callback_head", file: !144, line: 223, size: 64, align: 32, elements: !4290)
!4290 = !{!4291, !4293}
!4291 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !4289, file: !144, line: 224, baseType: !4292, size: 32)
!4292 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4289, size: 32)
!4293 = !DIDerivedType(tag: DW_TAG_member, name: "func", scope: !4289, file: !144, line: 225, baseType: !4294, size: 32, offset: 32)
!4294 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4295, size: 32)
!4295 = !DISubroutineType(types: !4296)
!4296 = !{null, !4292}
!4297 = !DIDerivedType(tag: DW_TAG_member, name: "slots", scope: !4275, file: !762, line: 104, baseType: !782, size: 2048, offset: 160)
!4298 = !DIDerivedType(tag: DW_TAG_member, name: "tags", scope: !4275, file: !762, line: 105, baseType: !786, size: 192, offset: 2208)
!4299 = !DIDerivedType(tag: DW_TAG_member, name: "idr_next", scope: !4267, file: !758, line: 21, baseType: !7, size: 32, offset: 64)
!4300 = !DIDerivedType(tag: DW_TAG_member, name: "next_generation", scope: !4262, file: !719, line: 188, baseType: !163, size: 32, offset: 160)
!4301 = !DIDerivedType(tag: DW_TAG_member, name: "syscall_ops", scope: !4262, file: !719, line: 189, baseType: !4302, size: 32, offset: 192)
!4302 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4303, size: 32)
!4303 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_syscall_ops", file: !719, line: 168, size: 192, elements: !4304)
!4304 = !{!4305, !4309, !4316, !4320, !4324, !4328}
!4305 = !DIDerivedType(tag: DW_TAG_member, name: "remount_fs", scope: !4303, file: !719, line: 169, baseType: !4306, size: 32)
!4306 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4307, size: 32)
!4307 = !DISubroutineType(types: !4308)
!4308 = !{!198, !4261, !536, !254}
!4309 = !DIDerivedType(tag: DW_TAG_member, name: "show_options", scope: !4303, file: !719, line: 170, baseType: !4310, size: 32, offset: 32)
!4310 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4311, size: 32)
!4311 = !DISubroutineType(types: !4312)
!4312 = !{!198, !4313, !4261}
!4313 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4314, size: 32)
!4314 = !DICompositeType(tag: DW_TAG_structure_type, name: "seq_file", file: !4315, line: 23, flags: DIFlagFwdDecl)
!4315 = !DIFile(filename: "./arch/arm/include/asm/smp.h", directory: "/home/swb/ldr-linux")
!4316 = !DIDerivedType(tag: DW_TAG_member, name: "mkdir", scope: !4303, file: !719, line: 172, baseType: !4317, size: 32, offset: 64)
!4317 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4318, size: 32)
!4318 = !DISubroutineType(types: !4319)
!4319 = !{!198, !4229, !157, !270}
!4320 = !DIDerivedType(tag: DW_TAG_member, name: "rmdir", scope: !4303, file: !719, line: 174, baseType: !4321, size: 32, offset: 96)
!4321 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4322, size: 32)
!4322 = !DISubroutineType(types: !4323)
!4323 = !{!198, !4229}
!4324 = !DIDerivedType(tag: DW_TAG_member, name: "rename", scope: !4303, file: !719, line: 175, baseType: !4325, size: 32, offset: 128)
!4325 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4326, size: 32)
!4326 = !DISubroutineType(types: !4327)
!4327 = !{!198, !4229, !4229, !157}
!4328 = !DIDerivedType(tag: DW_TAG_member, name: "show_path", scope: !4303, file: !719, line: 177, baseType: !4329, size: 32, offset: 160)
!4329 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4330, size: 32)
!4330 = !DISubroutineType(types: !4331)
!4331 = !{!198, !4313, !4229, !4261}
!4332 = !DIDerivedType(tag: DW_TAG_member, name: "supers", scope: !4262, file: !719, line: 192, baseType: !4109, size: 64, offset: 224)
!4333 = !DIDerivedType(tag: DW_TAG_member, name: "deactivate_waitq", scope: !4262, file: !719, line: 194, baseType: !4334, size: 96, offset: 288)
!4334 = !DIDerivedType(tag: DW_TAG_typedef, name: "wait_queue_head_t", file: !874, line: 38, baseType: !4335)
!4335 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "wait_queue_head", file: !874, line: 34, size: 96, elements: !4336)
!4336 = !{!4337, !4338}
!4337 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !4335, file: !874, line: 35, baseType: !4131, size: 32)
!4338 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !4335, file: !874, line: 36, baseType: !4109, size: 64, offset: 32)
!4339 = !DIDerivedType(tag: DW_TAG_member, name: "symlink", scope: !4250, file: !719, line: 149, baseType: !4340, size: 32)
!4340 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_symlink", file: !719, line: 93, size: 32, elements: !4341)
!4341 = !{!4342}
!4342 = !DIDerivedType(tag: DW_TAG_member, name: "target_kn", scope: !4340, file: !719, line: 94, baseType: !4229, size: 32)
!4343 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !4250, file: !719, line: 150, baseType: !4344, size: 192)
!4344 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_elem_attr", file: !719, line: 97, size: 192, elements: !4345)
!4345 = !{!4346, !4418, !4419, !4420}
!4346 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !4344, file: !719, line: 98, baseType: !4347, size: 32)
!4347 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4348, size: 32)
!4348 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4349)
!4349 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_ops", file: !719, line: 217, size: 352, elements: !4350)
!4350 = !{!4351, !4384, !4388, !4392, !4396, !4400, !4404, !4408, !4409, !4410, !4411}
!4351 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !4349, file: !719, line: 222, baseType: !4352, size: 32)
!4352 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4353, size: 32)
!4353 = !DISubroutineType(types: !4354)
!4354 = !{!198, !4355}
!4355 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4356, size: 32)
!4356 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernfs_open_file", file: !719, line: 197, size: 672, elements: !4357)
!4357 = !{!4358, !4359, !4363, !4364, !4365, !4376, !4377, !4378, !4379, !4380, !4381, !4382, !4383}
!4358 = !DIDerivedType(tag: DW_TAG_member, name: "kn", scope: !4356, file: !719, line: 199, baseType: !4229, size: 32)
!4359 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !4356, file: !719, line: 200, baseType: !4360, size: 32, offset: 32)
!4360 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4361, size: 32)
!4361 = !DICompositeType(tag: DW_TAG_structure_type, name: "file", file: !4362, line: 12, flags: DIFlagFwdDecl)
!4362 = !DIFile(filename: "./include/linux/umh.h", directory: "/home/swb/ldr-linux")
!4363 = !DIDerivedType(tag: DW_TAG_member, name: "seq_file", scope: !4356, file: !719, line: 201, baseType: !4313, size: 32, offset: 64)
!4364 = !DIDerivedType(tag: DW_TAG_member, name: "priv", scope: !4356, file: !719, line: 202, baseType: !199, size: 32, offset: 96)
!4365 = !DIDerivedType(tag: DW_TAG_member, name: "mutex", scope: !4356, file: !719, line: 205, baseType: !4366, size: 160, offset: 128)
!4366 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mutex", file: !816, line: 54, size: 160, elements: !4367)
!4367 = !{!4368, !4370, !4371, !4375}
!4368 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !4366, file: !816, line: 55, baseType: !4369, size: 32)
!4369 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_long_t", file: !820, line: 31, baseType: !4233)
!4370 = !DIDerivedType(tag: DW_TAG_member, name: "wait_lock", scope: !4366, file: !816, line: 56, baseType: !4131, size: 32, offset: 32)
!4371 = !DIDerivedType(tag: DW_TAG_member, name: "osq", scope: !4366, file: !816, line: 58, baseType: !4372, size: 32, offset: 64)
!4372 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "optimistic_spin_queue", file: !824, line: 15, size: 32, elements: !4373)
!4373 = !{!4374}
!4374 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !4372, file: !824, line: 20, baseType: !4233, size: 32)
!4375 = !DIDerivedType(tag: DW_TAG_member, name: "wait_list", scope: !4366, file: !816, line: 60, baseType: !4109, size: 64, offset: 96)
!4376 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc_mutex", scope: !4356, file: !719, line: 206, baseType: !4366, size: 160, offset: 288)
!4377 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !4356, file: !719, line: 207, baseType: !198, size: 32, offset: 448)
!4378 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !4356, file: !719, line: 208, baseType: !4109, size: 64, offset: 480)
!4379 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc_buf", scope: !4356, file: !719, line: 209, baseType: !254, size: 32, offset: 544)
!4380 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_write_len", scope: !4356, file: !719, line: 211, baseType: !200, size: 32, offset: 576)
!4381 = !DIDerivedType(tag: DW_TAG_member, name: "mmapped", scope: !4356, file: !719, line: 212, baseType: !186, size: 1, offset: 608, flags: DIFlagBitField, extraData: i64 608)
!4382 = !DIDerivedType(tag: DW_TAG_member, name: "released", scope: !4356, file: !719, line: 213, baseType: !186, size: 1, offset: 609, flags: DIFlagBitField, extraData: i64 608)
!4383 = !DIDerivedType(tag: DW_TAG_member, name: "vm_ops", scope: !4356, file: !719, line: 214, baseType: !911, size: 32, offset: 640)
!4384 = !DIDerivedType(tag: DW_TAG_member, name: "release", scope: !4349, file: !719, line: 223, baseType: !4385, size: 32, offset: 32)
!4385 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4386, size: 32)
!4386 = !DISubroutineType(types: !4387)
!4387 = !{null, !4355}
!4388 = !DIDerivedType(tag: DW_TAG_member, name: "seq_show", scope: !4349, file: !719, line: 236, baseType: !4389, size: 32, offset: 64)
!4389 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4390, size: 32)
!4390 = !DISubroutineType(types: !4391)
!4391 = !{!198, !4313, !199}
!4392 = !DIDerivedType(tag: DW_TAG_member, name: "seq_start", scope: !4349, file: !719, line: 238, baseType: !4393, size: 32, offset: 96)
!4393 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4394, size: 32)
!4394 = !DISubroutineType(types: !4395)
!4395 = !{!199, !4313, !837}
!4396 = !DIDerivedType(tag: DW_TAG_member, name: "seq_next", scope: !4349, file: !719, line: 239, baseType: !4397, size: 32, offset: 128)
!4397 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4398, size: 32)
!4398 = !DISubroutineType(types: !4399)
!4399 = !{!199, !4313, !199, !837}
!4400 = !DIDerivedType(tag: DW_TAG_member, name: "seq_stop", scope: !4349, file: !719, line: 240, baseType: !4401, size: 32, offset: 160)
!4401 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4402, size: 32)
!4402 = !DISubroutineType(types: !4403)
!4403 = !{null, !4313, !199}
!4404 = !DIDerivedType(tag: DW_TAG_member, name: "read", scope: !4349, file: !719, line: 242, baseType: !4405, size: 32, offset: 192)
!4405 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4406, size: 32)
!4406 = !DISubroutineType(types: !4407)
!4407 = !{!278, !4355, !254, !200, !452}
!4408 = !DIDerivedType(tag: DW_TAG_member, name: "atomic_write_len", scope: !4349, file: !719, line: 252, baseType: !200, size: 32, offset: 224)
!4409 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc", scope: !4349, file: !719, line: 259, baseType: !186, size: 8, offset: 256)
!4410 = !DIDerivedType(tag: DW_TAG_member, name: "write", scope: !4349, file: !719, line: 260, baseType: !4405, size: 32, offset: 288)
!4411 = !DIDerivedType(tag: DW_TAG_member, name: "mmap", scope: !4349, file: !719, line: 263, baseType: !4412, size: 32, offset: 320)
!4412 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4413, size: 32)
!4413 = !DISubroutineType(types: !4414)
!4414 = !{!198, !4355, !4415}
!4415 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4416, size: 32)
!4416 = !DICompositeType(tag: DW_TAG_structure_type, name: "vm_area_struct", file: !4417, line: 111, flags: DIFlagFwdDecl)
!4417 = !DIFile(filename: "./arch/arm/include/asm/page.h", directory: "/home/swb/ldr-linux")
!4418 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !4344, file: !719, line: 99, baseType: !2015, size: 32, offset: 32)
!4419 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !4344, file: !719, line: 100, baseType: !452, size: 64, offset: 64)
!4420 = !DIDerivedType(tag: DW_TAG_member, name: "notify_next", scope: !4344, file: !719, line: 101, baseType: !4229, size: 32, offset: 128)
!4421 = !DIDerivedType(tag: DW_TAG_member, name: "priv", scope: !4230, file: !719, line: 153, baseType: !199, size: 32, offset: 512)
!4422 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !4230, file: !719, line: 155, baseType: !4423, size: 64, offset: 576)
!4423 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "kernfs_node_id", file: !719, line: 105, size: 64, elements: !4424)
!4424 = !{!4425, !4430}
!4425 = !DIDerivedType(tag: DW_TAG_member, scope: !4423, file: !719, line: 106, baseType: !4426, size: 64)
!4426 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !4423, file: !719, line: 106, size: 64, elements: !4427)
!4427 = !{!4428, !4429}
!4428 = !DIDerivedType(tag: DW_TAG_member, name: "ino", scope: !4426, file: !719, line: 113, baseType: !163, size: 32)
!4429 = !DIDerivedType(tag: DW_TAG_member, name: "generation", scope: !4426, file: !719, line: 114, baseType: !163, size: 32, offset: 32)
!4430 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !4423, file: !719, line: 116, baseType: !341, size: 64)
!4431 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4230, file: !719, line: 156, baseType: !271, size: 16, offset: 640)
!4432 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !4230, file: !719, line: 157, baseType: !270, size: 16, offset: 656)
!4433 = !DIDerivedType(tag: DW_TAG_member, name: "iattr", scope: !4230, file: !719, line: 158, baseType: !2032, size: 32, offset: 672)
!4434 = !DIDerivedType(tag: DW_TAG_member, name: "kref", scope: !4119, file: !585, line: 72, baseType: !4435, size: 32, offset: 224)
!4435 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kref", file: !2036, line: 21, size: 32, elements: !4436)
!4436 = !{!4437}
!4437 = !DIDerivedType(tag: DW_TAG_member, name: "refcount", scope: !4435, file: !2036, line: 22, baseType: !4438, size: 32)
!4438 = !DIDerivedType(tag: DW_TAG_typedef, name: "refcount_t", file: !1352, line: 20, baseType: !4439)
!4439 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "refcount_struct", file: !1352, line: 18, size: 32, elements: !4440)
!4440 = !{!4441}
!4441 = !DIDerivedType(tag: DW_TAG_member, name: "refs", scope: !4439, file: !1352, line: 19, baseType: !4233, size: 32)
!4442 = !DIDerivedType(tag: DW_TAG_member, name: "state_initialized", scope: !4119, file: !585, line: 76, baseType: !7, size: 1, offset: 256, flags: DIFlagBitField, extraData: i64 256)
!4443 = !DIDerivedType(tag: DW_TAG_member, name: "state_in_sysfs", scope: !4119, file: !585, line: 77, baseType: !7, size: 1, offset: 257, flags: DIFlagBitField, extraData: i64 256)
!4444 = !DIDerivedType(tag: DW_TAG_member, name: "state_add_uevent_sent", scope: !4119, file: !585, line: 78, baseType: !7, size: 1, offset: 258, flags: DIFlagBitField, extraData: i64 256)
!4445 = !DIDerivedType(tag: DW_TAG_member, name: "state_remove_uevent_sent", scope: !4119, file: !585, line: 79, baseType: !7, size: 1, offset: 259, flags: DIFlagBitField, extraData: i64 256)
!4446 = !DIDerivedType(tag: DW_TAG_member, name: "uevent_suppress", scope: !4119, file: !585, line: 80, baseType: !7, size: 1, offset: 260, flags: DIFlagBitField, extraData: i64 256)
!4447 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !4116, file: !13, line: 44, baseType: !4448, size: 32, offset: 288)
!4448 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4105, size: 32)
!4449 = !DIDerivedType(tag: DW_TAG_member, name: "drivers_dir", scope: !4116, file: !13, line: 45, baseType: !4124, size: 32, offset: 320)
!4450 = !DIDerivedType(tag: DW_TAG_member, name: "mp", scope: !4116, file: !13, line: 46, baseType: !2047, size: 32, offset: 352)
!4451 = !DIDerivedType(tag: DW_TAG_member, name: "kobj_completion", scope: !4116, file: !13, line: 47, baseType: !4452, size: 32, offset: 384)
!4452 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4453, size: 32)
!4453 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "completion", file: !1288, line: 29, size: 128, elements: !4454)
!4454 = !{!4455, !4456}
!4455 = !DIDerivedType(tag: DW_TAG_member, name: "done", scope: !4453, file: !1288, line: 30, baseType: !7, size: 32)
!4456 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !4453, file: !1288, line: 31, baseType: !4334, size: 96, offset: 32)
!4457 = !DIDerivedType(tag: DW_TAG_member, name: "modinfo_attrs", scope: !4105, file: !13, line: 339, baseType: !4458, size: 32, offset: 992)
!4458 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4459, size: 32)
!4459 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_attribute", file: !13, line: 50, size: 224, elements: !4460)
!4460 = !{!4461, !4462, !4467, !4471, !4475, !4479}
!4461 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !4459, file: !13, line: 51, baseType: !4200, size: 64)
!4462 = !DIDerivedType(tag: DW_TAG_member, name: "show", scope: !4459, file: !13, line: 52, baseType: !4463, size: 32, offset: 64)
!4463 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4464, size: 32)
!4464 = !DISubroutineType(types: !4465)
!4465 = !{!278, !4458, !4466, !254}
!4466 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4116, size: 32)
!4467 = !DIDerivedType(tag: DW_TAG_member, name: "store", scope: !4459, file: !13, line: 54, baseType: !4468, size: 32, offset: 96)
!4468 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4469, size: 32)
!4469 = !DISubroutineType(types: !4470)
!4470 = !{!278, !4458, !4466, !157, !200}
!4471 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !4459, file: !13, line: 56, baseType: !4472, size: 32, offset: 128)
!4472 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4473, size: 32)
!4473 = !DISubroutineType(types: !4474)
!4474 = !{null, !4448, !157}
!4475 = !DIDerivedType(tag: DW_TAG_member, name: "test", scope: !4459, file: !13, line: 57, baseType: !4476, size: 32, offset: 160)
!4476 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4477, size: 32)
!4477 = !DISubroutineType(types: !4478)
!4478 = !{!198, !4448}
!4479 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !4459, file: !13, line: 58, baseType: !4480, size: 32, offset: 192)
!4480 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4481, size: 32)
!4481 = !DISubroutineType(types: !4482)
!4482 = !{null, !4448}
!4483 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !4105, file: !13, line: 340, baseType: !157, size: 32, offset: 1024)
!4484 = !DIDerivedType(tag: DW_TAG_member, name: "srcversion", scope: !4105, file: !13, line: 341, baseType: !157, size: 32, offset: 1056)
!4485 = !DIDerivedType(tag: DW_TAG_member, name: "holders_dir", scope: !4105, file: !13, line: 342, baseType: !4124, size: 32, offset: 1088)
!4486 = !DIDerivedType(tag: DW_TAG_member, name: "syms", scope: !4105, file: !13, line: 345, baseType: !4487, size: 32, offset: 1120)
!4487 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4488, size: 32)
!4488 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4489)
!4489 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_symbol", file: !2083, line: 27, size: 64, elements: !4490)
!4490 = !{!4491, !4492}
!4491 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !4489, file: !2083, line: 29, baseType: !259, size: 32)
!4492 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4489, file: !2083, line: 30, baseType: !157, size: 32, offset: 32)
!4493 = !DIDerivedType(tag: DW_TAG_member, name: "crcs", scope: !4105, file: !13, line: 346, baseType: !2088, size: 32, offset: 1152)
!4494 = !DIDerivedType(tag: DW_TAG_member, name: "num_syms", scope: !4105, file: !13, line: 347, baseType: !7, size: 32, offset: 1184)
!4495 = !DIDerivedType(tag: DW_TAG_member, name: "param_lock", scope: !4105, file: !13, line: 351, baseType: !4366, size: 160, offset: 1216)
!4496 = !DIDerivedType(tag: DW_TAG_member, name: "kp", scope: !4105, file: !13, line: 353, baseType: !4497, size: 32, offset: 1376)
!4497 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4498, size: 32)
!4498 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_param", file: !2096, line: 71, size: 160, elements: !4499)
!4499 = !{!4500, !4501, !4502, !4519, !4520, !4521, !4522}
!4500 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !4498, file: !2096, line: 72, baseType: !157, size: 32)
!4501 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !4498, file: !2096, line: 73, baseType: !4448, size: 32, offset: 32)
!4502 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !4498, file: !2096, line: 74, baseType: !4503, size: 32, offset: 64)
!4503 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4504, size: 32)
!4504 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4505)
!4505 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kernel_param_ops", file: !2096, line: 49, size: 128, elements: !4506)
!4506 = !{!4507, !4508, !4514, !4518}
!4507 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4505, file: !2096, line: 51, baseType: !7, size: 32)
!4508 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !4505, file: !2096, line: 53, baseType: !4509, size: 32, offset: 32)
!4509 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4510, size: 32)
!4510 = !DISubroutineType(types: !4511)
!4511 = !{!198, !157, !4512}
!4512 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4513, size: 32)
!4513 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4498)
!4514 = !DIDerivedType(tag: DW_TAG_member, name: "get", scope: !4505, file: !2096, line: 55, baseType: !4515, size: 32, offset: 64)
!4515 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4516, size: 32)
!4516 = !DISubroutineType(types: !4517)
!4517 = !{!198, !254, !4512}
!4518 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !4505, file: !2096, line: 57, baseType: !391, size: 32, offset: 96)
!4519 = !DIDerivedType(tag: DW_TAG_member, name: "perm", scope: !4498, file: !2096, line: 75, baseType: !2118, size: 16, offset: 96)
!4520 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !4498, file: !2096, line: 76, baseType: !2120, size: 8, offset: 112)
!4521 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4498, file: !2096, line: 77, baseType: !1122, size: 8, offset: 120)
!4522 = !DIDerivedType(tag: DW_TAG_member, scope: !4498, file: !2096, line: 78, baseType: !4523, size: 32, offset: 128)
!4523 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !4498, file: !2096, line: 78, size: 32, elements: !4524)
!4524 = !{!4525, !4526, !4533}
!4525 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !4523, file: !2096, line: 79, baseType: !199, size: 32)
!4526 = !DIDerivedType(tag: DW_TAG_member, name: "str", scope: !4523, file: !2096, line: 80, baseType: !4527, size: 32)
!4527 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4528, size: 32)
!4528 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4529)
!4529 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kparam_string", file: !2096, line: 88, size: 64, elements: !4530)
!4530 = !{!4531, !4532}
!4531 = !DIDerivedType(tag: DW_TAG_member, name: "maxlen", scope: !4529, file: !2096, line: 89, baseType: !7, size: 32)
!4532 = !DIDerivedType(tag: DW_TAG_member, name: "string", scope: !4529, file: !2096, line: 90, baseType: !254, size: 32, offset: 32)
!4533 = !DIDerivedType(tag: DW_TAG_member, name: "arr", scope: !4523, file: !2096, line: 81, baseType: !4534, size: 32)
!4534 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4535, size: 32)
!4535 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4536)
!4536 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "kparam_array", file: !2096, line: 94, size: 160, elements: !4537)
!4537 = !{!4538, !4539, !4540, !4541, !4542}
!4538 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !4536, file: !2096, line: 96, baseType: !7, size: 32)
!4539 = !DIDerivedType(tag: DW_TAG_member, name: "elemsize", scope: !4536, file: !2096, line: 97, baseType: !7, size: 32, offset: 32)
!4540 = !DIDerivedType(tag: DW_TAG_member, name: "num", scope: !4536, file: !2096, line: 98, baseType: !2142, size: 32, offset: 64)
!4541 = !DIDerivedType(tag: DW_TAG_member, name: "ops", scope: !4536, file: !2096, line: 99, baseType: !4503, size: 32, offset: 96)
!4542 = !DIDerivedType(tag: DW_TAG_member, name: "elem", scope: !4536, file: !2096, line: 100, baseType: !199, size: 32, offset: 128)
!4543 = !DIDerivedType(tag: DW_TAG_member, name: "num_kp", scope: !4105, file: !13, line: 354, baseType: !7, size: 32, offset: 1408)
!4544 = !DIDerivedType(tag: DW_TAG_member, name: "num_gpl_syms", scope: !4105, file: !13, line: 357, baseType: !7, size: 32, offset: 1440)
!4545 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_syms", scope: !4105, file: !13, line: 358, baseType: !4487, size: 32, offset: 1472)
!4546 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_crcs", scope: !4105, file: !13, line: 359, baseType: !2088, size: 32, offset: 1504)
!4547 = !DIDerivedType(tag: DW_TAG_member, name: "async_probe_requested", scope: !4105, file: !13, line: 378, baseType: !186, size: 8, offset: 1536)
!4548 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_future_syms", scope: !4105, file: !13, line: 381, baseType: !4487, size: 32, offset: 1568)
!4549 = !DIDerivedType(tag: DW_TAG_member, name: "gpl_future_crcs", scope: !4105, file: !13, line: 382, baseType: !2088, size: 32, offset: 1600)
!4550 = !DIDerivedType(tag: DW_TAG_member, name: "num_gpl_future_syms", scope: !4105, file: !13, line: 383, baseType: !7, size: 32, offset: 1632)
!4551 = !DIDerivedType(tag: DW_TAG_member, name: "num_exentries", scope: !4105, file: !13, line: 386, baseType: !7, size: 32, offset: 1664)
!4552 = !DIDerivedType(tag: DW_TAG_member, name: "extable", scope: !4105, file: !13, line: 387, baseType: !2155, size: 32, offset: 1696)
!4553 = !DIDerivedType(tag: DW_TAG_member, name: "init", scope: !4105, file: !13, line: 390, baseType: !2158, size: 32, offset: 1728)
!4554 = !DIDerivedType(tag: DW_TAG_member, name: "core_layout", scope: !4105, file: !13, line: 393, baseType: !4555, size: 384, align: 512, offset: 2048)
!4555 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "module_layout", file: !13, line: 289, size: 384, elements: !4556)
!4556 = !{!4557, !4558, !4559, !4560, !4561, !4562}
!4557 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !4555, file: !13, line: 291, baseType: !199, size: 32)
!4558 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !4555, file: !13, line: 293, baseType: !7, size: 32, offset: 32)
!4559 = !DIDerivedType(tag: DW_TAG_member, name: "text_size", scope: !4555, file: !13, line: 295, baseType: !7, size: 32, offset: 64)
!4560 = !DIDerivedType(tag: DW_TAG_member, name: "ro_size", scope: !4555, file: !13, line: 297, baseType: !7, size: 32, offset: 96)
!4561 = !DIDerivedType(tag: DW_TAG_member, name: "ro_after_init_size", scope: !4555, file: !13, line: 299, baseType: !7, size: 32, offset: 128)
!4562 = !DIDerivedType(tag: DW_TAG_member, name: "mtn", scope: !4555, file: !13, line: 302, baseType: !4563, size: 224, offset: 160)
!4563 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_tree_node", file: !13, line: 284, size: 224, elements: !4564)
!4564 = !{!4565, !4566}
!4565 = !DIDerivedType(tag: DW_TAG_member, name: "mod", scope: !4563, file: !13, line: 285, baseType: !4448, size: 32)
!4566 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !4563, file: !13, line: 286, baseType: !4567, size: 192, offset: 32)
!4567 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "latch_tree_node", file: !2175, line: 39, size: 192, elements: !4568)
!4568 = !{!4569}
!4569 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !4567, file: !2175, line: 40, baseType: !4570, size: 192)
!4570 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4241, size: 192, elements: !520)
!4571 = !DIDerivedType(tag: DW_TAG_member, name: "init_layout", scope: !4105, file: !13, line: 394, baseType: !4555, size: 384, offset: 2432)
!4572 = !DIDerivedType(tag: DW_TAG_member, name: "arch", scope: !4105, file: !13, line: 397, baseType: !4573, size: 224, offset: 2816)
!4573 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_arch_specific", file: !2182, line: 27, size: 224, elements: !4574)
!4574 = !{!4575}
!4575 = !DIDerivedType(tag: DW_TAG_member, name: "unwind", scope: !4573, file: !2182, line: 29, baseType: !2185, size: 224)
!4576 = !DIDerivedType(tag: DW_TAG_member, name: "taints", scope: !4105, file: !13, line: 399, baseType: !259, size: 32, offset: 3040)
!4577 = !DIDerivedType(tag: DW_TAG_member, name: "num_bugs", scope: !4105, file: !13, line: 403, baseType: !7, size: 32, offset: 3072)
!4578 = !DIDerivedType(tag: DW_TAG_member, name: "bug_list", scope: !4105, file: !13, line: 404, baseType: !4109, size: 64, offset: 3104)
!4579 = !DIDerivedType(tag: DW_TAG_member, name: "bug_table", scope: !4105, file: !13, line: 405, baseType: !4580, size: 32, offset: 3168)
!4580 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4581, size: 32)
!4581 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bug_entry", file: !2196, line: 21, size: 64, elements: !4582)
!4582 = !{!4583, !4584}
!4583 = !DIDerivedType(tag: DW_TAG_member, name: "bug_addr", scope: !4581, file: !2196, line: 23, baseType: !259, size: 32)
!4584 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4581, file: !2196, line: 35, baseType: !271, size: 16, offset: 32)
!4585 = !DIDerivedType(tag: DW_TAG_member, name: "kallsyms", scope: !4105, file: !13, line: 410, baseType: !4586, size: 32, offset: 3200)
!4586 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4587, size: 32)
!4587 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mod_kallsyms", file: !13, line: 313, size: 96, elements: !4588)
!4588 = !{!4589, !4600, !4601}
!4589 = !DIDerivedType(tag: DW_TAG_member, name: "symtab", scope: !4587, file: !13, line: 314, baseType: !4590, size: 32)
!4590 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4591, size: 32)
!4591 = !DIDerivedType(tag: DW_TAG_typedef, name: "Elf32_Sym", file: !2207, line: 190, baseType: !4592)
!4592 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "elf32_sym", file: !2207, line: 183, size: 128, elements: !4593)
!4593 = !{!4594, !4595, !4596, !4597, !4598, !4599}
!4594 = !DIDerivedType(tag: DW_TAG_member, name: "st_name", scope: !4592, file: !2207, line: 184, baseType: !2211, size: 32)
!4595 = !DIDerivedType(tag: DW_TAG_member, name: "st_value", scope: !4592, file: !2207, line: 185, baseType: !2213, size: 32, offset: 32)
!4596 = !DIDerivedType(tag: DW_TAG_member, name: "st_size", scope: !4592, file: !2207, line: 186, baseType: !2211, size: 32, offset: 64)
!4597 = !DIDerivedType(tag: DW_TAG_member, name: "st_info", scope: !4592, file: !2207, line: 187, baseType: !346, size: 8, offset: 96)
!4598 = !DIDerivedType(tag: DW_TAG_member, name: "st_other", scope: !4592, file: !2207, line: 188, baseType: !346, size: 8, offset: 104)
!4599 = !DIDerivedType(tag: DW_TAG_member, name: "st_shndx", scope: !4592, file: !2207, line: 189, baseType: !2218, size: 16, offset: 112)
!4600 = !DIDerivedType(tag: DW_TAG_member, name: "num_symtab", scope: !4587, file: !13, line: 315, baseType: !7, size: 32, offset: 32)
!4601 = !DIDerivedType(tag: DW_TAG_member, name: "strtab", scope: !4587, file: !13, line: 316, baseType: !254, size: 32, offset: 64)
!4602 = !DIDerivedType(tag: DW_TAG_member, name: "core_kallsyms", scope: !4105, file: !13, line: 411, baseType: !4587, size: 96, offset: 3232)
!4603 = !DIDerivedType(tag: DW_TAG_member, name: "sect_attrs", scope: !4105, file: !13, line: 414, baseType: !2223, size: 32, offset: 3328)
!4604 = !DIDerivedType(tag: DW_TAG_member, name: "notes_attrs", scope: !4105, file: !13, line: 417, baseType: !2226, size: 32, offset: 3360)
!4605 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !4105, file: !13, line: 422, baseType: !254, size: 32, offset: 3392)
!4606 = !DIDerivedType(tag: DW_TAG_member, name: "percpu", scope: !4105, file: !13, line: 426, baseType: !199, size: 32, offset: 3424)
!4607 = !DIDerivedType(tag: DW_TAG_member, name: "percpu_size", scope: !4105, file: !13, line: 427, baseType: !7, size: 32, offset: 3456)
!4608 = !DIDerivedType(tag: DW_TAG_member, name: "source_list", scope: !4105, file: !13, line: 463, baseType: !4109, size: 64, offset: 3488)
!4609 = !DIDerivedType(tag: DW_TAG_member, name: "target_list", scope: !4105, file: !13, line: 465, baseType: !4109, size: 64, offset: 3552)
!4610 = !DIDerivedType(tag: DW_TAG_member, name: "exit", scope: !4105, file: !13, line: 468, baseType: !2234, size: 32, offset: 3616)
!4611 = !DIDerivedType(tag: DW_TAG_member, name: "refcnt", scope: !4105, file: !13, line: 470, baseType: !4233, size: 32, offset: 3648)
!4612 = !{!"clang version 10.0.1 "}
!4613 = !{i32 7, !"Dwarf Version", i32 4}
!4614 = !{i32 2, !"Debug Info Version", i32 3}
!4615 = !{i32 1, !"wchar_size", i32 2}
!4616 = !{i32 1, !"min_enum_size", i32 4}
!4617 = distinct !DISubprogram(name: "imx_thermal_init", scope: !126, file: !126, line: 1033, type: !2159, scopeLine: 1033, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1022)
!4618 = !DILocation(line: 1033, column: 1, scope: !4617)
!4619 = !DILocation(line: 0, scope: !4006)
!4620 = !DILocation(line: 754, column: 2, scope: !4006)
!4621 = !DILocation(line: 756, column: 29, scope: !4006)
!4622 = !DILocalVariable(name: "dev", arg: 1, scope: !4623, file: !66, line: 660, type: !3146)
!4623 = distinct !DISubprogram(name: "devm_kzalloc", scope: !66, file: !66, line: 660, type: !4624, scopeLine: 661, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4626)
!4624 = !DISubroutineType(types: !4625)
!4625 = !{!199, !3146, !200, !143}
!4626 = !{!4622, !4627, !4628}
!4627 = !DILocalVariable(name: "size", arg: 2, scope: !4623, file: !66, line: 660, type: !200)
!4628 = !DILocalVariable(name: "gfp", arg: 3, scope: !4623, file: !66, line: 660, type: !143)
!4629 = !DILocation(line: 0, scope: !4623, inlinedAt: !4630)
!4630 = distinct !DILocation(line: 756, column: 9, scope: !4006)
!4631 = !DILocation(line: 662, column: 9, scope: !4623, inlinedAt: !4630)
!4632 = !DILocation(line: 756, column: 9, scope: !4006)
!4633 = !DILocation(line: 757, column: 7, scope: !4634)
!4634 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 757, column: 6)
!4635 = !DILocation(line: 757, column: 6, scope: !4006)
!4636 = !DILocation(line: 759, column: 19, scope: !4006)
!4637 = !DILocation(line: 761, column: 50, scope: !4006)
!4638 = !DILocation(line: 761, column: 8, scope: !4006)
!4639 = !DILocalVariable(name: "ptr", arg: 1, scope: !4640, file: !4641, line: 34, type: !703)
!4640 = distinct !DISubprogram(name: "IS_ERR", scope: !4641, file: !4641, line: 34, type: !4642, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4644)
!4641 = !DIFile(filename: "./include/linux/err.h", directory: "/home/swb/ldr-linux")
!4642 = !DISubroutineType(types: !4643)
!4643 = !{!186, !703}
!4644 = !{!4639}
!4645 = !DILocation(line: 0, scope: !4640, inlinedAt: !4646)
!4646 = distinct !DILocation(line: 762, column: 6, scope: !4647)
!4647 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 762, column: 6)
!4648 = !DILocation(line: 36, column: 9, scope: !4640, inlinedAt: !4646)
!4649 = !DILocation(line: 762, column: 6, scope: !4006)
!4650 = !DILocation(line: 31, column: 9, scope: !4651, inlinedAt: !4656)
!4651 = distinct !DISubprogram(name: "PTR_ERR", scope: !4641, file: !4641, line: 29, type: !4652, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4654)
!4652 = !DISubroutineType(types: !4653)
!4653 = !{!462, !703}
!4654 = !{!4655}
!4655 = !DILocalVariable(name: "ptr", arg: 1, scope: !4651, file: !4641, line: 29, type: !703)
!4656 = distinct !DILocation(line: 763, column: 9, scope: !4657)
!4657 = distinct !DILexicalBlock(scope: !4647, file: !126, line: 762, column: 19)
!4658 = !DILocation(line: 0, scope: !4651, inlinedAt: !4656)
!4659 = !DILocation(line: 764, column: 3, scope: !4657)
!4660 = !DILocation(line: 765, column: 3, scope: !4657)
!4661 = !DILocation(line: 767, column: 8, scope: !4006)
!4662 = !DILocation(line: 767, column: 16, scope: !4006)
!4663 = !DILocation(line: 769, column: 18, scope: !4006)
!4664 = !DILocation(line: 769, column: 8, scope: !4006)
!4665 = !DILocation(line: 769, column: 16, scope: !4006)
!4666 = !DILocation(line: 770, column: 7, scope: !4667)
!4667 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 770, column: 6)
!4668 = !DILocation(line: 770, column: 6, scope: !4006)
!4669 = !DILocation(line: 771, column: 3, scope: !4670)
!4670 = distinct !DILexicalBlock(scope: !4667, file: !126, line: 770, column: 22)
!4671 = !DILocation(line: 772, column: 3, scope: !4670)
!4672 = !DILocation(line: 776, column: 21, scope: !4673)
!4673 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 776, column: 6)
!4674 = !DILocation(line: 776, column: 29, scope: !4673)
!4675 = !DILocation(line: 776, column: 6, scope: !4006)
!4676 = !DILocation(line: 777, column: 3, scope: !4677)
!4677 = distinct !DILexicalBlock(scope: !4673, file: !126, line: 776, column: 48)
!4678 = !DILocation(line: 783, column: 3, scope: !4677)
!4679 = !DILocation(line: 785, column: 2, scope: !4677)
!4680 = !DILocation(line: 787, column: 14, scope: !4006)
!4681 = !DILocation(line: 787, column: 8, scope: !4006)
!4682 = !DILocation(line: 787, column: 12, scope: !4006)
!4683 = !DILocation(line: 788, column: 16, scope: !4684)
!4684 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 788, column: 6)
!4685 = !DILocation(line: 788, column: 6, scope: !4006)
!4686 = !DILocalVariable(name: "pdev", arg: 1, scope: !4687, file: !3531, line: 216, type: !3534)
!4687 = distinct !DISubprogram(name: "platform_set_drvdata", scope: !3531, file: !3531, line: 216, type: !4688, scopeLine: 218, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4690)
!4688 = !DISubroutineType(types: !4689)
!4689 = !{null, !3534, !199}
!4690 = !{!4686, !4691}
!4691 = !DILocalVariable(name: "data", arg: 2, scope: !4687, file: !3531, line: 217, type: !199)
!4692 = !DILocation(line: 0, scope: !4687, inlinedAt: !4693)
!4693 = distinct !DILocation(line: 791, column: 2, scope: !4006)
!4694 = !DILocalVariable(name: "dev", arg: 1, scope: !4695, file: !66, line: 1029, type: !3146)
!4695 = distinct !DISubprogram(name: "dev_set_drvdata", scope: !66, file: !66, line: 1029, type: !4696, scopeLine: 1030, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4698)
!4696 = !DISubroutineType(types: !4697)
!4697 = !{null, !3146, !199}
!4698 = !{!4694, !4699}
!4699 = !DILocalVariable(name: "data", arg: 2, scope: !4695, file: !66, line: 1029, type: !199)
!4700 = !DILocation(line: 0, scope: !4695, inlinedAt: !4701)
!4701 = distinct !DILocation(line: 219, column: 2, scope: !4687, inlinedAt: !4693)
!4702 = !DILocation(line: 1031, column: 7, scope: !4695, inlinedAt: !4701)
!4703 = !DILocation(line: 1031, column: 19, scope: !4695, inlinedAt: !4701)
!4704 = !DILocation(line: 793, column: 8, scope: !4006)
!4705 = !DILocation(line: 794, column: 6, scope: !4706)
!4706 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 794, column: 6)
!4707 = !DILocation(line: 794, column: 6, scope: !4006)
!4708 = !DILocation(line: 795, column: 3, scope: !4709)
!4709 = distinct !DILexicalBlock(scope: !4706, file: !126, line: 794, column: 11)
!4710 = !DILocation(line: 796, column: 3, scope: !4709)
!4711 = !DILocation(line: 803, column: 2, scope: !4006)
!4712 = !DILocation(line: 804, column: 7, scope: !4713)
!4713 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 804, column: 6)
!4714 = !DILocation(line: 804, column: 16, scope: !4713)
!4715 = !DILocation(line: 804, column: 24, scope: !4713)
!4716 = !DILocation(line: 804, column: 6, scope: !4006)
!4717 = !DILocation(line: 805, column: 21, scope: !4713)
!4718 = !DILocation(line: 805, column: 3, scope: !4713)
!4719 = !DILocation(line: 808, column: 26, scope: !4006)
!4720 = !DILocation(line: 808, column: 35, scope: !4006)
!4721 = !DILocation(line: 808, column: 47, scope: !4006)
!4722 = !DILocation(line: 809, column: 23, scope: !4006)
!4723 = !DILocation(line: 808, column: 2, scope: !4006)
!4724 = !DILocation(line: 810, column: 26, scope: !4006)
!4725 = !DILocation(line: 810, column: 35, scope: !4006)
!4726 = !DILocation(line: 810, column: 47, scope: !4006)
!4727 = !DILocation(line: 811, column: 23, scope: !4006)
!4728 = !DILocation(line: 810, column: 2, scope: !4006)
!4729 = !DILocation(line: 812, column: 26, scope: !4006)
!4730 = !DILocation(line: 812, column: 35, scope: !4006)
!4731 = !DILocation(line: 812, column: 53, scope: !4006)
!4732 = !DILocation(line: 813, column: 23, scope: !4006)
!4733 = !DILocation(line: 812, column: 2, scope: !4006)
!4734 = !DILocation(line: 814, column: 12, scope: !4735)
!4735 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 814, column: 6)
!4736 = !DILocation(line: 814, column: 21, scope: !4735)
!4737 = !DILocation(line: 814, column: 29, scope: !4735)
!4738 = !DILocation(line: 814, column: 6, scope: !4006)
!4739 = !DILocation(line: 815, column: 3, scope: !4735)
!4740 = !DILocation(line: 816, column: 26, scope: !4006)
!4741 = !DILocation(line: 816, column: 35, scope: !4006)
!4742 = !DILocation(line: 816, column: 47, scope: !4006)
!4743 = !DILocation(line: 817, column: 23, scope: !4006)
!4744 = !DILocation(line: 816, column: 2, scope: !4006)
!4745 = !DILocation(line: 819, column: 17, scope: !4006)
!4746 = !DILocation(line: 819, column: 8, scope: !4006)
!4747 = !DILocation(line: 819, column: 15, scope: !4006)
!4748 = !DILocation(line: 820, column: 7, scope: !4749)
!4749 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 820, column: 6)
!4750 = !DILocation(line: 820, column: 6, scope: !4006)
!4751 = !DILocation(line: 825, column: 18, scope: !4006)
!4752 = !DILocation(line: 825, column: 8, scope: !4006)
!4753 = !DILocation(line: 825, column: 2, scope: !4006)
!4754 = !DILocation(line: 825, column: 16, scope: !4006)
!4755 = !DILocation(line: 0, scope: !4640, inlinedAt: !4756)
!4756 = distinct !DILocation(line: 826, column: 6, scope: !4757)
!4757 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 826, column: 6)
!4758 = !DILocation(line: 36, column: 9, scope: !4640, inlinedAt: !4756)
!4759 = !DILocation(line: 826, column: 6, scope: !4006)
!4760 = !DILocation(line: 827, column: 17, scope: !4761)
!4761 = distinct !DILexicalBlock(scope: !4757, file: !126, line: 826, column: 29)
!4762 = !DILocation(line: 0, scope: !4651, inlinedAt: !4763)
!4763 = distinct !DILocation(line: 827, column: 9, scope: !4761)
!4764 = !DILocation(line: 828, column: 11, scope: !4765)
!4765 = distinct !DILexicalBlock(scope: !4761, file: !126, line: 828, column: 7)
!4766 = !DILocation(line: 828, column: 7, scope: !4761)
!4767 = !DILocation(line: 829, column: 4, scope: !4765)
!4768 = !DILocation(line: 835, column: 18, scope: !4006)
!4769 = !DILocation(line: 835, column: 2, scope: !4006)
!4770 = !DILocation(line: 835, column: 16, scope: !4006)
!4771 = !DILocation(line: 0, scope: !4640, inlinedAt: !4772)
!4772 = distinct !DILocation(line: 836, column: 6, scope: !4773)
!4773 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 836, column: 6)
!4774 = !DILocation(line: 36, column: 9, scope: !4640, inlinedAt: !4772)
!4775 = !DILocation(line: 836, column: 6, scope: !4006)
!4776 = !DILocation(line: 837, column: 17, scope: !4777)
!4777 = distinct !DILexicalBlock(scope: !4773, file: !126, line: 836, column: 29)
!4778 = !DILocation(line: 0, scope: !4651, inlinedAt: !4779)
!4779 = distinct !DILocation(line: 837, column: 9, scope: !4777)
!4780 = !DILocation(line: 838, column: 11, scope: !4781)
!4781 = distinct !DILexicalBlock(scope: !4777, file: !126, line: 838, column: 7)
!4782 = !DILocation(line: 838, column: 7, scope: !4777)
!4783 = !DILocation(line: 839, column: 4, scope: !4784)
!4784 = distinct !DILexicalBlock(scope: !4781, file: !126, line: 838, column: 29)
!4785 = !DILocation(line: 842, column: 31, scope: !4784)
!4786 = !DILocation(line: 842, column: 4, scope: !4784)
!4787 = !DILocation(line: 843, column: 3, scope: !4784)
!4788 = !DILocation(line: 847, column: 22, scope: !4006)
!4789 = !DILocation(line: 847, column: 8, scope: !4006)
!4790 = !DILocation(line: 847, column: 20, scope: !4006)
!4791 = !DILocation(line: 0, scope: !4640, inlinedAt: !4792)
!4792 = distinct !DILocation(line: 848, column: 6, scope: !4793)
!4793 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 848, column: 6)
!4794 = !DILocation(line: 36, column: 9, scope: !4640, inlinedAt: !4792)
!4795 = !DILocation(line: 848, column: 6, scope: !4006)
!4796 = !DILocation(line: 31, column: 9, scope: !4651, inlinedAt: !4797)
!4797 = distinct !DILocation(line: 849, column: 9, scope: !4798)
!4798 = distinct !DILexicalBlock(scope: !4793, file: !126, line: 848, column: 33)
!4799 = !DILocation(line: 0, scope: !4651, inlinedAt: !4797)
!4800 = !DILocation(line: 850, column: 11, scope: !4801)
!4801 = distinct !DILexicalBlock(scope: !4798, file: !126, line: 850, column: 7)
!4802 = !DILocation(line: 850, column: 7, scope: !4798)
!4803 = !DILocation(line: 851, column: 4, scope: !4801)
!4804 = !DILocation(line: 853, column: 30, scope: !4798)
!4805 = !DILocation(line: 853, column: 3, scope: !4798)
!4806 = !DILocation(line: 854, column: 25, scope: !4798)
!4807 = !DILocation(line: 854, column: 3, scope: !4798)
!4808 = !DILocation(line: 855, column: 3, scope: !4798)
!4809 = !DILocalVariable(name: "clk", arg: 1, scope: !4810, file: !3590, line: 639, type: !3588)
!4810 = distinct !DISubprogram(name: "clk_prepare_enable", scope: !3590, file: !3590, line: 639, type: !3900, scopeLine: 640, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4811)
!4811 = !{!4809, !4812}
!4812 = !DILocalVariable(name: "ret", scope: !4810, file: !3590, line: 641, type: !198)
!4813 = !DILocation(line: 0, scope: !4810, inlinedAt: !4814)
!4814 = distinct !DILocation(line: 865, column: 8, scope: !4006)
!4815 = !DILocation(line: 643, column: 8, scope: !4810, inlinedAt: !4814)
!4816 = !DILocation(line: 644, column: 6, scope: !4817, inlinedAt: !4814)
!4817 = distinct !DILexicalBlock(scope: !4810, file: !3590, line: 644, column: 6)
!4818 = !DILocation(line: 644, column: 6, scope: !4810, inlinedAt: !4814)
!4819 = !DILocation(line: 646, column: 8, scope: !4810, inlinedAt: !4814)
!4820 = !DILocation(line: 647, column: 6, scope: !4821, inlinedAt: !4814)
!4821 = distinct !DILexicalBlock(scope: !4810, file: !3590, line: 647, column: 6)
!4822 = !DILocation(line: 647, column: 6, scope: !4810, inlinedAt: !4814)
!4823 = !DILocation(line: 648, column: 3, scope: !4821, inlinedAt: !4814)
!4824 = !DILocation(line: 866, column: 6, scope: !4825)
!4825 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 866, column: 6)
!4826 = !DILocation(line: 866, column: 6, scope: !4006)
!4827 = !DILocation(line: 867, column: 3, scope: !4828)
!4828 = distinct !DILexicalBlock(scope: !4825, file: !126, line: 866, column: 11)
!4829 = !DILocation(line: 868, column: 30, scope: !4828)
!4830 = !DILocation(line: 868, column: 3, scope: !4828)
!4831 = !DILocation(line: 869, column: 30, scope: !4828)
!4832 = !DILocation(line: 869, column: 3, scope: !4828)
!4833 = !DILocation(line: 870, column: 25, scope: !4828)
!4834 = !DILocation(line: 870, column: 3, scope: !4828)
!4835 = !DILocation(line: 871, column: 3, scope: !4828)
!4836 = !DILocation(line: 874, column: 2, scope: !4837)
!4837 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 874, column: 2)
!4838 = !DILocation(line: 875, column: 13, scope: !4006)
!4839 = !DILocation(line: 875, column: 8, scope: !4006)
!4840 = !DILocation(line: 875, column: 11, scope: !4006)
!4841 = !DILocation(line: 0, scope: !4640, inlinedAt: !4842)
!4842 = distinct !DILocation(line: 881, column: 6, scope: !4843)
!4843 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 881, column: 6)
!4844 = !DILocation(line: 36, column: 9, scope: !4640, inlinedAt: !4842)
!4845 = !DILocation(line: 881, column: 6, scope: !4006)
!4846 = !DILocation(line: 882, column: 23, scope: !4847)
!4847 = distinct !DILexicalBlock(scope: !4843, file: !126, line: 881, column: 24)
!4848 = !DILocation(line: 0, scope: !4651, inlinedAt: !4849)
!4849 = distinct !DILocation(line: 882, column: 9, scope: !4847)
!4850 = !DILocation(line: 883, column: 3, scope: !4847)
!4851 = !DILocation(line: 885, column: 31, scope: !4847)
!4852 = !DILocalVariable(name: "clk", arg: 1, scope: !4853, file: !3590, line: 654, type: !3588)
!4853 = distinct !DISubprogram(name: "clk_disable_unprepare", scope: !3590, file: !3590, line: 654, type: !3904, scopeLine: 655, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4854)
!4854 = !{!4852}
!4855 = !DILocation(line: 0, scope: !4853, inlinedAt: !4856)
!4856 = distinct !DILocation(line: 885, column: 3, scope: !4847)
!4857 = !DILocation(line: 656, column: 2, scope: !4853, inlinedAt: !4856)
!4858 = !DILocation(line: 657, column: 2, scope: !4853, inlinedAt: !4856)
!4859 = !DILocation(line: 886, column: 30, scope: !4847)
!4860 = !DILocation(line: 886, column: 3, scope: !4847)
!4861 = !DILocation(line: 887, column: 30, scope: !4847)
!4862 = !DILocation(line: 887, column: 3, scope: !4847)
!4863 = !DILocation(line: 888, column: 25, scope: !4847)
!4864 = !DILocation(line: 888, column: 3, scope: !4847)
!4865 = !DILocation(line: 889, column: 3, scope: !4847)
!4866 = !DILocation(line: 892, column: 2, scope: !4006)
!4867 = !DILocation(line: 898, column: 26, scope: !4006)
!4868 = !DILocation(line: 898, column: 35, scope: !4006)
!4869 = !DILocation(line: 898, column: 53, scope: !4006)
!4870 = !DILocation(line: 899, column: 23, scope: !4006)
!4871 = !DILocation(line: 898, column: 2, scope: !4006)
!4872 = !DILocation(line: 901, column: 26, scope: !4006)
!4873 = !DILocation(line: 901, column: 35, scope: !4006)
!4874 = !DILocation(line: 901, column: 53, scope: !4006)
!4875 = !DILocation(line: 902, column: 39, scope: !4006)
!4876 = !DILocation(line: 902, column: 21, scope: !4006)
!4877 = !DILocation(line: 901, column: 2, scope: !4006)
!4878 = !DILocation(line: 903, column: 33, scope: !4006)
!4879 = !DILocation(line: 903, column: 2, scope: !4006)
!4880 = !DILocation(line: 905, column: 12, scope: !4881)
!4881 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 905, column: 6)
!4882 = !DILocation(line: 905, column: 21, scope: !4881)
!4883 = !DILocation(line: 905, column: 29, scope: !4881)
!4884 = !DILocation(line: 905, column: 6, scope: !4006)
!4885 = !DILocation(line: 906, column: 34, scope: !4881)
!4886 = !DILocation(line: 906, column: 3, scope: !4881)
!4887 = !DILocation(line: 908, column: 26, scope: !4006)
!4888 = !DILocation(line: 908, column: 35, scope: !4006)
!4889 = !DILocation(line: 908, column: 47, scope: !4006)
!4890 = !DILocation(line: 909, column: 23, scope: !4006)
!4891 = !DILocation(line: 908, column: 2, scope: !4006)
!4892 = !DILocation(line: 910, column: 26, scope: !4006)
!4893 = !DILocation(line: 910, column: 35, scope: !4006)
!4894 = !DILocation(line: 910, column: 47, scope: !4006)
!4895 = !DILocation(line: 911, column: 23, scope: !4006)
!4896 = !DILocation(line: 910, column: 2, scope: !4006)
!4897 = !DILocation(line: 913, column: 8, scope: !4006)
!4898 = !DILocation(line: 913, column: 20, scope: !4006)
!4899 = !DILocation(line: 914, column: 8, scope: !4006)
!4900 = !DILocation(line: 914, column: 13, scope: !4006)
!4901 = !DILocation(line: 916, column: 52, scope: !4006)
!4902 = !DILocation(line: 916, column: 8, scope: !4006)
!4903 = !DILocation(line: 919, column: 10, scope: !4904)
!4904 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 919, column: 6)
!4905 = !DILocation(line: 919, column: 6, scope: !4006)
!4906 = !DILocation(line: 920, column: 3, scope: !4907)
!4907 = distinct !DILexicalBlock(scope: !4904, file: !126, line: 919, column: 15)
!4908 = !DILocation(line: 921, column: 31, scope: !4907)
!4909 = !DILocation(line: 0, scope: !4853, inlinedAt: !4910)
!4910 = distinct !DILocation(line: 921, column: 3, scope: !4907)
!4911 = !DILocation(line: 656, column: 2, scope: !4853, inlinedAt: !4910)
!4912 = !DILocation(line: 657, column: 2, scope: !4853, inlinedAt: !4910)
!4913 = !DILocation(line: 922, column: 40, scope: !4907)
!4914 = !DILocation(line: 922, column: 3, scope: !4907)
!4915 = !DILocation(line: 923, column: 30, scope: !4907)
!4916 = !DILocation(line: 923, column: 3, scope: !4907)
!4917 = !DILocation(line: 924, column: 30, scope: !4907)
!4918 = !DILocation(line: 924, column: 3, scope: !4907)
!4919 = !DILocation(line: 925, column: 25, scope: !4907)
!4920 = !DILocation(line: 925, column: 3, scope: !4907)
!4921 = !DILocation(line: 926, column: 3, scope: !4907)
!4922 = !DILocation(line: 930, column: 12, scope: !4923)
!4923 = distinct !DILexicalBlock(scope: !4006, file: !126, line: 930, column: 6)
!4924 = !DILocation(line: 930, column: 21, scope: !4923)
!4925 = !DILocation(line: 930, column: 29, scope: !4923)
!4926 = !DILocation(line: 930, column: 6, scope: !4006)
!4927 = !DILocation(line: 931, column: 3, scope: !4923)
!4928 = !DILocation(line: 934, column: 1, scope: !4006)
!4929 = distinct !DISubprogram(name: "imx_thermal_remove", scope: !126, file: !126, line: 936, type: !3940, scopeLine: 937, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4930)
!4930 = !{!4931, !4932, !4933}
!4931 = !DILocalVariable(name: "pdev", arg: 1, scope: !4929, file: !126, line: 936, type: !3534)
!4932 = !DILocalVariable(name: "data", scope: !4929, file: !126, line: 938, type: !4010)
!4933 = !DILocalVariable(name: "map", scope: !4929, file: !126, line: 939, type: !149)
!4934 = !DILocation(line: 0, scope: !4929)
!4935 = !DILocalVariable(name: "pdev", arg: 1, scope: !4936, file: !3531, line: 211, type: !4939)
!4936 = distinct !DISubprogram(name: "platform_get_drvdata", scope: !3531, file: !3531, line: 211, type: !4937, scopeLine: 212, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4941)
!4937 = !DISubroutineType(types: !4938)
!4938 = !{!199, !4939}
!4939 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4940, size: 32)
!4940 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3535)
!4941 = !{!4935}
!4942 = !DILocation(line: 0, scope: !4936, inlinedAt: !4943)
!4943 = distinct !DILocation(line: 938, column: 34, scope: !4929)
!4944 = !DILocalVariable(name: "dev", arg: 1, scope: !4945, file: !66, line: 1024, type: !3141)
!4945 = distinct !DISubprogram(name: "dev_get_drvdata", scope: !66, file: !66, line: 1024, type: !4946, scopeLine: 1025, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4948)
!4946 = !DISubroutineType(types: !4947)
!4947 = !{!199, !3141}
!4948 = !{!4944}
!4949 = !DILocation(line: 0, scope: !4945, inlinedAt: !4950)
!4950 = distinct !DILocation(line: 213, column: 9, scope: !4936, inlinedAt: !4943)
!4951 = !DILocation(line: 1026, column: 14, scope: !4945, inlinedAt: !4950)
!4952 = !DILocation(line: 939, column: 29, scope: !4929)
!4953 = !DILocation(line: 942, column: 26, scope: !4929)
!4954 = !DILocation(line: 942, column: 35, scope: !4929)
!4955 = !DILocation(line: 942, column: 47, scope: !4929)
!4956 = !DILocation(line: 943, column: 23, scope: !4929)
!4957 = !DILocation(line: 942, column: 2, scope: !4929)
!4958 = !DILocation(line: 944, column: 20, scope: !4959)
!4959 = distinct !DILexicalBlock(scope: !4929, file: !126, line: 944, column: 6)
!4960 = !DILocation(line: 0, scope: !4640, inlinedAt: !4961)
!4961 = distinct !DILocation(line: 944, column: 7, scope: !4959)
!4962 = !DILocation(line: 36, column: 9, scope: !4640, inlinedAt: !4961)
!4963 = !DILocation(line: 944, column: 6, scope: !4929)
!4964 = !DILocation(line: 945, column: 31, scope: !4959)
!4965 = !DILocation(line: 0, scope: !4853, inlinedAt: !4966)
!4966 = distinct !DILocation(line: 945, column: 3, scope: !4959)
!4967 = !DILocation(line: 656, column: 2, scope: !4853, inlinedAt: !4966)
!4968 = !DILocation(line: 657, column: 2, scope: !4853, inlinedAt: !4966)
!4969 = !DILocation(line: 945, column: 3, scope: !4959)
!4970 = !DILocation(line: 948, column: 12, scope: !4971)
!4971 = distinct !DILexicalBlock(scope: !4929, file: !126, line: 948, column: 6)
!4972 = !DILocation(line: 948, column: 21, scope: !4971)
!4973 = !DILocation(line: 948, column: 29, scope: !4971)
!4974 = !DILocation(line: 948, column: 6, scope: !4929)
!4975 = !DILocation(line: 949, column: 3, scope: !4971)
!4976 = !DILocation(line: 951, column: 39, scope: !4929)
!4977 = !DILocation(line: 951, column: 2, scope: !4929)
!4978 = !DILocation(line: 952, column: 35, scope: !4929)
!4979 = !DILocation(line: 952, column: 29, scope: !4929)
!4980 = !DILocation(line: 952, column: 2, scope: !4929)
!4981 = !DILocation(line: 953, column: 29, scope: !4929)
!4982 = !DILocation(line: 953, column: 2, scope: !4929)
!4983 = !DILocation(line: 954, column: 24, scope: !4929)
!4984 = !DILocation(line: 954, column: 2, scope: !4929)
!4985 = !DILocation(line: 956, column: 2, scope: !4929)
!4986 = distinct !DISubprogram(name: "imx_thermal_suspend", scope: !126, file: !126, line: 960, type: !3198, scopeLine: 961, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4987)
!4987 = !{!4988, !4989, !4990}
!4988 = !DILocalVariable(name: "dev", arg: 1, scope: !4986, file: !126, line: 960, type: !3146)
!4989 = !DILocalVariable(name: "data", scope: !4986, file: !126, line: 962, type: !4010)
!4990 = !DILocalVariable(name: "map", scope: !4986, file: !126, line: 963, type: !149)
!4991 = !DILocation(line: 0, scope: !4986)
!4992 = !DILocation(line: 0, scope: !4945, inlinedAt: !4993)
!4993 = distinct !DILocation(line: 962, column: 34, scope: !4986)
!4994 = !DILocation(line: 1026, column: 14, scope: !4945, inlinedAt: !4993)
!4995 = !DILocation(line: 963, column: 29, scope: !4986)
!4996 = !DILocation(line: 971, column: 26, scope: !4986)
!4997 = !DILocation(line: 971, column: 35, scope: !4986)
!4998 = !DILocation(line: 971, column: 47, scope: !4986)
!4999 = !DILocation(line: 972, column: 23, scope: !4986)
!5000 = !DILocation(line: 971, column: 2, scope: !4986)
!5001 = !DILocation(line: 973, column: 26, scope: !4986)
!5002 = !DILocation(line: 973, column: 35, scope: !4986)
!5003 = !DILocation(line: 973, column: 47, scope: !4986)
!5004 = !DILocation(line: 974, column: 23, scope: !4986)
!5005 = !DILocation(line: 973, column: 2, scope: !4986)
!5006 = !DILocation(line: 980, column: 12, scope: !5007)
!5007 = distinct !DILexicalBlock(scope: !4986, file: !126, line: 980, column: 6)
!5008 = !DILocation(line: 980, column: 21, scope: !5007)
!5009 = !DILocation(line: 980, column: 29, scope: !5007)
!5010 = !DILocation(line: 980, column: 6, scope: !4986)
!5011 = !DILocation(line: 981, column: 35, scope: !5012)
!5012 = distinct !DILexicalBlock(scope: !5007, file: !126, line: 980, column: 46)
!5013 = !DILocation(line: 981, column: 3, scope: !5012)
!5014 = !DILocation(line: 982, column: 26, scope: !5012)
!5015 = !DILocation(line: 982, column: 35, scope: !5012)
!5016 = !DILocation(line: 982, column: 3, scope: !5012)
!5017 = !DILocation(line: 983, column: 2, scope: !5012)
!5018 = !DILocation(line: 985, column: 8, scope: !4986)
!5019 = !DILocation(line: 985, column: 13, scope: !4986)
!5020 = !DILocation(line: 986, column: 30, scope: !4986)
!5021 = !DILocation(line: 0, scope: !4853, inlinedAt: !5022)
!5022 = distinct !DILocation(line: 986, column: 2, scope: !4986)
!5023 = !DILocation(line: 656, column: 2, scope: !4853, inlinedAt: !5022)
!5024 = !DILocation(line: 657, column: 2, scope: !4853, inlinedAt: !5022)
!5025 = !DILocation(line: 988, column: 2, scope: !4986)
!5026 = distinct !DISubprogram(name: "imx_thermal_resume", scope: !126, file: !126, line: 991, type: !3198, scopeLine: 992, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5027)
!5027 = !{!5028, !5029, !5030, !5031}
!5028 = !DILocalVariable(name: "dev", arg: 1, scope: !5026, file: !126, line: 991, type: !3146)
!5029 = !DILocalVariable(name: "data", scope: !5026, file: !126, line: 993, type: !4010)
!5030 = !DILocalVariable(name: "map", scope: !5026, file: !126, line: 994, type: !149)
!5031 = !DILocalVariable(name: "ret", scope: !5026, file: !126, line: 995, type: !198)
!5032 = !DILocation(line: 0, scope: !5026)
!5033 = !DILocation(line: 0, scope: !4945, inlinedAt: !5034)
!5034 = distinct !DILocation(line: 993, column: 34, scope: !5026)
!5035 = !DILocation(line: 1026, column: 14, scope: !4945, inlinedAt: !5034)
!5036 = !DILocation(line: 994, column: 29, scope: !5026)
!5037 = !DILocation(line: 997, column: 33, scope: !5026)
!5038 = !DILocation(line: 0, scope: !4810, inlinedAt: !5039)
!5039 = distinct !DILocation(line: 997, column: 8, scope: !5026)
!5040 = !DILocation(line: 643, column: 8, scope: !4810, inlinedAt: !5039)
!5041 = !DILocation(line: 644, column: 6, scope: !4817, inlinedAt: !5039)
!5042 = !DILocation(line: 644, column: 6, scope: !4810, inlinedAt: !5039)
!5043 = !DILocation(line: 646, column: 8, scope: !4810, inlinedAt: !5039)
!5044 = !DILocation(line: 647, column: 6, scope: !4821, inlinedAt: !5039)
!5045 = !DILocation(line: 647, column: 6, scope: !4810, inlinedAt: !5039)
!5046 = !DILocation(line: 648, column: 3, scope: !4821, inlinedAt: !5039)
!5047 = !DILocation(line: 998, column: 6, scope: !5048)
!5048 = distinct !DILexicalBlock(scope: !5026, file: !126, line: 998, column: 6)
!5049 = !DILocation(line: 998, column: 6, scope: !5026)
!5050 = !DILocation(line: 1005, column: 12, scope: !5051)
!5051 = distinct !DILexicalBlock(scope: !5026, file: !126, line: 1005, column: 6)
!5052 = !DILocation(line: 1005, column: 21, scope: !5051)
!5053 = !DILocation(line: 1005, column: 29, scope: !5051)
!5054 = !DILocation(line: 1005, column: 6, scope: !5026)
!5055 = !DILocation(line: 1006, column: 36, scope: !5056)
!5056 = distinct !DILexicalBlock(scope: !5051, file: !126, line: 1005, column: 46)
!5057 = !DILocation(line: 1006, column: 49, scope: !5056)
!5058 = !DILocation(line: 1006, column: 3, scope: !5056)
!5059 = !DILocation(line: 1007, column: 27, scope: !5056)
!5060 = !DILocation(line: 1007, column: 36, scope: !5056)
!5061 = !DILocation(line: 1007, column: 53, scope: !5056)
!5062 = !DILocation(line: 1007, column: 3, scope: !5056)
!5063 = !DILocation(line: 1008, column: 2, scope: !5056)
!5064 = !DILocation(line: 1011, column: 26, scope: !5026)
!5065 = !DILocation(line: 1011, column: 35, scope: !5026)
!5066 = !DILocation(line: 1011, column: 47, scope: !5026)
!5067 = !DILocation(line: 1012, column: 23, scope: !5026)
!5068 = !DILocation(line: 1011, column: 2, scope: !5026)
!5069 = !DILocation(line: 1013, column: 26, scope: !5026)
!5070 = !DILocation(line: 1013, column: 35, scope: !5026)
!5071 = !DILocation(line: 1013, column: 47, scope: !5026)
!5072 = !DILocation(line: 1014, column: 23, scope: !5026)
!5073 = !DILocation(line: 1013, column: 2, scope: !5026)
!5074 = !DILocation(line: 1015, column: 8, scope: !5026)
!5075 = !DILocation(line: 1015, column: 13, scope: !5026)
!5076 = !DILocation(line: 1017, column: 2, scope: !5026)
!5077 = !DILocation(line: 1018, column: 1, scope: !5026)
!5078 = distinct !DISubprogram(name: "thermal_notifier_event", scope: !126, file: !126, line: 703, type: !3890, scopeLine: 705, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5079)
!5079 = !{!5080, !5081, !5082, !5083, !5084}
!5080 = !DILocalVariable(name: "this", arg: 1, scope: !5078, file: !126, line: 703, type: !3883)
!5081 = !DILocalVariable(name: "event", arg: 2, scope: !5078, file: !126, line: 704, type: !259)
!5082 = !DILocalVariable(name: "ptr", arg: 3, scope: !5078, file: !126, line: 704, type: !199)
!5083 = !DILocalVariable(name: "soc_data", scope: !5078, file: !126, line: 706, type: !4031)
!5084 = !DILocalVariable(name: "map", scope: !5078, file: !126, line: 707, type: !149)
!5085 = !DILocation(line: 0, scope: !5078)
!5086 = !DILocation(line: 706, column: 44, scope: !5078)
!5087 = !DILocation(line: 706, column: 62, scope: !5078)
!5088 = !DILocation(line: 707, column: 41, scope: !5078)
!5089 = !DILocation(line: 709, column: 32, scope: !5078)
!5090 = !DILocation(line: 709, column: 2, scope: !5078)
!5091 = !DILocation(line: 711, column: 2, scope: !5078)
!5092 = !DILocation(line: 717, column: 31, scope: !5093)
!5093 = distinct !DILexicalBlock(scope: !5078, file: !126, line: 711, column: 17)
!5094 = !DILocation(line: 717, column: 43, scope: !5093)
!5095 = !DILocation(line: 718, column: 19, scope: !5093)
!5096 = !DILocation(line: 717, column: 3, scope: !5093)
!5097 = !DILocation(line: 719, column: 31, scope: !5093)
!5098 = !DILocation(line: 719, column: 43, scope: !5093)
!5099 = !DILocation(line: 720, column: 19, scope: !5093)
!5100 = !DILocation(line: 719, column: 3, scope: !5093)
!5101 = !DILocation(line: 721, column: 3, scope: !5093)
!5102 = !DILocation(line: 721, column: 21, scope: !5093)
!5103 = !DILocation(line: 721, column: 26, scope: !5093)
!5104 = !DILocation(line: 722, column: 33, scope: !5093)
!5105 = !DILocation(line: 722, column: 3, scope: !5093)
!5106 = !DILocation(line: 723, column: 25, scope: !5093)
!5107 = !DILocation(line: 723, column: 43, scope: !5093)
!5108 = !DILocation(line: 0, scope: !4853, inlinedAt: !5109)
!5109 = distinct !DILocation(line: 723, column: 3, scope: !5093)
!5110 = !DILocation(line: 656, column: 2, scope: !4853, inlinedAt: !5109)
!5111 = !DILocation(line: 657, column: 2, scope: !4853, inlinedAt: !5109)
!5112 = !DILocation(line: 724, column: 3, scope: !5093)
!5113 = !DILocation(line: 728, column: 22, scope: !5093)
!5114 = !DILocation(line: 728, column: 40, scope: !5093)
!5115 = !DILocation(line: 0, scope: !4810, inlinedAt: !5116)
!5116 = distinct !DILocation(line: 728, column: 3, scope: !5093)
!5117 = !DILocation(line: 643, column: 8, scope: !4810, inlinedAt: !5116)
!5118 = !DILocation(line: 644, column: 6, scope: !4817, inlinedAt: !5116)
!5119 = !DILocation(line: 644, column: 6, scope: !4810, inlinedAt: !5116)
!5120 = !DILocation(line: 646, column: 8, scope: !4810, inlinedAt: !5116)
!5121 = !DILocation(line: 647, column: 6, scope: !4821, inlinedAt: !5116)
!5122 = !DILocation(line: 647, column: 6, scope: !4810, inlinedAt: !5116)
!5123 = !DILocation(line: 648, column: 3, scope: !4821, inlinedAt: !5116)
!5124 = !DILocation(line: 729, column: 31, scope: !5093)
!5125 = !DILocation(line: 729, column: 43, scope: !5093)
!5126 = !DILocation(line: 730, column: 19, scope: !5093)
!5127 = !DILocation(line: 729, column: 3, scope: !5093)
!5128 = !DILocation(line: 731, column: 31, scope: !5093)
!5129 = !DILocation(line: 731, column: 43, scope: !5093)
!5130 = !DILocation(line: 732, column: 19, scope: !5093)
!5131 = !DILocation(line: 731, column: 3, scope: !5093)
!5132 = !DILocation(line: 733, column: 3, scope: !5093)
!5133 = !DILocation(line: 733, column: 21, scope: !5093)
!5134 = !DILocation(line: 733, column: 26, scope: !5093)
!5135 = !DILocation(line: 734, column: 32, scope: !5093)
!5136 = !DILocation(line: 734, column: 3, scope: !5093)
!5137 = !DILocation(line: 735, column: 3, scope: !5093)
!5138 = !DILocation(line: 740, column: 16, scope: !5078)
!5139 = !DILocation(line: 740, column: 34, scope: !5078)
!5140 = !DILocation(line: 740, column: 2, scope: !5078)
!5141 = !DILocation(line: 742, column: 2, scope: !5078)
!5142 = distinct !DISubprogram(name: "imx_get_sensor_data", scope: !126, file: !126, line: 597, type: !3940, scopeLine: 598, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5143)
!5143 = !{!5144, !5145, !5146, !5147, !5148}
!5144 = !DILocalVariable(name: "pdev", arg: 1, scope: !5142, file: !126, line: 597, type: !3534)
!5145 = !DILocalVariable(name: "data", scope: !5142, file: !126, line: 599, type: !4010)
!5146 = !DILocalVariable(name: "map", scope: !5142, file: !126, line: 600, type: !149)
!5147 = !DILocalVariable(name: "ret", scope: !5142, file: !126, line: 601, type: !198)
!5148 = !DILocalVariable(name: "val", scope: !5142, file: !126, line: 602, type: !163)
!5149 = !DILocation(line: 0, scope: !5142)
!5150 = !DILocation(line: 0, scope: !4936, inlinedAt: !5151)
!5151 = distinct !DILocation(line: 599, column: 34, scope: !5142)
!5152 = !DILocation(line: 0, scope: !4945, inlinedAt: !5153)
!5153 = distinct !DILocation(line: 213, column: 9, scope: !4936, inlinedAt: !5151)
!5154 = !DILocation(line: 1026, column: 14, scope: !4945, inlinedAt: !5153)
!5155 = !DILocation(line: 602, column: 2, scope: !5142)
!5156 = !DILocation(line: 604, column: 46, scope: !5142)
!5157 = !DILocation(line: 604, column: 50, scope: !5142)
!5158 = !DILocation(line: 604, column: 8, scope: !5142)
!5159 = !DILocation(line: 0, scope: !4640, inlinedAt: !5160)
!5160 = distinct !DILocation(line: 606, column: 6, scope: !5161)
!5161 = distinct !DILexicalBlock(scope: !5142, file: !126, line: 606, column: 6)
!5162 = !DILocation(line: 36, column: 9, scope: !4640, inlinedAt: !5160)
!5163 = !DILocation(line: 606, column: 6, scope: !5142)
!5164 = !DILocation(line: 31, column: 9, scope: !4651, inlinedAt: !5165)
!5165 = distinct !DILocation(line: 607, column: 9, scope: !5166)
!5166 = distinct !DILexicalBlock(scope: !5161, file: !126, line: 606, column: 19)
!5167 = !DILocation(line: 0, scope: !4651, inlinedAt: !5165)
!5168 = !DILocation(line: 608, column: 3, scope: !5166)
!5169 = !DILocation(line: 609, column: 3, scope: !5166)
!5170 = !DILocation(line: 612, column: 12, scope: !5171)
!5171 = distinct !DILexicalBlock(scope: !5142, file: !126, line: 612, column: 6)
!5172 = !DILocation(line: 612, column: 21, scope: !5171)
!5173 = !DILocation(line: 612, column: 29, scope: !5171)
!5174 = !DILocation(line: 612, column: 6, scope: !5142)
!5175 = !DILocation(line: 0, scope: !5171)
!5176 = !DILocation(line: 617, column: 6, scope: !5177)
!5177 = distinct !DILexicalBlock(scope: !5142, file: !126, line: 617, column: 6)
!5178 = !DILocation(line: 617, column: 6, scope: !5142)
!5179 = !DILocation(line: 618, column: 3, scope: !5180)
!5180 = distinct !DILexicalBlock(scope: !5177, file: !126, line: 617, column: 11)
!5181 = !DILocation(line: 619, column: 3, scope: !5180)
!5182 = !DILocation(line: 622, column: 6, scope: !5183)
!5183 = distinct !DILexicalBlock(scope: !5142, file: !126, line: 622, column: 6)
!5184 = !DILocation(line: 622, column: 15, scope: !5183)
!5185 = !DILocation(line: 623, column: 3, scope: !5186)
!5186 = distinct !DILexicalBlock(scope: !5183, file: !126, line: 622, column: 29)
!5187 = !DILocation(line: 624, column: 3, scope: !5186)
!5188 = !DILocation(line: 627, column: 12, scope: !5189)
!5189 = distinct !DILexicalBlock(scope: !5142, file: !126, line: 627, column: 6)
!5190 = !DILocation(line: 627, column: 21, scope: !5189)
!5191 = !DILocation(line: 627, column: 29, scope: !5189)
!5192 = !DILocation(line: 627, column: 6, scope: !5142)
!5193 = !DILocalVariable(name: "data", arg: 1, scope: !5194, file: !126, line: 592, type: !4010)
!5194 = distinct !DISubprogram(name: "imx7_calibrate_data", scope: !126, file: !126, line: 592, type: !5195, scopeLine: 593, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5197)
!5195 = !DISubroutineType(types: !5196)
!5196 = !{null, !4010, !163}
!5197 = !{!5193, !5198}
!5198 = !DILocalVariable(name: "val", arg: 2, scope: !5194, file: !126, line: 592, type: !163)
!5199 = !DILocation(line: 0, scope: !5194, inlinedAt: !5200)
!5200 = distinct !DILocation(line: 628, column: 3, scope: !5189)
!5201 = !DILocation(line: 594, column: 18, scope: !5194, inlinedAt: !5200)
!5202 = !DILocation(line: 594, column: 24, scope: !5194, inlinedAt: !5200)
!5203 = !DILocation(line: 628, column: 3, scope: !5189)
!5204 = !DILocalVariable(name: "data", arg: 1, scope: !5205, file: !126, line: 545, type: !4010)
!5205 = distinct !DISubprogram(name: "imx6_calibrate_data", scope: !126, file: !126, line: 545, type: !5195, scopeLine: 546, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5206)
!5206 = !{!5204, !5207, !5208, !5209, !5210, !5211, !5212, !5213, !5215, !5216, !5220, !5221, !5223, !5224, !5225, !5226, !5227, !5228, !5229, !5233, !5235, !5236, !5240, !5241, !5243, !5244, !5245, !5246, !5247, !5248, !5249}
!5207 = !DILocalVariable(name: "val", arg: 2, scope: !5205, file: !126, line: 545, type: !163)
!5208 = !DILocalVariable(name: "t1", scope: !5205, file: !126, line: 547, type: !198)
!5209 = !DILocalVariable(name: "t2", scope: !5205, file: !126, line: 547, type: !198)
!5210 = !DILocalVariable(name: "n1", scope: !5205, file: !126, line: 547, type: !198)
!5211 = !DILocalVariable(name: "n2", scope: !5205, file: !126, line: 547, type: !198)
!5212 = !DILocalVariable(name: "temp64", scope: !5205, file: !126, line: 548, type: !341)
!5213 = !DILocalVariable(name: "__base", scope: !5214, file: !126, line: 581, type: !481)
!5214 = distinct !DILexicalBlock(scope: !5205, file: !126, line: 581, column: 2)
!5215 = !DILocalVariable(name: "__rem", scope: !5214, file: !126, line: 581, type: !481)
!5216 = !DILocalVariable(name: "__res_lo", scope: !5217, file: !126, line: 581, type: !481)
!5217 = distinct !DILexicalBlock(scope: !5218, file: !126, line: 581, column: 2)
!5218 = distinct !DILexicalBlock(scope: !5219, file: !126, line: 581, column: 2)
!5219 = distinct !DILexicalBlock(scope: !5214, file: !126, line: 581, column: 2)
!5220 = !DILocalVariable(name: "__n_lo", scope: !5217, file: !126, line: 581, type: !481)
!5221 = !DILocalVariable(name: "___res", scope: !5222, file: !126, line: 581, type: !3898)
!5222 = distinct !DILexicalBlock(scope: !5217, file: !126, line: 581, column: 2)
!5223 = !DILocalVariable(name: "___x", scope: !5222, file: !126, line: 581, type: !3898)
!5224 = !DILocalVariable(name: "___t", scope: !5222, file: !126, line: 581, type: !3898)
!5225 = !DILocalVariable(name: "___m", scope: !5222, file: !126, line: 581, type: !3898)
!5226 = !DILocalVariable(name: "___n", scope: !5222, file: !126, line: 581, type: !3898)
!5227 = !DILocalVariable(name: "___p", scope: !5222, file: !126, line: 581, type: !481)
!5228 = !DILocalVariable(name: "___bias", scope: !5222, file: !126, line: 581, type: !481)
!5229 = !DILocalVariable(name: "___bits", scope: !5230, file: !126, line: 581, type: !481)
!5230 = distinct !DILexicalBlock(scope: !5231, file: !126, line: 581, column: 2)
!5231 = distinct !DILexicalBlock(scope: !5232, file: !126, line: 581, column: 2)
!5232 = distinct !DILexicalBlock(scope: !5222, file: !126, line: 581, column: 2)
!5233 = !DILocalVariable(name: "__base", scope: !5234, file: !126, line: 584, type: !481)
!5234 = distinct !DILexicalBlock(scope: !5205, file: !126, line: 584, column: 2)
!5235 = !DILocalVariable(name: "__rem", scope: !5234, file: !126, line: 584, type: !481)
!5236 = !DILocalVariable(name: "__res_lo", scope: !5237, file: !126, line: 584, type: !481)
!5237 = distinct !DILexicalBlock(scope: !5238, file: !126, line: 584, column: 2)
!5238 = distinct !DILexicalBlock(scope: !5239, file: !126, line: 584, column: 2)
!5239 = distinct !DILexicalBlock(scope: !5234, file: !126, line: 584, column: 2)
!5240 = !DILocalVariable(name: "__n_lo", scope: !5237, file: !126, line: 584, type: !481)
!5241 = !DILocalVariable(name: "___res", scope: !5242, file: !126, line: 584, type: !3898)
!5242 = distinct !DILexicalBlock(scope: !5237, file: !126, line: 584, column: 2)
!5243 = !DILocalVariable(name: "___x", scope: !5242, file: !126, line: 584, type: !3898)
!5244 = !DILocalVariable(name: "___t", scope: !5242, file: !126, line: 584, type: !3898)
!5245 = !DILocalVariable(name: "___m", scope: !5242, file: !126, line: 584, type: !3898)
!5246 = !DILocalVariable(name: "___n", scope: !5242, file: !126, line: 584, type: !3898)
!5247 = !DILocalVariable(name: "___p", scope: !5242, file: !126, line: 584, type: !481)
!5248 = !DILocalVariable(name: "___bias", scope: !5242, file: !126, line: 584, type: !481)
!5249 = !DILocalVariable(name: "___bits", scope: !5250, file: !126, line: 584, type: !481)
!5250 = distinct !DILexicalBlock(scope: !5251, file: !126, line: 584, column: 2)
!5251 = distinct !DILexicalBlock(scope: !5252, file: !126, line: 584, column: 2)
!5252 = distinct !DILexicalBlock(scope: !5242, file: !126, line: 584, column: 2)
!5253 = !DILocation(line: 0, scope: !5205, inlinedAt: !5254)
!5254 = distinct !DILocation(line: 630, column: 3, scope: !5189)
!5255 = !DILocation(line: 557, column: 11, scope: !5205, inlinedAt: !5254)
!5256 = !DILocation(line: 581, column: 2, scope: !5214, inlinedAt: !5254)
!5257 = !DILocation(line: 0, scope: !5214, inlinedAt: !5254)
!5258 = !DILocalVariable(name: "n", arg: 1, scope: !5259, file: !5260, line: 46, type: !259)
!5259 = distinct !DISubprogram(name: "is_power_of_2", scope: !5260, file: !5260, line: 46, type: !5261, scopeLine: 47, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5263)
!5260 = !DIFile(filename: "./include/linux/log2.h", directory: "/home/swb/ldr-linux")
!5261 = !DISubroutineType(types: !5262)
!5262 = !{!186, !259}
!5263 = !{!5258}
!5264 = !DILocation(line: 0, scope: !5259, inlinedAt: !5265)
!5265 = distinct !DILocation(line: 581, column: 2, scope: !5219, inlinedAt: !5254)
!5266 = !DILocalVariable(name: "base", arg: 2, scope: !5267, file: !5268, line: 33, type: !481)
!5267 = distinct !DISubprogram(name: "__div64_32", scope: !5268, file: !5268, line: 33, type: !5269, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5271)
!5268 = !DIFile(filename: "./arch/arm/include/asm/div64.h", directory: "/home/swb/ldr-linux")
!5269 = !DISubroutineType(types: !5270)
!5270 = !{!481, !3897, !481}
!5271 = !{!5272, !5266, !5273, !5274, !5275, !5276}
!5272 = !DILocalVariable(name: "n", arg: 1, scope: !5267, file: !5268, line: 33, type: !3897)
!5273 = !DILocalVariable(name: "__base", scope: !5267, file: !5268, line: 35, type: !7)
!5274 = !DILocalVariable(name: "__n", scope: !5267, file: !5268, line: 36, type: !342)
!5275 = !DILocalVariable(name: "__res", scope: !5267, file: !5268, line: 37, type: !342)
!5276 = !DILocalVariable(name: "__rem", scope: !5267, file: !5268, line: 38, type: !7)
!5277 = !DILocation(line: 0, scope: !5267, inlinedAt: !5278)
!5278 = distinct !DILocation(line: 581, column: 2, scope: !5279, inlinedAt: !5254)
!5279 = distinct !DILexicalBlock(scope: !5218, file: !126, line: 581, column: 2)
!5280 = !DILocation(line: 39, column: 2, scope: !5267, inlinedAt: !5278)
!5281 = !{i32 -2147064376, i32 -2147064096, i32 -2147063757, i32 -2147063423, i32 -2147063089}
!5282 = !DILocation(line: 582, column: 8, scope: !5205, inlinedAt: !5254)
!5283 = !DILocation(line: 582, column: 11, scope: !5205, inlinedAt: !5254)
!5284 = !DILocation(line: 0, scope: !5234, inlinedAt: !5254)
!5285 = !DILocation(line: 0, scope: !5259, inlinedAt: !5286)
!5286 = distinct !DILocation(line: 584, column: 2, scope: !5239, inlinedAt: !5254)
!5287 = !DILocation(line: 0, scope: !5237, inlinedAt: !5254)
!5288 = !DILocation(line: 0, scope: !5242, inlinedAt: !5254)
!5289 = !DILocalVariable(name: "m", arg: 1, scope: !5290, file: !5268, line: 75, type: !3898)
!5290 = distinct !DISubprogram(name: "__arch_xprod_64", scope: !5268, file: !5268, line: 75, type: !5291, scopeLine: 76, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5293)
!5291 = !DISubroutineType(types: !5292)
!5292 = !{!3898, !3898, !3898, !186}
!5293 = !{!5289, !5294, !5295, !5296, !5297}
!5294 = !DILocalVariable(name: "n", arg: 2, scope: !5290, file: !5268, line: 75, type: !3898)
!5295 = !DILocalVariable(name: "bias", arg: 3, scope: !5290, file: !5268, line: 75, type: !186)
!5296 = !DILocalVariable(name: "res", scope: !5290, file: !5268, line: 77, type: !342)
!5297 = !DILocalVariable(name: "tmp", scope: !5290, file: !5268, line: 78, type: !7)
!5298 = !DILocation(line: 0, scope: !5290, inlinedAt: !5299)
!5299 = distinct !DILocation(line: 584, column: 2, scope: !5242, inlinedAt: !5254)
!5300 = !DILocation(line: 94, column: 3, scope: !5301, inlinedAt: !5299)
!5301 = distinct !DILexicalBlock(scope: !5302, file: !5268, line: 93, column: 9)
!5302 = distinct !DILexicalBlock(scope: !5303, file: !5268, line: 86, column: 13)
!5303 = distinct !DILexicalBlock(scope: !5290, file: !5268, line: 80, column: 6)
!5304 = !{i32 417433, i32 417460, i32 417482, i32 417510}
!5305 = !DILocation(line: 112, column: 3, scope: !5306, inlinedAt: !5299)
!5306 = distinct !DILexicalBlock(scope: !5307, file: !5268, line: 111, column: 9)
!5307 = distinct !DILexicalBlock(scope: !5290, file: !5268, line: 103, column: 6)
!5308 = !{i32 417841, i32 417868, i32 417901, i32 417922, i32 417949, i32 417975}
!5309 = !DILocation(line: 0, scope: !5239, inlinedAt: !5254)
!5310 = !DILocation(line: 585, column: 16, scope: !5205, inlinedAt: !5254)
!5311 = !DILocation(line: 585, column: 27, scope: !5205, inlinedAt: !5254)
!5312 = !DILocation(line: 585, column: 13, scope: !5205, inlinedAt: !5254)
!5313 = !DILocation(line: 0, scope: !5189)
!5314 = !DILocation(line: 633, column: 21, scope: !5315)
!5315 = distinct !DILexicalBlock(scope: !5142, file: !126, line: 633, column: 6)
!5316 = !DILocation(line: 633, column: 29, scope: !5315)
!5317 = !DILocation(line: 633, column: 6, scope: !5142)
!5318 = !DILocation(line: 0, scope: !5315)
!5319 = !DILocation(line: 638, column: 6, scope: !5320)
!5320 = distinct !DILexicalBlock(scope: !5142, file: !126, line: 638, column: 6)
!5321 = !DILocation(line: 638, column: 6, scope: !5142)
!5322 = !DILocation(line: 639, column: 3, scope: !5323)
!5323 = distinct !DILexicalBlock(scope: !5320, file: !126, line: 638, column: 11)
!5324 = !DILocation(line: 640, column: 3, scope: !5323)
!5325 = !DILocation(line: 644, column: 11, scope: !5142)
!5326 = !DILocation(line: 644, column: 15, scope: !5142)
!5327 = !DILocation(line: 644, column: 21, scope: !5142)
!5328 = !DILocation(line: 644, column: 2, scope: !5142)
!5329 = !DILocation(line: 0, scope: !5330)
!5330 = distinct !DILexicalBlock(scope: !5142, file: !126, line: 644, column: 28)
!5331 = !DILocation(line: 667, column: 39, scope: !5142)
!5332 = !DILocation(line: 667, column: 8, scope: !5142)
!5333 = !DILocation(line: 667, column: 22, scope: !5142)
!5334 = !DILocation(line: 668, column: 38, scope: !5142)
!5335 = !DILocation(line: 668, column: 8, scope: !5142)
!5336 = !DILocation(line: 668, column: 21, scope: !5142)
!5337 = !DILocation(line: 670, column: 2, scope: !5142)
!5338 = !DILocation(line: 671, column: 1, scope: !5142)
!5339 = distinct !DISubprogram(name: "imx_set_alarm_temp", scope: !126, file: !126, line: 266, type: !5340, scopeLine: 268, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5342)
!5340 = !DISubroutineType(types: !5341)
!5341 = !{null, !4010, !198}
!5342 = !{!5343, !5344, !5345, !5346, !5347}
!5343 = !DILocalVariable(name: "data", arg: 1, scope: !5339, file: !126, line: 266, type: !4010)
!5344 = !DILocalVariable(name: "alarm_temp", arg: 2, scope: !5339, file: !126, line: 267, type: !198)
!5345 = !DILocalVariable(name: "soc_data", scope: !5339, file: !126, line: 269, type: !4031)
!5346 = !DILocalVariable(name: "map", scope: !5339, file: !126, line: 270, type: !149)
!5347 = !DILocalVariable(name: "alarm_value", scope: !5339, file: !126, line: 271, type: !198)
!5348 = !DILocation(line: 0, scope: !5339)
!5349 = !DILocation(line: 269, column: 50, scope: !5339)
!5350 = !DILocation(line: 270, column: 29, scope: !5339)
!5351 = !DILocation(line: 273, column: 8, scope: !5339)
!5352 = !DILocation(line: 273, column: 19, scope: !5339)
!5353 = !DILocation(line: 275, column: 21, scope: !5354)
!5354 = distinct !DILexicalBlock(scope: !5339, file: !126, line: 275, column: 6)
!5355 = !DILocation(line: 275, column: 29, scope: !5354)
!5356 = !DILocation(line: 275, column: 6, scope: !5339)
!5357 = !DILocation(line: 276, column: 28, scope: !5354)
!5358 = !DILocation(line: 276, column: 43, scope: !5354)
!5359 = !DILocation(line: 276, column: 35, scope: !5354)
!5360 = !DILocation(line: 276, column: 46, scope: !5354)
!5361 = !DILocation(line: 276, column: 3, scope: !5354)
!5362 = !DILocation(line: 278, column: 24, scope: !5354)
!5363 = !DILocation(line: 278, column: 27, scope: !5354)
!5364 = !DILocation(line: 278, column: 49, scope: !5354)
!5365 = !DILocation(line: 278, column: 41, scope: !5354)
!5366 = !DILocation(line: 0, scope: !5354)
!5367 = !DILocation(line: 280, column: 30, scope: !5339)
!5368 = !DILocation(line: 280, column: 46, scope: !5339)
!5369 = !DILocation(line: 281, column: 18, scope: !5339)
!5370 = !DILocation(line: 280, column: 2, scope: !5339)
!5371 = !DILocation(line: 282, column: 30, scope: !5339)
!5372 = !DILocation(line: 282, column: 46, scope: !5339)
!5373 = !DILocation(line: 283, column: 33, scope: !5339)
!5374 = !DILocation(line: 283, column: 20, scope: !5339)
!5375 = !DILocation(line: 282, column: 2, scope: !5339)
!5376 = !DILocation(line: 284, column: 1, scope: !5339)
!5377 = distinct !DISubprogram(name: "imx_set_panic_temp", scope: !126, file: !126, line: 248, type: !5340, scopeLine: 250, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5378)
!5378 = !{!5379, !5380, !5381, !5382, !5383}
!5379 = !DILocalVariable(name: "data", arg: 1, scope: !5377, file: !126, line: 248, type: !4010)
!5380 = !DILocalVariable(name: "panic_temp", arg: 2, scope: !5377, file: !126, line: 249, type: !198)
!5381 = !DILocalVariable(name: "soc_data", scope: !5377, file: !126, line: 251, type: !4031)
!5382 = !DILocalVariable(name: "map", scope: !5377, file: !126, line: 252, type: !149)
!5383 = !DILocalVariable(name: "critical_value", scope: !5377, file: !126, line: 253, type: !198)
!5384 = !DILocation(line: 0, scope: !5377)
!5385 = !DILocation(line: 251, column: 50, scope: !5377)
!5386 = !DILocation(line: 252, column: 29, scope: !5377)
!5387 = !DILocation(line: 255, column: 21, scope: !5388)
!5388 = distinct !DILexicalBlock(scope: !5377, file: !126, line: 255, column: 6)
!5389 = !DILocation(line: 255, column: 29, scope: !5388)
!5390 = !DILocation(line: 255, column: 6, scope: !5377)
!5391 = !DILocation(line: 256, column: 31, scope: !5388)
!5392 = !DILocation(line: 256, column: 46, scope: !5388)
!5393 = !DILocation(line: 256, column: 38, scope: !5388)
!5394 = !DILocation(line: 256, column: 49, scope: !5388)
!5395 = !DILocation(line: 256, column: 3, scope: !5388)
!5396 = !DILocation(line: 258, column: 27, scope: !5388)
!5397 = !DILocation(line: 258, column: 30, scope: !5388)
!5398 = !DILocation(line: 258, column: 52, scope: !5388)
!5399 = !DILocation(line: 258, column: 44, scope: !5388)
!5400 = !DILocation(line: 0, scope: !5388)
!5401 = !DILocation(line: 260, column: 30, scope: !5377)
!5402 = !DILocation(line: 260, column: 47, scope: !5377)
!5403 = !DILocation(line: 261, column: 18, scope: !5377)
!5404 = !DILocation(line: 260, column: 2, scope: !5377)
!5405 = !DILocation(line: 262, column: 30, scope: !5377)
!5406 = !DILocation(line: 262, column: 47, scope: !5377)
!5407 = !DILocation(line: 263, column: 36, scope: !5377)
!5408 = !DILocation(line: 263, column: 23, scope: !5377)
!5409 = !DILocation(line: 262, column: 2, scope: !5377)
!5410 = !DILocation(line: 264, column: 1, scope: !5377)
!5411 = distinct !DISubprogram(name: "imx_thermal_alarm_irq", scope: !126, file: !126, line: 673, type: !5412, scopeLine: 674, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5415)
!5412 = !DISubroutineType(types: !5413)
!5413 = !{!5414, !198, !199}
!5414 = !DIDerivedType(tag: DW_TAG_typedef, name: "irqreturn_t", file: !137, line: 17, baseType: !136)
!5415 = !{!5416, !5417, !5418}
!5416 = !DILocalVariable(name: "irq", arg: 1, scope: !5411, file: !126, line: 673, type: !198)
!5417 = !DILocalVariable(name: "dev", arg: 2, scope: !5411, file: !126, line: 673, type: !199)
!5418 = !DILocalVariable(name: "data", scope: !5411, file: !126, line: 675, type: !4010)
!5419 = !DILocation(line: 0, scope: !5411)
!5420 = !DILocation(line: 677, column: 2, scope: !5411)
!5421 = !DILocation(line: 678, column: 8, scope: !5411)
!5422 = !DILocation(line: 678, column: 20, scope: !5411)
!5423 = !DILocation(line: 680, column: 2, scope: !5411)
!5424 = distinct !DISubprogram(name: "imx_thermal_alarm_irq_thread", scope: !126, file: !126, line: 683, type: !5412, scopeLine: 684, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5425)
!5425 = !{!5426, !5427, !5428}
!5426 = !DILocalVariable(name: "irq", arg: 1, scope: !5424, file: !126, line: 683, type: !198)
!5427 = !DILocalVariable(name: "dev", arg: 2, scope: !5424, file: !126, line: 683, type: !199)
!5428 = !DILocalVariable(name: "data", scope: !5424, file: !126, line: 685, type: !4010)
!5429 = !DILocation(line: 0, scope: !5424)
!5430 = !DILocation(line: 690, column: 35, scope: !5424)
!5431 = !DILocation(line: 690, column: 2, scope: !5424)
!5432 = !DILocation(line: 692, column: 2, scope: !5424)
!5433 = distinct !DISubprogram(name: "imx_bind", scope: !126, file: !126, line: 480, type: !3742, scopeLine: 482, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5434)
!5434 = !{!5435, !5436, !5437}
!5435 = !DILocalVariable(name: "tz", arg: 1, scope: !5433, file: !126, line: 480, type: !3696)
!5436 = !DILocalVariable(name: "cdev", arg: 2, scope: !5433, file: !126, line: 481, type: !3669)
!5437 = !DILocalVariable(name: "ret", scope: !5433, file: !126, line: 483, type: !198)
!5438 = !DILocation(line: 0, scope: !5433)
!5439 = !DILocation(line: 485, column: 8, scope: !5433)
!5440 = !DILocation(line: 489, column: 6, scope: !5441)
!5441 = distinct !DILexicalBlock(scope: !5433, file: !126, line: 489, column: 6)
!5442 = !DILocation(line: 489, column: 6, scope: !5433)
!5443 = !DILocation(line: 490, column: 16, scope: !5444)
!5444 = distinct !DILexicalBlock(scope: !5441, file: !126, line: 489, column: 11)
!5445 = !DILocation(line: 492, column: 4, scope: !5444)
!5446 = !DILocation(line: 492, column: 14, scope: !5444)
!5447 = !DILocation(line: 490, column: 3, scope: !5444)
!5448 = !DILocation(line: 493, column: 3, scope: !5444)
!5449 = !DILocation(line: 497, column: 1, scope: !5433)
!5450 = distinct !DISubprogram(name: "imx_unbind", scope: !126, file: !126, line: 499, type: !3742, scopeLine: 501, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5451)
!5451 = !{!5452, !5453, !5454}
!5452 = !DILocalVariable(name: "tz", arg: 1, scope: !5450, file: !126, line: 499, type: !3696)
!5453 = !DILocalVariable(name: "cdev", arg: 2, scope: !5450, file: !126, line: 500, type: !3669)
!5454 = !DILocalVariable(name: "ret", scope: !5450, file: !126, line: 502, type: !198)
!5455 = !DILocation(line: 0, scope: !5450)
!5456 = !DILocation(line: 504, column: 8, scope: !5450)
!5457 = !DILocation(line: 505, column: 6, scope: !5458)
!5458 = distinct !DILexicalBlock(scope: !5450, file: !126, line: 505, column: 6)
!5459 = !DILocation(line: 505, column: 6, scope: !5450)
!5460 = !DILocation(line: 506, column: 16, scope: !5461)
!5461 = distinct !DILexicalBlock(scope: !5458, file: !126, line: 505, column: 11)
!5462 = !DILocation(line: 508, column: 4, scope: !5461)
!5463 = !DILocation(line: 508, column: 14, scope: !5461)
!5464 = !DILocation(line: 506, column: 3, scope: !5461)
!5465 = !DILocation(line: 509, column: 3, scope: !5461)
!5466 = !DILocation(line: 513, column: 1, scope: !5450)
!5467 = distinct !DISubprogram(name: "imx_get_temp", scope: !126, file: !126, line: 286, type: !3747, scopeLine: 287, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5468)
!5468 = !{!5469, !5470, !5471, !5472, !5473, !5474, !5475, !5476}
!5469 = !DILocalVariable(name: "tz", arg: 1, scope: !5467, file: !126, line: 286, type: !3696)
!5470 = !DILocalVariable(name: "temp", arg: 2, scope: !5467, file: !126, line: 286, type: !536)
!5471 = !DILocalVariable(name: "data", scope: !5467, file: !126, line: 288, type: !4010)
!5472 = !DILocalVariable(name: "soc_data", scope: !5467, file: !126, line: 289, type: !4031)
!5473 = !DILocalVariable(name: "map", scope: !5467, file: !126, line: 290, type: !149)
!5474 = !DILocalVariable(name: "n_meas", scope: !5467, file: !126, line: 291, type: !7)
!5475 = !DILocalVariable(name: "wait", scope: !5467, file: !126, line: 292, type: !186)
!5476 = !DILocalVariable(name: "val", scope: !5467, file: !126, line: 293, type: !163)
!5477 = !DILocation(line: 0, scope: !5467)
!5478 = !DILocation(line: 288, column: 38, scope: !5467)
!5479 = !DILocation(line: 289, column: 50, scope: !5467)
!5480 = !DILocation(line: 290, column: 29, scope: !5467)
!5481 = !DILocation(line: 293, column: 2, scope: !5467)
!5482 = !DILocation(line: 295, column: 20, scope: !5467)
!5483 = !DILocation(line: 295, column: 2, scope: !5467)
!5484 = !DILocation(line: 296, column: 12, scope: !5485)
!5485 = distinct !DILexicalBlock(scope: !5467, file: !126, line: 296, column: 6)
!5486 = !DILocation(line: 296, column: 17, scope: !5485)
!5487 = !DILocation(line: 296, column: 6, scope: !5467)
!5488 = !DILocation(line: 298, column: 30, scope: !5489)
!5489 = distinct !DILexicalBlock(scope: !5485, file: !126, line: 296, column: 44)
!5490 = !DILocation(line: 298, column: 3, scope: !5489)
!5491 = !DILocation(line: 299, column: 12, scope: !5489)
!5492 = !DILocation(line: 299, column: 28, scope: !5489)
!5493 = !DILocation(line: 299, column: 16, scope: !5489)
!5494 = !DILocation(line: 299, column: 10, scope: !5489)
!5495 = !DILocation(line: 319, column: 6, scope: !5467)
!5496 = !DILocation(line: 306, column: 28, scope: !5497)
!5497 = distinct !DILexicalBlock(scope: !5485, file: !126, line: 300, column: 9)
!5498 = !DILocation(line: 0, scope: !4810, inlinedAt: !5499)
!5499 = distinct !DILocation(line: 306, column: 3, scope: !5497)
!5500 = !DILocation(line: 643, column: 8, scope: !4810, inlinedAt: !5499)
!5501 = !DILocation(line: 644, column: 6, scope: !4817, inlinedAt: !5499)
!5502 = !DILocation(line: 644, column: 6, scope: !4810, inlinedAt: !5499)
!5503 = !DILocation(line: 646, column: 8, scope: !4810, inlinedAt: !5499)
!5504 = !DILocation(line: 647, column: 6, scope: !4821, inlinedAt: !5499)
!5505 = !DILocation(line: 647, column: 6, scope: !4810, inlinedAt: !5499)
!5506 = !DILocation(line: 648, column: 3, scope: !4821, inlinedAt: !5499)
!5507 = !DILocation(line: 307, column: 31, scope: !5497)
!5508 = !DILocation(line: 307, column: 43, scope: !5497)
!5509 = !DILocation(line: 308, column: 18, scope: !5497)
!5510 = !DILocation(line: 307, column: 3, scope: !5497)
!5511 = !DILocation(line: 309, column: 31, scope: !5497)
!5512 = !DILocation(line: 309, column: 43, scope: !5497)
!5513 = !DILocation(line: 310, column: 18, scope: !5497)
!5514 = !DILocation(line: 309, column: 3, scope: !5497)
!5515 = !DILocation(line: 326, column: 13, scope: !5516)
!5516 = distinct !DILexicalBlock(scope: !5517, file: !126, line: 326, column: 7)
!5517 = distinct !DILexicalBlock(scope: !5518, file: !126, line: 319, column: 12)
!5518 = distinct !DILexicalBlock(scope: !5467, file: !126, line: 319, column: 6)
!5519 = !DILocation(line: 326, column: 22, scope: !5516)
!5520 = !DILocation(line: 326, column: 30, scope: !5516)
!5521 = !DILocation(line: 326, column: 49, scope: !5516)
!5522 = !DILocation(line: 326, column: 46, scope: !5516)
!5523 = !DILocation(line: 327, column: 4, scope: !5516)
!5524 = !DILocation(line: 329, column: 4, scope: !5516)
!5525 = !DILocation(line: 330, column: 30, scope: !5517)
!5526 = !DILocation(line: 330, column: 3, scope: !5517)
!5527 = !DILocation(line: 331, column: 2, scope: !5517)
!5528 = !DILocation(line: 333, column: 12, scope: !5529)
!5529 = distinct !DILexicalBlock(scope: !5467, file: !126, line: 333, column: 6)
!5530 = !DILocation(line: 333, column: 17, scope: !5529)
!5531 = !DILocation(line: 333, column: 6, scope: !5467)
!5532 = !DILocation(line: 334, column: 31, scope: !5533)
!5533 = distinct !DILexicalBlock(scope: !5529, file: !126, line: 333, column: 44)
!5534 = !DILocation(line: 334, column: 43, scope: !5533)
!5535 = !DILocation(line: 335, column: 19, scope: !5533)
!5536 = !DILocation(line: 334, column: 3, scope: !5533)
!5537 = !DILocation(line: 336, column: 31, scope: !5533)
!5538 = !DILocation(line: 336, column: 43, scope: !5533)
!5539 = !DILocation(line: 337, column: 19, scope: !5533)
!5540 = !DILocation(line: 336, column: 3, scope: !5533)
!5541 = !DILocation(line: 338, column: 31, scope: !5533)
!5542 = !DILocation(line: 0, scope: !4853, inlinedAt: !5543)
!5543 = distinct !DILocation(line: 338, column: 3, scope: !5533)
!5544 = !DILocation(line: 656, column: 2, scope: !4853, inlinedAt: !5543)
!5545 = !DILocation(line: 657, column: 2, scope: !4853, inlinedAt: !5543)
!5546 = !DILocation(line: 339, column: 2, scope: !5533)
!5547 = !DILocation(line: 341, column: 7, scope: !5548)
!5548 = distinct !DILexicalBlock(scope: !5467, file: !126, line: 341, column: 6)
!5549 = !DILocation(line: 341, column: 25, scope: !5548)
!5550 = !DILocation(line: 341, column: 30, scope: !5548)
!5551 = !DILocation(line: 341, column: 46, scope: !5548)
!5552 = !DILocation(line: 341, column: 34, scope: !5548)
!5553 = !DILocation(line: 341, column: 63, scope: !5548)
!5554 = !DILocation(line: 341, column: 6, scope: !5467)
!5555 = !DILocation(line: 347, column: 12, scope: !5467)
!5556 = !DILocation(line: 347, column: 28, scope: !5467)
!5557 = !DILocation(line: 347, column: 16, scope: !5467)
!5558 = !DILocation(line: 347, column: 58, scope: !5467)
!5559 = !DILocation(line: 347, column: 45, scope: !5467)
!5560 = !DILocation(line: 349, column: 16, scope: !5467)
!5561 = !DILocation(line: 349, column: 36, scope: !5467)
!5562 = !DILocation(line: 349, column: 28, scope: !5467)
!5563 = !DILocation(line: 349, column: 19, scope: !5467)
!5564 = !DILocation(line: 349, column: 8, scope: !5467)
!5565 = !DILocation(line: 350, column: 12, scope: !5566)
!5566 = distinct !DILexicalBlock(scope: !5467, file: !126, line: 350, column: 6)
!5567 = !DILocation(line: 350, column: 21, scope: !5566)
!5568 = !DILocation(line: 350, column: 29, scope: !5566)
!5569 = !DILocation(line: 350, column: 6, scope: !5467)
!5570 = !DILocation(line: 351, column: 27, scope: !5566)
!5571 = !DILocation(line: 351, column: 19, scope: !5566)
!5572 = !DILocation(line: 351, column: 36, scope: !5566)
!5573 = !DILocation(line: 351, column: 3, scope: !5566)
!5574 = !DILocation(line: 353, column: 17, scope: !5566)
!5575 = !DILocation(line: 353, column: 37, scope: !5566)
!5576 = !DILocation(line: 353, column: 29, scope: !5566)
!5577 = !DILocation(line: 353, column: 20, scope: !5566)
!5578 = !DILocation(line: 0, scope: !5566)
!5579 = !DILocation(line: 356, column: 12, scope: !5580)
!5580 = distinct !DILexicalBlock(scope: !5467, file: !126, line: 356, column: 6)
!5581 = !DILocation(line: 356, column: 21, scope: !5580)
!5582 = !DILocation(line: 356, column: 29, scope: !5580)
!5583 = !DILocation(line: 356, column: 6, scope: !5467)
!5584 = !DILocation(line: 357, column: 13, scope: !5585)
!5585 = distinct !DILexicalBlock(scope: !5586, file: !126, line: 357, column: 7)
!5586 = distinct !DILexicalBlock(scope: !5580, file: !126, line: 356, column: 47)
!5587 = !DILocation(line: 357, column: 33, scope: !5585)
!5588 = !DILocation(line: 357, column: 24, scope: !5585)
!5589 = !DILocation(line: 358, column: 10, scope: !5585)
!5590 = !DILocation(line: 357, column: 46, scope: !5585)
!5591 = !DILocation(line: 359, column: 35, scope: !5585)
!5592 = !DILocation(line: 359, column: 4, scope: !5585)
!5593 = !DILocation(line: 360, column: 13, scope: !5594)
!5594 = distinct !DILexicalBlock(scope: !5586, file: !126, line: 360, column: 7)
!5595 = !DILocation(line: 360, column: 33, scope: !5594)
!5596 = !DILocation(line: 360, column: 24, scope: !5594)
!5597 = !DILocation(line: 360, column: 47, scope: !5594)
!5598 = !DILocation(line: 361, column: 4, scope: !5594)
!5599 = !DILocation(line: 361, column: 18, scope: !5594)
!5600 = !DILocation(line: 361, column: 10, scope: !5594)
!5601 = !DILocation(line: 360, column: 7, scope: !5586)
!5602 = !DILocation(line: 362, column: 4, scope: !5603)
!5603 = distinct !DILexicalBlock(scope: !5594, file: !126, line: 361, column: 32)
!5604 = !DILocation(line: 365, column: 3, scope: !5603)
!5605 = !DILocation(line: 368, column: 6, scope: !5606)
!5606 = distinct !DILexicalBlock(scope: !5467, file: !126, line: 368, column: 6)
!5607 = !DILocation(line: 368, column: 21, scope: !5606)
!5608 = !DILocation(line: 368, column: 12, scope: !5606)
!5609 = !DILocation(line: 368, column: 6, scope: !5467)
!5610 = !DILocation(line: 370, column: 19, scope: !5611)
!5611 = distinct !DILexicalBlock(scope: !5606, file: !126, line: 368, column: 32)
!5612 = !DILocation(line: 371, column: 2, scope: !5611)
!5613 = !DILocation(line: 374, column: 13, scope: !5614)
!5614 = distinct !DILexicalBlock(scope: !5467, file: !126, line: 374, column: 6)
!5615 = !{i8 0, i8 2}
!5616 = !DILocation(line: 374, column: 25, scope: !5614)
!5617 = !DILocation(line: 374, column: 28, scope: !5614)
!5618 = !DILocation(line: 374, column: 42, scope: !5614)
!5619 = !DILocation(line: 374, column: 34, scope: !5614)
!5620 = !DILocation(line: 374, column: 6, scope: !5467)
!5621 = !DILocation(line: 375, column: 21, scope: !5622)
!5622 = distinct !DILexicalBlock(scope: !5614, file: !126, line: 374, column: 54)
!5623 = !DILocation(line: 376, column: 20, scope: !5622)
!5624 = !DILocation(line: 376, column: 3, scope: !5622)
!5625 = !DILocation(line: 377, column: 2, scope: !5622)
!5626 = !DILocation(line: 381, column: 1, scope: !5467)
!5627 = distinct !DISubprogram(name: "imx_get_mode", scope: !126, file: !126, line: 383, type: !3755, scopeLine: 385, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5628)
!5628 = !{!5629, !5630, !5631}
!5629 = !DILocalVariable(name: "tz", arg: 1, scope: !5627, file: !126, line: 383, type: !3696)
!5630 = !DILocalVariable(name: "mode", arg: 2, scope: !5627, file: !126, line: 384, type: !3757)
!5631 = !DILocalVariable(name: "data", scope: !5627, file: !126, line: 386, type: !4010)
!5632 = !DILocation(line: 0, scope: !5627)
!5633 = !DILocation(line: 386, column: 38, scope: !5627)
!5634 = !DILocation(line: 388, column: 16, scope: !5627)
!5635 = !DILocation(line: 388, column: 8, scope: !5627)
!5636 = !DILocation(line: 390, column: 2, scope: !5627)
!5637 = distinct !DISubprogram(name: "imx_set_mode", scope: !126, file: !126, line: 393, type: !3760, scopeLine: 395, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5638)
!5638 = !{!5639, !5640, !5641, !5642, !5643}
!5639 = !DILocalVariable(name: "tz", arg: 1, scope: !5637, file: !126, line: 393, type: !3696)
!5640 = !DILocalVariable(name: "mode", arg: 2, scope: !5637, file: !126, line: 394, type: !97)
!5641 = !DILocalVariable(name: "data", scope: !5637, file: !126, line: 396, type: !4010)
!5642 = !DILocalVariable(name: "soc_data", scope: !5637, file: !126, line: 397, type: !4031)
!5643 = !DILocalVariable(name: "map", scope: !5637, file: !126, line: 398, type: !149)
!5644 = !DILocation(line: 0, scope: !5637)
!5645 = !DILocation(line: 396, column: 38, scope: !5637)
!5646 = !DILocation(line: 397, column: 50, scope: !5637)
!5647 = !DILocation(line: 398, column: 29, scope: !5637)
!5648 = !DILocation(line: 400, column: 11, scope: !5649)
!5649 = distinct !DILexicalBlock(scope: !5637, file: !126, line: 400, column: 6)
!5650 = !DILocation(line: 400, column: 6, scope: !5637)
!5651 = !DILocation(line: 401, column: 7, scope: !5652)
!5652 = distinct !DILexicalBlock(scope: !5649, file: !126, line: 400, column: 38)
!5653 = !DILocation(line: 401, column: 21, scope: !5652)
!5654 = !DILocation(line: 402, column: 7, scope: !5652)
!5655 = !DILocation(line: 402, column: 21, scope: !5652)
!5656 = !DILocation(line: 404, column: 31, scope: !5652)
!5657 = !DILocation(line: 404, column: 43, scope: !5652)
!5658 = !DILocation(line: 405, column: 19, scope: !5652)
!5659 = !DILocation(line: 404, column: 3, scope: !5652)
!5660 = !DILocation(line: 406, column: 31, scope: !5652)
!5661 = !DILocation(line: 406, column: 43, scope: !5652)
!5662 = !DILocation(line: 407, column: 19, scope: !5652)
!5663 = !DILocation(line: 406, column: 3, scope: !5652)
!5664 = !DILocation(line: 408, column: 14, scope: !5665)
!5665 = distinct !DILexicalBlock(scope: !5652, file: !126, line: 408, column: 7)
!5666 = !DILocation(line: 408, column: 7, scope: !5652)
!5667 = !DILocation(line: 409, column: 22, scope: !5668)
!5668 = distinct !DILexicalBlock(scope: !5665, file: !126, line: 408, column: 27)
!5669 = !DILocation(line: 410, column: 21, scope: !5668)
!5670 = !DILocation(line: 410, column: 4, scope: !5668)
!5671 = !DILocation(line: 411, column: 3, scope: !5668)
!5672 = !DILocation(line: 413, column: 31, scope: !5673)
!5673 = distinct !DILexicalBlock(scope: !5649, file: !126, line: 412, column: 9)
!5674 = !DILocation(line: 413, column: 43, scope: !5673)
!5675 = !DILocation(line: 414, column: 19, scope: !5673)
!5676 = !DILocation(line: 413, column: 3, scope: !5673)
!5677 = !DILocation(line: 415, column: 31, scope: !5673)
!5678 = !DILocation(line: 415, column: 43, scope: !5673)
!5679 = !DILocation(line: 416, column: 19, scope: !5673)
!5680 = !DILocation(line: 415, column: 3, scope: !5673)
!5681 = !DILocation(line: 418, column: 7, scope: !5673)
!5682 = !DILocation(line: 418, column: 21, scope: !5673)
!5683 = !DILocation(line: 419, column: 7, scope: !5673)
!5684 = !DILocation(line: 419, column: 21, scope: !5673)
!5685 = !DILocation(line: 421, column: 13, scope: !5686)
!5686 = distinct !DILexicalBlock(scope: !5673, file: !126, line: 421, column: 7)
!5687 = !DILocation(line: 421, column: 7, scope: !5673)
!5688 = !DILocation(line: 422, column: 22, scope: !5689)
!5689 = distinct !DILexicalBlock(scope: !5686, file: !126, line: 421, column: 26)
!5690 = !DILocation(line: 422, column: 4, scope: !5689)
!5691 = !DILocation(line: 423, column: 22, scope: !5689)
!5692 = !DILocation(line: 424, column: 3, scope: !5689)
!5693 = !DILocation(line: 427, column: 8, scope: !5637)
!5694 = !DILocation(line: 427, column: 13, scope: !5637)
!5695 = !DILocation(line: 428, column: 2, scope: !5637)
!5696 = !DILocation(line: 430, column: 2, scope: !5637)
!5697 = distinct !DISubprogram(name: "imx_get_trip_type", scope: !126, file: !126, line: 433, type: !3764, scopeLine: 435, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5698)
!5698 = !{!5699, !5700, !5701}
!5699 = !DILocalVariable(name: "tz", arg: 1, scope: !5697, file: !126, line: 433, type: !3696)
!5700 = !DILocalVariable(name: "trip", arg: 2, scope: !5697, file: !126, line: 433, type: !198)
!5701 = !DILocalVariable(name: "type", arg: 3, scope: !5697, file: !126, line: 434, type: !3766)
!5702 = !DILocation(line: 0, scope: !5697)
!5703 = !DILocation(line: 436, column: 16, scope: !5697)
!5704 = !DILocation(line: 436, column: 10, scope: !5697)
!5705 = !DILocation(line: 436, column: 8, scope: !5697)
!5706 = !DILocation(line: 438, column: 2, scope: !5697)
!5707 = distinct !DISubprogram(name: "imx_get_trip_temp", scope: !126, file: !126, line: 449, type: !3769, scopeLine: 451, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5708)
!5708 = !{!5709, !5710, !5711, !5712}
!5709 = !DILocalVariable(name: "tz", arg: 1, scope: !5707, file: !126, line: 449, type: !3696)
!5710 = !DILocalVariable(name: "trip", arg: 2, scope: !5707, file: !126, line: 449, type: !198)
!5711 = !DILocalVariable(name: "temp", arg: 3, scope: !5707, file: !126, line: 450, type: !536)
!5712 = !DILocalVariable(name: "data", scope: !5707, file: !126, line: 452, type: !4010)
!5713 = !DILocation(line: 0, scope: !5707)
!5714 = !DILocation(line: 452, column: 38, scope: !5707)
!5715 = !DILocation(line: 454, column: 16, scope: !5707)
!5716 = !DILocation(line: 454, column: 10, scope: !5707)
!5717 = !DILocation(line: 454, column: 8, scope: !5707)
!5718 = !DILocation(line: 456, column: 2, scope: !5707)
!5719 = distinct !DISubprogram(name: "imx_set_trip_temp", scope: !126, file: !126, line: 459, type: !3751, scopeLine: 461, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5720)
!5720 = !{!5721, !5722, !5723, !5724}
!5721 = !DILocalVariable(name: "tz", arg: 1, scope: !5719, file: !126, line: 459, type: !3696)
!5722 = !DILocalVariable(name: "trip", arg: 2, scope: !5719, file: !126, line: 459, type: !198)
!5723 = !DILocalVariable(name: "temp", arg: 3, scope: !5719, file: !126, line: 460, type: !198)
!5724 = !DILocalVariable(name: "data", scope: !5719, file: !126, line: 462, type: !4010)
!5725 = !DILocation(line: 0, scope: !5719)
!5726 = !DILocation(line: 462, column: 38, scope: !5719)
!5727 = !DILocation(line: 464, column: 6, scope: !5719)
!5728 = !DILocation(line: 465, column: 9, scope: !5729)
!5729 = distinct !DILexicalBlock(scope: !5730, file: !126, line: 464, column: 33)
!5730 = distinct !DILexicalBlock(scope: !5719, file: !126, line: 464, column: 6)
!5731 = !DILocation(line: 465, column: 23, scope: !5729)
!5732 = !DILocation(line: 466, column: 13, scope: !5733)
!5733 = distinct !DILexicalBlock(scope: !5729, file: !126, line: 466, column: 7)
!5734 = !DILocation(line: 466, column: 22, scope: !5733)
!5735 = !DILocation(line: 466, column: 30, scope: !5733)
!5736 = !DILocation(line: 466, column: 7, scope: !5729)
!5737 = !DILocation(line: 467, column: 4, scope: !5733)
!5738 = !DILocation(line: 470, column: 11, scope: !5739)
!5739 = distinct !DILexicalBlock(scope: !5719, file: !126, line: 470, column: 6)
!5740 = !DILocation(line: 470, column: 6, scope: !5719)
!5741 = !DILocation(line: 471, column: 21, scope: !5742)
!5742 = distinct !DILexicalBlock(scope: !5743, file: !126, line: 471, column: 7)
!5743 = distinct !DILexicalBlock(scope: !5739, file: !126, line: 470, column: 32)
!5744 = !DILocation(line: 471, column: 30, scope: !5742)
!5745 = !DILocation(line: 471, column: 12, scope: !5742)
!5746 = !DILocation(line: 471, column: 7, scope: !5743)
!5747 = !DILocation(line: 473, column: 9, scope: !5743)
!5748 = !DILocation(line: 473, column: 22, scope: !5743)
!5749 = !DILocation(line: 474, column: 3, scope: !5743)
!5750 = !DILocation(line: 475, column: 2, scope: !5743)
!5751 = !DILocation(line: 478, column: 1, scope: !5719)
!5752 = distinct !DISubprogram(name: "imx_get_crit_temp", scope: !126, file: !126, line: 441, type: !3747, scopeLine: 442, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5753)
!5753 = !{!5754, !5755, !5756}
!5754 = !DILocalVariable(name: "tz", arg: 1, scope: !5752, file: !126, line: 441, type: !3696)
!5755 = !DILocalVariable(name: "temp", arg: 2, scope: !5752, file: !126, line: 441, type: !536)
!5756 = !DILocalVariable(name: "data", scope: !5752, file: !126, line: 443, type: !4010)
!5757 = !DILocation(line: 0, scope: !5752)
!5758 = !DILocation(line: 443, column: 38, scope: !5752)
!5759 = !DILocation(line: 445, column: 16, scope: !5752)
!5760 = !DILocation(line: 445, column: 8, scope: !5752)
!5761 = !DILocation(line: 446, column: 2, scope: !5752)
!5762 = distinct !DISubprogram(name: "imx_get_trend", scope: !126, file: !126, line: 515, type: !3781, scopeLine: 517, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5763)
!5763 = !{!5764, !5765, !5766, !5767, !5768}
!5764 = !DILocalVariable(name: "tz", arg: 1, scope: !5762, file: !126, line: 515, type: !3696)
!5765 = !DILocalVariable(name: "trip", arg: 2, scope: !5762, file: !126, line: 516, type: !198)
!5766 = !DILocalVariable(name: "trend", arg: 3, scope: !5762, file: !126, line: 516, type: !3783)
!5767 = !DILocalVariable(name: "ret", scope: !5762, file: !126, line: 518, type: !198)
!5768 = !DILocalVariable(name: "trip_temp", scope: !5762, file: !126, line: 519, type: !198)
!5769 = !DILocation(line: 0, scope: !5762)
!5770 = !DILocation(line: 519, column: 2, scope: !5762)
!5771 = !DILocation(line: 521, column: 8, scope: !5762)
!5772 = !DILocation(line: 525, column: 10, scope: !5773)
!5773 = distinct !DILexicalBlock(scope: !5762, file: !126, line: 525, column: 6)
!5774 = !DILocation(line: 525, column: 26, scope: !5773)
!5775 = !DILocation(line: 525, column: 36, scope: !5773)
!5776 = !DILocation(line: 525, column: 22, scope: !5773)
!5777 = !DILocation(line: 525, column: 6, scope: !5762)
!5778 = !DILocation(line: 0, scope: !5773)
!5779 = !DILocation(line: 531, column: 1, scope: !5762)
!5780 = distinct !DISubprogram(name: "imx_thermal_exit", scope: !126, file: !126, line: 1033, type: !2235, scopeLine: 1033, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1022)
!5781 = !DILocation(line: 1033, column: 1, scope: !5780)
