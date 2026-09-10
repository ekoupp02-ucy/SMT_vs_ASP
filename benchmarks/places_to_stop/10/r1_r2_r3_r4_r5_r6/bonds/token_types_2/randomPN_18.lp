%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarcb(p2,t6,a0,a1).
ptarcb(p3,t2,a0,a1).
ptarc(p4,t3,a0).
ptarc(p4,t7,a1).
ptarc(p5,t4,a1).
ptarc(p6,t1,a1).
ptarcb(p8,t0,a0,a1).
tparcb(t0,p3,a0,a1).
tparc(t1,p5,a1).
tparcb(t2,p9,a0,a1).
tparc(t3,p2,a0).
tparc(t4,p4,a1).
tparc(t5,p6,a1).
tparcb(t6,p8,a0,a1).
tparc(t7,p4,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
