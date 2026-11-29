import SceneKit
import UIKit

/// Soft HT SoftHayloftPulleyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftPulleyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSXBlooms(on: root)
        addGSXStems(on: root)
        addGSXLeaves(on: root)
        addGSXBees(on: root)
        addGSXDew(on: root)
        addGSXGrass(on: root)
        addGSXButterfly(on: root)
        addGSXStone(on: root)
        addGSXSoil(on: root)
        addGSXCloth(on: root)
        addGSXBase(on: root)
        addGSXShadow(on: root)
        polishSoftHayloftPulleyMossCrestMaterials(on: root)
    }

    private static func addGSXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftPulleyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSXStems(on root: SCNNode) {
        if root.childNode(withName: "htGSXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftPulleyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftPulleyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSXBees(on root: SCNNode) {
        if root.childNode(withName: "htGSXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftPulleyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSXDew(on root: SCNNode) {
        if root.childNode(withName: "htGSXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftPulleyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftPulleyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftPulleyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSXStone(on root: SCNNode) {
        if root.childNode(withName: "htGSXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftPulleyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayloftPulleyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayloftPulleyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSXBase(on root: SCNNode) {
        if root.childNode(withName: "htGSXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayloftPulleyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayloftPulleyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftPulleyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
