%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a6).
ptarc(p0,t6,a5).
ptarc(p2,t6,a1).
ptarc(p5,t2,a2).
ptarc(p6,t1,a2).
ptarc(p7,t4,a6).
ptarc(p8,t5,a6).
ptarc(p9,t0,a0).
ptarc(p9,t0,a6).
ptarcb(p9,t0,a8,a9).
tparc(t0,p1,a0).
tparcb(t0,p1,a8,a9).
tparc(t0,p8,a6).
tparc(t1,p5,a2).
tparc(t2,p2,a2).
tparc(t3,p7,a6).
tparc(t4,p6,a6).
tparc(t5,p3,a6).
tparc(t6,p9,a1).
tparc(t6,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a1,0).
holds(p5,a2,0).
holds(p9,a0,0).
holdsbonds(p9,a8,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
