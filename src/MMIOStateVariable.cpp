#include "MMIOStateVariable.hh"

using namespace llvm;

void drvana::MMIOStateVariable::print() 
{
  DIType *gv_di_type = dbgutils::getGlobalVarDIType(*gv);
  if (gv_di_type == nullptr) 
  {
    llvm::errs() << "Err: null gv di type for " << gv->getName().str() << "\n";
    return;
  }
  
  auto gv_type_name = dbgutils::getSourceLevelTypeName(*gv_di_type);
  auto gv_name = dbgutils::getSourceLevelVariableName(*gv_di_type);
  
  errs() << "(" << gv_type_name << ") (" << gv_name
         << ") access field index: [";
  for (int i = 0; i < indice_vec.size() - 1; i++) 
  {
    errs() << indice_vec[i] << "-";
  }
  errs() << indice_vec[indice_vec.size() - 1] << "] ";
  errs() << " with mapping length: " << mapping_length << "\n";
}

bool drvana::MMIOStateVariable::matchIndiceList(GetElementPtrInst *gep) 
{
  int ite = 0;
  for (auto idx = gep->idx_begin(); idx != gep->idx_end(); idx++) 
  {
    if (auto i = dyn_cast<ConstantInt>(*idx))
    {
      unsigned int ind = i->getValue().getZExtValue();
      
      if (ind != indice_vec[ite]) 
      {
        return false;
      }
    } 
    else 
    {
      errs() << "cast fails for gep indice.\n";
    }

    ite++;
  }

  return true;
}

void drvana::MMIOStateVariable::addIndice(unsigned int i)
{
  indice_vec.push_back(i);
}