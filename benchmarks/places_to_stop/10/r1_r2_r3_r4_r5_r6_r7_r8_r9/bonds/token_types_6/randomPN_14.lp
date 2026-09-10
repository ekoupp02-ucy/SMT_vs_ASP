%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a2).
ptarc(p0,t0,a0).
ptarc(p0,t0,a4).
ptarc(p0,t0,a3).
ptarc(p0,t0,a5).
ptarc(p0,t0,a1).
ptarc(p0,t1,a2).
ptarcb(p0,t1,a1,a3).
ptarc(p3,t2,a4).
ptarcb(p3,t2,a1,a5).
ptarc(p4,t3,a1).
ptarc(p4,t3,a5).
ptarc(p4,t3,a2).
ptarc(p6,t4,a4).
ptarc(p8,t5,a5).
ptarc(p9,t6,a1).
tparcb(t0,p9,a1,a5).
tparc(t0,p6,a0).
tparc(t0,p6,a4).
tparc(t0,p1,a2).
tparc(t0,p1,a3).
tparcb(t1,p6,a1,a3).
tparcb(t1,p6,a2,a3).
tparc(t2,p7,a4).
tparcb(t2,p1,a1,a5).
tparcb(t3,p8,a1,a5).
tparc(t3,p5,a2).
tparc(t4,p4,a4).
tparc(t5,p2,a5).
tparc(t6,p7,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holdsbonds(p0,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
