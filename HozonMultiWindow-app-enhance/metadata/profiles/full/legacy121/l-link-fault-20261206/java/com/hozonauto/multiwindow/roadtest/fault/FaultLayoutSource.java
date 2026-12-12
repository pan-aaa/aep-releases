package com.hozonauto.multiwindow.roadtest.fault;
/** Implemented only by the exact reviewed CardScrollLayout host. */
public interface FaultLayoutSource {
 int mwFaultPageIndex();
 int mwFaultCurrentPage();
 void mwFaultRestorePage(int index);
}
