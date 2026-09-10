%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p0,t5,a0).
ptarc(p2,t7,a0).
ptarc(p5,t6,a0).
ptarc(p6,t3,a1).
ptarc(p7,t4,a2).
ptarc(p8,t0,a4).
ptarc(p8,t0,a3).
ptarc(p8,t0,a2).
ptarcb(p8,t0,a1,a5).
ptarc(p9,t2,a0).
tparc(t0,p7,a2).
tparc(t0,p7,a3).
tparcb(t0,p7,a1,a5).
tparc(t0,p3,a4).
tparc(t1,p2,a0).
tparc(t2,p5,a0).
tparc(t3,p4,a1).
tparc(t4,p1,a2).
tparc(t5,p2,a0).
tparc(t6,p8,a0).
tparc(t7,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p7,a2,0).
holds(p8,a3,0).
holds(p8,a4,0).
holdsbonds(p8,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
