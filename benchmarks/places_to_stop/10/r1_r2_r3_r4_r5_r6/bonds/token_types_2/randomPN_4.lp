%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarcb(p2,t3,a0,a1).
ptarcb(p3,t2,a0,a1).
ptarc(p4,t1,a0).
ptarc(p4,t6,a0).
ptarcb(p4,t7,a0,a1).
ptarc(p6,t0,a1).
ptarc(p7,t4,a0).
ptarc(p8,t1,a1).
ptarc(p8,t6,a1).
ptarc(p9,t8,a1).
tparc(t0,p9,a1).
tparc(t1,p3,a1).
tparc(t1,p3,a0).
tparcb(t2,p5,a0,a1).
tparcb(t3,p4,a0,a1).
tparc(t4,p3,a0).
tparc(t5,p6,a1).
tparc(t6,p7,a1).
tparc(t6,p7,a0).
tparcb(t7,p3,a0,a1).
tparc(t8,p2,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
