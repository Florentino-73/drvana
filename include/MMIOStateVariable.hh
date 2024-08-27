#ifndef MMIO_SV_H_
#define MMIO_SV_H_
#include "LLVMEssentials.hh"
#include "PDGUtils.hh"
#include "ProgramGraph.hh"
#include "ProgramDependencyGraphPass.hh"
#include <fstream> 
#include <vector>
#include <string>
#include <iterator>

namespace drvana
{
  class MMIOStateVariable {
    public:
      MMIOStateVariable(llvm::GlobalVariable *g, unsigned int l) 
      {
        gv = g;
        mapping_length = l;
      };

      void print();
      bool matchIndiceList(llvm::GetElementPtrInst *gep);
      void addIndice(unsigned int i);

      llvm::GlobalVariable *gv; /* global it belongs to */
      std::vector<unsigned int> indice_vec; /* gep indice list */
      unsigned int mapping_length; /* mapped mmio range size */
  };
}

#endif