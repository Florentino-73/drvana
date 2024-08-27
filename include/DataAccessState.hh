#ifndef DATA_ACCESS_STATE_H_
#define DATA_ACCESS_STATE_H_
#include "LLVMEssentials.hh"

namespace drvana
{
  /**
   * Tag structs defined in this header file is used to record data access
   * info on global vars as well as their field elements. There are four
   * access types namely:
   * 1. R   : read (exluding func call arg)
   * 2. Arg : used as func call arg
   * 3. W   : write (exluding func call ret)
   * 4. Ret : used as func call ret
  */

  class ReadTag {
    public:
      ReadTag(llvm::Value *non_arg_user) 
      {
        _non_arg_user = non_arg_user;
      };

      llvm::Value *_non_arg_user; /* how the read value is used */
  };

  class CallArgTag {
    public:
      CallArgTag(llvm::Value *call_i, llvm::Function *func, int arg_idx) 
      {
        _call_i = call_i;
        _func = func;
        _arg_idx = arg_idx;
      };

      llvm::Value* getCallInst() { return _call_i; }

      llvm::Value *_call_i; /* call instruction (value) */
      llvm::Function *_func; /* called external function */
      int _arg_idx; /* arg index of call inst */
  };

  class WriteTag {
    public:
      WriteTag(llvm::Value *store_i) 
      {
        _store_i = store_i;
      };

      llvm::Value* _store_i; /* store inst with parent node as ptr operand */
  };

  class CallRetTag {
    public:
      CallRetTag(
          llvm::Value *call_i, 
          llvm::Function *func, 
          llvm::Value *store_i) 
      {
        _call_i = call_i;
        _func = func;
        _store_i = store_i;
      }

      llvm::Value* getStoreInst() { return _store_i; }

      llvm::Value *_call_i;
      llvm::Function *_func;
      llvm::Value *_store_i;
  };
}

#endif /* DATA_ACCESS_STATE_H_ */