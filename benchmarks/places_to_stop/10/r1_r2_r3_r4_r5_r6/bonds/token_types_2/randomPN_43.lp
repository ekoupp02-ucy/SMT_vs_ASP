%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a0).
ptarc(p0,t0,a1).
ptarc(p0,t3,a0).
ptarc(p2,t5,a0).
ptarc(p2,t6,a0).
ptarc(p2,t10,a0).
ptarc(p3,t2,a0).
ptarc(p3,t4,a0).
ptarcb(p4,t1,a0,a1).
ptarc(p5,t7,a0).
ptarc(p6,t8,a0).
ptarc(p8,t9,a1).
ptarc(p9,t11,a0).
tparc(t0,p1,a1).
tparc(t0,p1,a0).
tparcb(t1,p1,a0,a1).
tparc(t2,p2,a0).
tparc(t3,p6,a0).
tparc(t4,p2,a0).
tparc(t5,p5,a0).
tparc(t6,p2,a0).
tparc(t7,p4,a0).
tparc(t8,p3,a0).
tparc(t9,p7,a1).
tparc(t10,p2,a0).
tparc(t11,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p4,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
