%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a0).
ptarc(p3,t2,a4).
ptarcb(p3,t2,a4,a7).
ptarc(p3,t4,a4).
ptarc(p4,t1,a4).
ptarc(p7,t0,a6).
ptarc(p7,t0,a7).
ptarc(p7,t0,a5).
ptarc(p7,t0,a4).
ptarc(p7,t0,a9).
ptarc(p7,t0,a8).
ptarc(p7,t0,a1).
ptarc(p8,t3,a1).
tparc(t0,p1,a1).
tparc(t0,p6,a8).
tparcb(t0,p5,a4,a6).
tparc(t0,p9,a9).
tparc(t0,p9,a7).
tparc(t0,p2,a5).
tparc(t1,p3,a4).
tparc(t2,p3,a4).
tparcb(t2,p3,a4,a7).
tparc(t3,p4,a1).
tparc(t4,p7,a4).
tparc(t5,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p7,a1,0).
holds(p7,a5,0).
holds(p7,a6,0).
holds(p7,a8,0).
holds(p7,a9,0).
holdsbonds(p3,a4,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
