%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a5).
ptarc(p3,t0,a4).
ptarc(p3,t0,a3).
ptarc(p3,t0,a0).
ptarcb(p3,t0,a2,a5).
ptarc(p4,t2,a5).
ptarc(p4,t6,a5).
ptarc(p5,t5,a5).
ptarc(p6,t4,a5).
ptarc(p7,t1,a5).
ptarc(p9,t7,a2).
tparcb(t0,p2,a3,a4).
tparc(t0,p9,a0).
tparcb(t0,p8,a2,a5).
tparc(t1,p6,a5).
tparc(t2,p3,a5).
tparc(t3,p5,a5).
tparc(t4,p4,a5).
tparc(t5,p7,a5).
tparc(t6,p3,a5).
tparc(t7,p1,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p3,a0,0).
holds(p3,a3,0).
holds(p3,a4,0).
holdsbonds(p3,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
