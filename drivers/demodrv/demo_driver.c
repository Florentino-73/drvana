#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/fs.h>
#include <linux/init.h>
#include <linux/cdev.h>
#include <linux/interrupt.h>
#include <linux/of.h>
#include <linux/io.h>
#include <linux/of_address.h>
#include <linux/of_irq.h>
#include <linux/platform_device.h>
#include <linux/i2c.h>

#define DEVICE_NAME "demo_driver"

// MMIO
static void __iomem *mmio_base;

// Device number
static dev_t dev_num;
static struct cdev c_dev;
static struct class *cl;

// Initialize I2C device
static struct i2c_client *i2c_client_ccc;

// Interrupt handler function
static irqreturn_t example_irq_handler(int irq, void *dev_id)
{
    printk(KERN_INFO "Example interrupt handler triggered\n");
    
    // Interrupt handling code here

    return IRQ_HANDLED;
}

static irqreturn_t irqaction_irq_handler(int irq, void *dev_id)
{
    printk(KERN_INFO "Example interrupt handler in struct irqaction\n");
    
    // Interrupt handling code here

    return IRQ_HANDLED;
}

static irqreturn_t irqaction_irq_handler_in_wrapper(int irq, void *dev_id)
{
    printk(KERN_INFO "Example interrupt handler in struct irqaction\n");
    
    // Interrupt handling code here

    return IRQ_HANDLED;
}

// File operations
static int example_open(struct inode *i, struct file *f)
{
    printk(KERN_INFO "Driver: open()\n");
    return 0;
}

static int example_close(struct inode *i, struct file *f)
{
    printk(KERN_INFO "Driver: close()\n");
    return 0;
}

static ssize_t example_read(struct file *f, char __user *buf, size_t len, loff_t *off)
{
    printk(KERN_INFO "Driver: read()\n");
    
    // Implement read operation using MMIO if needed

    return 0; // Return number of bytes read
}

static ssize_t example_write(struct file *f, const char __user *buf, size_t len, loff_t *off)
{
    printk(KERN_INFO "Driver: write()\n");
    
    // Implement write operation using MMIO if needed

    return len; // Return number of bytes written
}

static struct file_operations pugs_fops =
{
    .owner = THIS_MODULE,
    .open = example_open,
    .release = example_close,
    .read = example_read,
    .write = example_write,
};

static int init_i2c_device(struct platform_device *pdev)
{
    struct i2c_adapter *adapter;
    struct i2c_board_info board_info = {};
    
    // Get I2C adapter
    adapter = i2c_get_adapter(0); 
    if (!adapter) {
        printk(KERN_ERR "Failed to get I2C adapter\n");
        return -ENODEV;
    }

    // Fill board info
    strlcpy(board_info.type, "example_i2c_device", I2C_NAME_SIZE);
    
    // Register I2C device
    i2c_client_ccc = i2c_new_device(adapter, &board_info);
    if (!i2c_client_ccc) {
        printk(KERN_ERR "Failed to register I2C device\n");
        i2c_put_adapter(adapter);
        return -ENODEV;
    }

    i2c_put_adapter(adapter);
    return 0;
}

// Read data from I2C device
int example_i2c_read_byte(u8 command)
{
    if (!i2c_client_ccc) {
        printk(KERN_ERR "I2C device not initialized\n");
        return -ENODEV;
    }

    int ret;
    ret = i2c_smbus_read_byte_data(i2c_client_ccc, command);
    if (ret < 0) {
        printk(KERN_ERR "Failed to read data from I2C device\n");
        return ret;
    }

    return ret;
}

// Write data to I2C device
int example_i2c_write_byte(u8 command, u8 value)
{
    if (!i2c_client_ccc) {
        printk(KERN_ERR "I2C device not initialized\n");
        return -ENODEV;
    }

    int ret;
    ret = i2c_smbus_write_byte_data(i2c_client_ccc, command, value);
    if (ret < 0) {
        printk(KERN_ERR "Failed to write data to I2C device\n");
        return ret;
    }

    return 0;
}

struct regs {
    char *reg_char_ptr1;
    char *reg_char_ptr2;
    int *reg_int_ptr1;
    int *reg_int_ptr2;
    void *reg_void_ptr1;
    void *reg_void_ptr2;
};

struct reg_wrapper {
    int a;
    int b;
    struct regs regs;
    struct mutex m;
    struct regs *regs_ptr;
};

struct regs demo_regs;
struct reg_wrapper reg_wrapper;
struct reg_wrapper *malloc_reg_wrapper;

// Probe function
static int example_probe(struct platform_device *pdev)
{
    struct resource *res;
    int irq, ret;

    printk(KERN_INFO "Example probe function called\n");

    // Initialize I2C device
    ret = init_i2c_device(pdev);
    if (ret < 0) {
        printk(KERN_ERR "Failed to initialize I2C device\n");
        return ret;
    }
    
    // Map MMIO region
    res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
    mmio_base = devm_ioremap_resource(&pdev->dev, res);
    if (IS_ERR(mmio_base))
        return PTR_ERR(mmio_base);

    // Get and register interrupt
    irq = platform_get_irq(pdev, 0);
    if (irq < 0)  return irq;
    
    ret = devm_request_irq(&pdev->dev, irq, example_irq_handler, 0, DEVICE_NAME, NULL);
    if (ret)  return ret;
    
    setup_irq(irq, &demo_irq_action);
    
    ret = devm_request_threaded_irq(&pdev->dev, irq, example_irq_handler, NULL, 0, DEVICE_NAME, NULL);
    if (ret)  return ret;

    demo_regs.reg_char_ptr1 = devm_ioremap(0, 0x1000, 0x30);
    demo_regs.reg_char_ptr2 = devm_ioremap(0, 0x2000, 0x30);
    demo_regs.reg_void_ptr1 = devm_ioremap(0, 0x5000, 0x30);
    demo_regs.reg_void_ptr2 = devm_ioremap(0, 0x6000, 0x30);

    reg_wrapper.regs.reg_char_ptr1 = devm_ioremap(0, 0x1000, 0x30);
    reg_wrapper.regs.reg_char_ptr2 = devm_ioremap(0, 0x2000, 0x30);
    reg_wrapper.regs.reg_int_ptr1 = devm_ioremap(0, 0x3000, 0x30);
    reg_wrapper.regs.reg_int_ptr2 = devm_ioremap(0, 0x4000, 0x30);
    reg_wrapper.regs.reg_void_ptr1 = devm_ioremap(0, 0x5000, 0x30);
    reg_wrapper.regs.reg_void_ptr2 = devm_ioremap(0, 0x6000, 0x30);

    reg_wrapper.regs_ptr->reg_char_ptr1 = devm_ioremap(0, 0x1000, 0x30);
    reg_wrapper.regs_ptr->reg_char_ptr2 = devm_ioremap(0, 0x2000, 0x30);
    reg_wrapper.regs_ptr->reg_int_ptr1 = devm_ioremap(0, 0x3000, 0x30);
    reg_wrapper.regs_ptr->reg_int_ptr2 = devm_ioremap(0, 0x4000, 0x30);
    reg_wrapper.regs_ptr->reg_void_ptr1 = devm_ioremap(0, 0x5000, 0x30);
    reg_wrapper.regs_ptr->reg_void_ptr2 = devm_ioremap(0, 0x6000, 0x30);

    reg_wrapper.a = 1;
    reg_wrapper.b = 2;

    printk("a = %d, b = %d.\n", reg_wrapper.a, reg_wrapper.b);

    *(reg_wrapper.regs.reg_int_ptr1) = reg_wrapper.a;

    mutex_lock(&reg_wrapper.m);
    mutex_unlock(&reg_wrapper.m);

    malloc_reg_wrapper = kmalloc(sizeof(*malloc_reg_wrapper), GFP_KERNEL);

    malloc_reg_wrapper->a = 1;
    malloc_reg_wrapper->b = 2;
    malloc_reg_wrapper->regs.reg_char_ptr1 = 0x001;

    // reg_wrapper = *malloc_reg_wrapper;
    
    printk("a = %d, b = %d.\n", reg_wrapper.a, reg_wrapper.regs.reg_char_ptr1);

    // Device registration

    printk(KERN_INFO "Example device registered\n");
    return 0;
}

void mmio_func1() 
{
    malloc_reg_wrapper->a = 1;
    malloc_reg_wrapper->b = 2;

    malloc_reg_wrapper->regs.reg_char_ptr1 = 0x001;
    malloc_reg_wrapper->regs_ptr->reg_char_ptr1 = 0x001;
    malloc_reg_wrapper->regs_ptr->reg_char_ptr2 = 0x002;
    malloc_reg_wrapper->regs_ptr->reg_int_ptr1 = 0x003;
    
    printk("a = %d, b = %d.\n", malloc_reg_wrapper->a, malloc_reg_wrapper->regs.reg_char_ptr1);
}

void mmio_func2() 
{
    *(int *)(demo_regs.reg_int_ptr1) = 0x1234;
}

int mmio_func3() 
{
    return *(int *)(demo_regs.reg_int_ptr1 + 0x20);
}

int mmio_func4() 
{
    return *(int *)(demo_regs.reg_void_ptr2 + 0x30);
}

void mmio_func11() 
{
    *(char *)(reg_wrapper.regs.reg_char_ptr1) = 0xA;
}

void mmio_func22() 
{
    *(int *)(reg_wrapper.regs.reg_int_ptr1) = 0x1234;
}

int mmio_func33() 
{
    return *(int *)(reg_wrapper.regs.reg_int_ptr1 + 0x20);
}

int mmio_func44() 
{
    return *(int *)(reg_wrapper.regs.reg_void_ptr2 + 0x30);
}

static int example_remove(struct platform_device *pdev)
{
    printk(KERN_INFO "Example device removed\n");
    
    // Cleanup code here

    return 0;
}

static const struct of_device_id example_of_match[] = {
    { .compatible = "vendor,example-device", },
    {},
};
MODULE_DEVICE_TABLE(of, example_of_match);

static struct platform_driver example_driver = {
    .driver = {
        .name = DEVICE_NAME,
        .owner = THIS_MODULE,
        .of_match_table = example_of_match,
    },
    .probe = example_probe,
    .remove = example_remove,
};

static struct irqaction demo_irq_action = {
    .handler = irqaction_irq_handler,
};

struct irqaction_wrapper2 {
    int c;
    int d;
    struct irqaction irqact;
    struct mutex *m;
};

struct irqaction_wrapper1 {
    int a;
    int b;
    char example_arr[20];
    struct irqaction_wrapper2 wrapper2;
};

struct irqaction_wrapper1 demo_wrapper = {
    .wrapper2 = {
        .irqact = irqaction_irq_handler_in_wrapper,
    },
};

static int __init example_init(void)
{
    printk(KERN_INFO "%s: device registered\n", DEVICE_NAME);
    
    if (alloc_chrdev_region(&dev_num, 0, 1, DEVICE_NAME) < 0) {
        return -1;
    }

    if ((cl = class_create(THIS_MODULE, "chardrv")) == NULL) {
        unregister_chrdev_region(dev_num, 1);
        return -1;
    }

    if (device_create(cl, NULL, dev_num, NULL, DEVICE_NAME) == NULL) {
        class_destroy(cl);
        unregister_chrdev_region(dev_num, 1);
        return -1;
    }

    c_dev.count = 0;
    c_dev.kobj.kref.refcount.refs.counter = 1;
    
    cdev_init(&c_dev, &pugs_fops);
    if (cdev_add(&c_dev, dev_num, 1) == -1) {
        device_destroy(cl, dev_num);
        class_destroy(cl);
        unregister_chrdev_region(dev_num, 1);
        return -1;
    }

    return platform_driver_register(&example_driver);
}

static void __exit example_exit(void)
{
    platform_driver_unregister(&example_driver);
    cdev_del(&c_dev);
    device_destroy(cl, dev_num);
    class_destroy(cl);
    unregister_chrdev_region(dev_num, 1);
    printk(KERN_INFO "%s: device unregistered\n", DEVICE_NAME);
}

module_init(example_init);
module_exit(example_exit);

MODULE_LICENSE("GPL");
MODULE_AUTHOR("noname");
MODULE_DESCRIPTION("An example Linux driver.");
