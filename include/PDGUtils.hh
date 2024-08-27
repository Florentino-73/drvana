#ifndef PDGUTILS_H_
#define PDGUTILS_H_
#include "LLVMEssentials.hh"
#include "DebugInfoUtils.hh"
#include "PDGNode.hh"
#include "PDGEnums.hh"
#include "PDGUtils.hh"
#include <vector>
#include <set>
#include <unordered_set>
#include <unordered_map>
#include <queue>
#include <fstream>

namespace drvana
{
  namespace pdgutils
  {
    llvm::StructType *getStructTypeFromGEP(llvm::GetElementPtrInst &gep);
    int getGEPAccessFieldOffset(llvm::GetElementPtrInst &gep);
    uint64_t getGEPOffsetInBits(llvm::Module &M, 
                                llvm::StructType &struct_type,
                                llvm::GetElementPtrInst &gep);
    bool isNodeBitOffsetMatchGEPBitOffset(Node &n, llvm::GetElementPtrInst &gep);
    bool isGEPOffsetMatchDIOffset(llvm::DIType &dt, llvm::GetElementPtrInst &gep);
    llvm::Function* getCalledFunc(llvm::CallInst &call_inst);
    bool hasReadAccess(llvm::Value &v);
    bool hasWriteAccess(llvm::Value &v);
    bool hasFuncArgAccess(llvm::Value &v);
    bool isSentinelType(llvm::GlobalVariable &gv);
    bool isUserOfSentinelTypeVal(llvm::Value &v);
    bool hasAsmWriteAccess(llvm::InlineAsm &ia);
    bool isWriteAccessAsmOpcode(std::string op_code);
    bool isStructPointerType(llvm::Type &type);
    llvm::Instruction* getNextInst(llvm::Instruction &i);
    llvm::Function* getNescheckVersionFunc(llvm::Module& M, std::string func_name);
    llvm::inst_iterator getInstIter(llvm::Instruction &i);
    std::set<llvm::Instruction *> getInstructionBeforeInst(llvm::Instruction &i);
    std::set<llvm::Instruction *> getInstructionAfterInst(llvm::Instruction &i);
    std::set<llvm::Value *> computeAddrTakenVarsFromAlloc(llvm::AllocaInst &ai);
    std::set<llvm::Value *> computeAliasForRetVal(llvm::Value &val, 
                                                  llvm::Function &func);
    std::set<std::string> splitStr(std::string split_str, std::string delimiter);
    llvm::AliasResult queryAliasUnderApproximate(llvm::Value &v1, llvm::Value &v2);
    llvm::Value *getLShrOnGep(llvm::GetElementPtrInst &gep);
    std::string stripFuncNameVersionNumber(std::string func_name);
    std::string stripNescheckPostfix(std::string func_name);
    std::string getSourceFuncName(std::string func_name);
    std::string computeFieldID(llvm::DIType &parent_dt, llvm::DIType &field_dt);
    std::string stripVersionTag(std::string str);
    std::string ltrim(std::string str);
    std::string rtrim(std::string str);
    std::string trimStr(std::string str);
    std::string constructAnnoStr(std::set<std::string> &annotations);
    bool isFileExist(std::string file_name);
  } // namespace pdgutils
} // namespace drvana
#endif