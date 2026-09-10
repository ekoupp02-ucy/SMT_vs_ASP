%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a2).
ptarc(p0,t7,a0).
ptarcb(p3,t1,a0,a2).
ptarc(p4,t3,a2).
ptarc(p5,t4,a0).
ptarc(p6,t0,a2).
ptarc(p6,t0,a0).
ptarc(p6,t0,a3).
ptarc(p7,t6,a2).
ptarc(p8,t5,a3).
ptarc(p9,t8,a2).
tparcb(t0,p7,a2,a3).
tparc(t0,p5,a0).
tparcb(t1,p1,a0,a2).
tparc(t2,p3,a2).
tparc(t3,p1,a2).
tparc(t4,p2,a0).
tparc(t5,p6,a3).
tparc(t6,p9,a2).
tparc(t7,p8,a0).
tparc(t8,p4,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p6,a3,0).
holdsbonds(p3,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
