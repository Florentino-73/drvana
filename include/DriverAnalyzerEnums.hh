#ifndef DRVANAENUMS_H_
#define DRVANAENUMS_H_

namespace drvana
{
  enum class FuncType
  {
    INIT,
    EXIT,
    VFS,
    IO,
    IRQ_HANDLER,
    UTILITY
  };
}

#endif