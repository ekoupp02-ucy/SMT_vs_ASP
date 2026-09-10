%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a2).
ptarc(p2,t0,a4).
ptarc(p2,t0,a5).
ptarc(p2,t0,a2).
ptarcb(p2,t0,a1,a3).
ptarc(p2,t2,a0).
ptarc(p3,t1,a0).
ptarc(p4,t4,a4).
ptarc(p5,t4,a2).
ptarc(p7,t5,a4).
ptarc(p8,t6,a0).
ptarc(p9,t7,a2).
tparcb(t0,p1,a1,a3).
tparcb(t0,p1,a3,a5).
tparc(t0,p4,a4).
tparc(t0,p5,a2).
tparc(t1,p2,a0).
tparc(t2,p8,a0).
tparc(t3,p3,a2).
tparc(t4,p1,a4).
tparc(t4,p9,a2).
tparc(t5,p6,a4).
tparc(t6,p2,a0).
tparc(t7,p7,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p2,a0,0).
holds(p2,a4,0).
holds(p2,a5,0).
holdsbonds(p2,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
