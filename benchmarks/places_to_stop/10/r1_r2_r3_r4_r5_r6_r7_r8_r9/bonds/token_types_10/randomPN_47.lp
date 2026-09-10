%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a7).
ptarc(p2,t5,a7).
ptarc(p3,t6,a5).
ptarc(p4,t4,a7).
ptarc(p5,t3,a7).
ptarc(p7,t2,a5).
ptarc(p9,t0,a6).
ptarc(p9,t0,a1).
ptarc(p9,t0,a0).
ptarc(p9,t0,a8).
ptarcb(p9,t0,a5,a7).
tparc(t0,p1,a8).
tparc(t0,p1,a0).
tparc(t0,p8,a1).
tparc(t0,p8,a6).
tparcb(t0,p8,a5,a7).
tparc(t1,p4,a7).
tparc(t2,p3,a5).
tparc(t3,p2,a7).
tparc(t4,p5,a7).
tparc(t5,p7,a7).
tparc(t6,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a9,0).
holds(p9,a0,0).
holds(p9,a1,0).
holds(p9,a6,0).
holds(p9,a8,0).
holdsbonds(p9,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
