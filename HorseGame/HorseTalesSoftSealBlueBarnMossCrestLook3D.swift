import SceneKit
import UIKit

/// Soft HT SoftSealBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJVBlooms(on: root)
        addJJVStems(on: root)
        addJJVLeaves(on: root)
        addJJVBees(on: root)
        addJJVDew(on: root)
        addJJVGrass(on: root)
        addJJVButterfly(on: root)
        addJJVStone(on: root)
        addJJVSoil(on: root)
        addJJVCloth(on: root)
        addJJVBase(on: root)
        addJJVShadow(on: root)
        polishSoftSealBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJJVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJVStems(on root: SCNNode) {
        if root.childNode(withName: "htJJVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJVBees(on root: SCNNode) {
        if root.childNode(withName: "htJJVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJVDew(on root: SCNNode) {
        if root.childNode(withName: "htJJVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJVStone(on root: SCNNode) {
        if root.childNode(withName: "htJJVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSealBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSealBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJVBase(on root: SCNNode) {
        if root.childNode(withName: "htJJVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSealBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSealBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
