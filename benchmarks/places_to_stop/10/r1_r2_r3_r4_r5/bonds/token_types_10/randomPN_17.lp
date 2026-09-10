%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a7).
ptarc(p3,t4,a9).
ptarc(p4,t4,a6).
ptarcb(p4,t6,a1,a6).
ptarc(p5,t2,a4).
ptarcb(p6,t1,a5,a9).
ptarc(p7,t0,a8).
ptarc(p7,t0,a4).
ptarc(p7,t0,a9).
ptarc(p8,t5,a5).
ptarc(p9,t3,a5).
tparcb(t0,p1,a4,a8).
tparc(t0,p2,a9).
tparcb(t1,p3,a5,a9).
tparc(t2,p4,a4).
tparc(t3,p6,a5).
tparc(t4,p7,a9).
tparc(t4,p7,a6).
tparc(t5,p5,a5).
tparcb(t6,p7,a1,a6).
tparc(t7,p9,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a7,0).
holds(p5,a4,0).
holds(p7,a8,0).
holdsbonds(p4,a1,a6,0).
holdsbonds(p6,a5,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
