%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a0).
ptarc(p3,t1,a4).
ptarcb(p3,t1,a1,a3).
ptarc(p4,t2,a3).
ptarc(p5,t3,a5).
ptarc(p6,t5,a2).
ptarc(p7,t4,a0).
ptarc(p8,t6,a3).
ptarc(p9,t0,a0).
ptarc(p9,t0,a5).
ptarc(p9,t0,a2).
ptarc(p9,t0,a3).
tparc(t0,p3,a5).
tparc(t0,p3,a3).
tparc(t0,p6,a2).
tparc(t0,p6,a0).
tparc(t1,p4,a4).
tparcb(t1,p4,a1,a3).
tparc(t2,p8,a3).
tparc(t3,p1,a5).
tparc(t4,p5,a0).
tparc(t5,p7,a2).
tparc(t6,p2,a3).
tparc(t7,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p3,a4,0).
holds(p5,a5,0).
holds(p6,a2,0).
holdsbonds(p3,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
