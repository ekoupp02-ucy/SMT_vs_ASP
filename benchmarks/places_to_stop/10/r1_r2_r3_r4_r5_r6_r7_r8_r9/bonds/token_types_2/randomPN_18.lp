%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a0).
ptarcb(p0,t0,a0,a1).
ptarc(p0,t3,a1).
ptarcb(p0,t5,a0,a1).
ptarcb(p2,t2,a0,a1).
ptarc(p2,t3,a0).
ptarc(p2,t4,a1).
ptarc(p2,t10,a0).
ptarc(p4,t6,a0).
ptarc(p5,t1,a1).
ptarc(p6,t7,a0).
ptarc(p6,t7,a1).
ptarc(p6,t9,a0).
ptarc(p7,t8,a1).
tparcb(t0,p3,a0,a1).
tparc(t1,p6,a1).
tparcb(t2,p7,a0,a1).
tparc(t3,p1,a0).
tparc(t3,p8,a1).
tparc(t4,p2,a1).
tparcb(t5,p4,a0,a1).
tparc(t6,p5,a0).
tparc(t7,p1,a1).
tparc(t7,p8,a0).
tparc(t8,p2,a1).
tparc(t9,p6,a0).
tparc(t10,p2,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
