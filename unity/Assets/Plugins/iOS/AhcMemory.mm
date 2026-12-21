// Memory readings that only iOS itself knows (B233): how much this app counts against its limit
// (phys_footprint, the number iOS judges by) and how much it may still take before iOS closes it.
#include <mach/mach.h>
#include <os/proc.h>

extern "C" long long AHC_MemoryFootprint()
{
    task_vm_info_data_t info;
    mach_msg_type_number_t count = TASK_VM_INFO_COUNT;
    if (task_info(mach_task_self(), TASK_VM_INFO, (task_info_t)&info, &count) != KERN_SUCCESS) return -1;
    return (long long)info.phys_footprint;
}

extern "C" long long AHC_MemoryAvailable()
{
    if (@available(iOS 13.0, *)) return (long long)os_proc_available_memory();
    return -1;
}
