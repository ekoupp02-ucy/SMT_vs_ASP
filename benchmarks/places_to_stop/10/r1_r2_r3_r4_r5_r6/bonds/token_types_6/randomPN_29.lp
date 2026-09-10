%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a0).
ptarc(p3,t0,a3).
ptarcb(p3,t0,a1,a5).
ptarc(p3,t2,a2).
ptarc(p4,t3,a2).
ptarc(p5,t4,a2).
ptarc(p6,t1,a2).
ptarc(p7,t6,a3).
ptarc(p7,t6,a2).
ptarc(p7,t6,a1).
ptarc(p9,t7,a1).
tparc(t0,p9,a3).
tparcb(t0,p7,a1,a5).
tparc(t1,p3,a2).
tparc(t2,p3,a2).
tparc(t3,p5,a2).
tparc(t4,p1,a2).
tparc(t5,p6,a0).
tparc(t6,p2,a3).
tparc(t6,p8,a1).
tparc(t6,p8,a2).
tparc(t7,p4,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p3,a2,0).
holds(p3,a3,0).
holdsbonds(p3,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
