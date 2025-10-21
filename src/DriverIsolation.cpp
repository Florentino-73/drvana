#include "DriverAnalyzerPass.hh"
#include "SVF-FE/PAGBuilder.h"
#include "SVF-FE/SVFIRBuilder.h"
#include "SVF-FE/LLVMUtil.h"
#include "SVF-FE/Graph2Json.h"
#include "Graphs/SVFG.h"
#include "WPA/Andersen.h"

using namespace llvm;
using namespace SVF;
using namespace std;

#define vContains(v, arg) (std::find(v.begin(), v.end(), arg) != v.end())
map<unsigned int, vector<Function*>, std::greater<unsigned int>> iomap;

void drvana::DriverAnalyzerPass::driverIsolation(llvm::Module &M)
{
  errs() << "\n************** Driver Isolation **************\n";
  

}