%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a2).
ptarc(p0,t4,a1).
ptarc(p3,t0,a1).
ptarc(p4,t1,a2).
ptarcb(p5,t2,a1,a2).
ptarc(p6,t4,a3).
ptarc(p6,t4,a0).
ptarc(p7,t5,a0).
ptarc(p8,t6,a0).
ptarc(p9,t7,a2).
tparc(t0,p1,a1).
tparc(t1,p9,a2).
tparcb(t2,p3,a1,a2).
tparc(t3,p4,a2).
tparc(t4,p1,a1).
tparc(t4,p6,a3).
tparc(t4,p7,a0).
tparc(t5,p8,a0).
tparc(t6,p5,a0).
tparc(t7,p2,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p6,a0,0).
holds(p6,a3,0).
holdsbonds(p5,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
