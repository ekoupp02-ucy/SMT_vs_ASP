%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a4).
ptarc(p2,t5,a0).
ptarcb(p3,t2,a0,a1).
ptarc(p5,t1,a1).
ptarc(p6,t4,a5).
ptarc(p8,t0,a1).
ptarc(p8,t0,a0).
ptarc(p8,t0,a5).
ptarc(p8,t0,a2).
ptarc(p8,t0,a4).
ptarc(p8,t0,a3).
ptarc(p9,t6,a2).
tparc(t0,p1,a3).
tparc(t0,p1,a1).
tparc(t0,p6,a5).
tparc(t0,p6,a4).
tparc(t0,p7,a2).
tparc(t0,p7,a0).
tparc(t1,p3,a1).
tparcb(t2,p2,a0,a1).
tparc(t3,p5,a4).
tparc(t4,p3,a5).
tparc(t5,p8,a0).
tparc(t6,p4,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a4,0).
holds(p6,a5,0).
holds(p8,a2,0).
holds(p8,a3,0).
holdsbonds(p3,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
