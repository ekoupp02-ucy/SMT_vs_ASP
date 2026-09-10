%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p0,t4,a1).
ptarc(p2,t3,a1).
ptarc(p2,t8,a0).
ptarc(p3,t6,a1).
ptarc(p3,t10,a0).
ptarc(p4,t9,a1).
ptarc(p5,t5,a0).
ptarc(p6,t1,a0).
ptarc(p7,t11,a1).
ptarc(p8,t7,a0).
ptarc(p9,t0,a1).
ptarcb(p9,t0,a0,a1).
tparc(t0,p1,a1).
tparcb(t0,p1,a0,a1).
tparc(t1,p1,a0).
tparc(t2,p5,a0).
tparc(t3,p3,a1).
tparc(t4,p4,a1).
tparc(t5,p2,a0).
tparc(t6,p6,a1).
tparc(t7,p3,a0).
tparc(t8,p2,a0).
tparc(t9,p7,a1).
tparc(t10,p8,a0).
tparc(t11,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p9,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
