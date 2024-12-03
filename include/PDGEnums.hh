#ifndef PDGENUMS_H_
#define PDGENUMS_H_

namespace drvana
{
  enum class EdgeType
  {
    CALL,
    IND_CALL,
    CONTROL,          // control dependence edges
    CONTROL_FLOW,     // control flow edges
    DATA_DEF_USE,
    DATA_RAW,
    DATA_READ,
    DATA_ALIAS,       // data alias edge
    DATA_RET,
    PARAMETER_IN,
    PARAMETER_OUT,
    PARAMETER_FIELD,
    GLOBAL_DEP,
    VAL_DEP
  };

  enum class GraphNodeType
  {
    INST,
    FORMAL_IN,
    FORMAL_OUT,
    ACTUAL_IN,
    ACTUAL_OUT,
    RETURN,
    FUNC_ENTRY,
    GLOBAL_VAR,
    LOCAL_VAR,
    CALL,
    GLOBAL_TYPE,
    FUNC
  };

  enum class AccessTag
  {
    DATA_READ,
    DATA_WRITE,
    FUNC_ARG,
    FUNC_RET
  };

  enum class DomainTag
  {
    KERNEL_DOMAIN,
    DRIVER_DOMAIN,
    NO_DOMAIN
  };
}

#endif