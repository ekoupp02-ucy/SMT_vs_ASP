%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a4).
ptarc(p0,t5,a6).
ptarc(p3,t2,a1).
ptarc(p3,t2,a4).
ptarc(p3,t2,a5).
ptarc(p3,t2,a7).
ptarc(p4,t0,a3).
ptarc(p4,t0,a5).
ptarcb(p4,t0,a2,a4).
ptarc(p6,t4,a4).
ptarc(p8,t1,a3).
ptarc(p9,t6,a1).
tparc(t0,p7,a3).
tparcb(t0,p7,a2,a4).
tparc(t0,p5,a5).
tparc(t1,p6,a3).
tparcb(t2,p2,a4,a5).
tparc(t2,p9,a7).
tparc(t2,p9,a1).
tparc(t3,p6,a4).
tparc(t4,p3,a4).
tparc(t5,p8,a6).
tparc(t6,p4,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a6,0).
holds(p3,a1,0).
holds(p3,a5,0).
holds(p3,a7,0).
holds(p4,a3,0).
holdsbonds(p4,a2,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
