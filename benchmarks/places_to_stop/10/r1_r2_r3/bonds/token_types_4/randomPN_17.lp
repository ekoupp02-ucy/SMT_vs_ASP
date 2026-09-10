%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a2).
ptarcb(p0,t8,a0,a1).
ptarc(p2,t7,a2).
ptarc(p3,t2,a2).
ptarc(p4,t3,a0).
ptarc(p5,t4,a0).
ptarc(p6,t1,a0).
ptarc(p7,t6,a2).
ptarc(p8,t0,a0).
ptarc(p9,t5,a3).
tparc(t0,p5,a0).
tparc(t1,p4,a0).
tparc(t2,p7,a2).
tparc(t3,p3,a0).
tparc(t4,p1,a0).
tparc(t5,p6,a3).
tparc(t6,p2,a2).
tparc(t7,p8,a2).
tparc(t8,p9,a2).
tparcb(t8,p9,a0,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p9,a3,0).
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
