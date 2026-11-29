import SceneKit
import UIKit

/// Soft HT SoftHandSpreaderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHandSpreaderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPCBlooms(on: root)
        addDPCStems(on: root)
        addDPCLeaves(on: root)
        addDPCBees(on: root)
        addDPCDew(on: root)
        addDPCGrass(on: root)
        addDPCButterfly(on: root)
        addDPCStone(on: root)
        addDPCSoil(on: root)
        addDPCCloth(on: root)
        addDPCBase(on: root)
        addDPCShadow(on: root)
        polishSoftHandSpreaderMossCrestMaterials(on: root)
    }

    private static func addDPCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHandSpreaderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPCStems(on root: SCNNode) {
        if root.childNode(withName: "htDPCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHandSpreaderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHandSpreaderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPCBees(on root: SCNNode) {
        if root.childNode(withName: "htDPCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHandSpreaderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPCDew(on root: SCNNode) {
        if root.childNode(withName: "htDPCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHandSpreaderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHandSpreaderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHandSpreaderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPCStone(on root: SCNNode) {
        if root.childNode(withName: "htDPCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHandSpreaderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHandSpreaderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHandSpreaderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPCBase(on root: SCNNode) {
        if root.childNode(withName: "htDPCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHandSpreaderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHandSpreaderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHandSpreaderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
