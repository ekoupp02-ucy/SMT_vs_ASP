%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a7).
ptarc(p0,t1,a5).
ptarc(p0,t1,a2).
ptarc(p0,t1,a0).
ptarc(p0,t2,a1).
ptarc(p2,t0,a3).
ptarcb(p2,t0,a0,a6).
ptarc(p4,t3,a1).
ptarcb(p6,t5,a0,a6).
ptarc(p7,t4,a6).
ptarc(p8,t7,a6).
ptarc(p9,t6,a2).
tparc(t0,p3,a3).
tparcb(t0,p6,a0,a6).
tparcb(t1,p3,a0,a5).
tparc(t1,p1,a7).
tparc(t1,p1,a2).
tparc(t2,p4,a1).
tparc(t3,p2,a1).
tparc(t4,p8,a6).
tparcb(t5,p7,a0,a6).
tparc(t6,p1,a2).
tparc(t7,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p2,a3,0).
holdsbonds(p2,a0,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
