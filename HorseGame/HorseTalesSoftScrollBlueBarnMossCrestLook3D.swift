import SceneKit
import UIKit

/// Soft HT SoftScrollBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIPBlooms(on: root)
        addJIPStems(on: root)
        addJIPLeaves(on: root)
        addJIPBees(on: root)
        addJIPDew(on: root)
        addJIPGrass(on: root)
        addJIPButterfly(on: root)
        addJIPStone(on: root)
        addJIPSoil(on: root)
        addJIPCloth(on: root)
        addJIPBase(on: root)
        addJIPShadow(on: root)
        polishSoftScrollBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJIPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIPStems(on root: SCNNode) {
        if root.childNode(withName: "htJIPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIPBees(on root: SCNNode) {
        if root.childNode(withName: "htJIPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIPDew(on root: SCNNode) {
        if root.childNode(withName: "htJIPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIPStone(on root: SCNNode) {
        if root.childNode(withName: "htJIPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIPBase(on root: SCNNode) {
        if root.childNode(withName: "htJIPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
