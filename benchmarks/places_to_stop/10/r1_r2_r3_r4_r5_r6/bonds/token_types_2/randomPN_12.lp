%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t10,a1).
ptarc(p2,t3,a1).
ptarc(p2,t5,a0).
ptarc(p3,t2,a1).
ptarcb(p4,t0,a0,a1).
ptarc(p5,t7,a1).
ptarc(p6,t6,a0).
ptarc(p6,t8,a0).
ptarc(p7,t4,a1).
ptarc(p8,t9,a0).
ptarc(p9,t1,a0).
tparcb(t0,p6,a0,a1).
tparc(t1,p8,a0).
tparc(t2,p2,a1).
tparc(t3,p5,a1).
tparc(t4,p4,a1).
tparc(t5,p2,a0).
tparc(t6,p6,a0).
tparc(t7,p7,a1).
tparc(t8,p6,a0).
tparc(t9,p3,a0).
tparc(t10,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p4,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
