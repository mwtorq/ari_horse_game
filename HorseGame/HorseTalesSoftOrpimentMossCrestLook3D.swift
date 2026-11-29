import SceneKit
import UIKit

/// Soft HT SoftOrpimentMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOrpimentMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEqiBlooms(on: root)
        addEqiStems(on: root)
        addEqiLeaves(on: root)
        addEqiBees(on: root)
        addEqiDew(on: root)
        addEqiGrass(on: root)
        addEqiButterfly(on: root)
        addEqiStone(on: root)
        addEqiSoil(on: root)
        addEqiCloth(on: root)
        addEqiBase(on: root)
        addEqiShadow(on: root)
        polishSoftOrpimentMossCrestMaterials(on: root)
    }

    private static func addEqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEqiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softOrpimentMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEqiStems(on root: SCNNode) {
        if root.childNode(withName: "htEqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEqiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softOrpimentMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEqiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softOrpimentMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEqiBees(on root: SCNNode) {
        if root.childNode(withName: "htEqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEqiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softOrpimentMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEqiDew(on root: SCNNode) {
        if root.childNode(withName: "htEqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEqiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softOrpimentMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htEqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEqiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softOrpimentMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEqiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softOrpimentMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEqiStone(on root: SCNNode) {
        if root.childNode(withName: "htEqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEqiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softOrpimentMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htEqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEqiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOrpimentMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htEqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEqiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOrpimentMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEqiBase(on root: SCNNode) {
        if root.childNode(withName: "htEqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEqiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOrpimentMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htEqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEqiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOrpimentMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOrpimentMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
