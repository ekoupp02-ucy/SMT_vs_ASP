%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a3).
ptarc(p2,t7,a2).
ptarc(p3,t1,a1).
ptarc(p3,t3,a2).
ptarc(p4,t6,a0).
ptarc(p5,t2,a2).
ptarc(p7,t0,a2).
ptarc(p7,t0,a0).
ptarcb(p7,t0,a1,a3).
ptarc(p8,t4,a0).
ptarc(p9,t8,a0).
tparcb(t0,p6,a1,a3).
tparcb(t0,p6,a0,a2).
tparc(t1,p2,a1).
tparc(t2,p3,a2).
tparc(t3,p2,a2).
tparc(t4,p4,a0).
tparc(t5,p5,a3).
tparc(t6,p9,a0).
tparc(t7,p8,a2).
tparc(t8,p7,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a2,0).
holds(p4,a0,0).
holdsbonds(p7,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
