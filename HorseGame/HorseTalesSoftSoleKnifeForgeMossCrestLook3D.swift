import SceneKit
import UIKit

/// Soft HT SoftSoleKnifeForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoleKnifeForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZDBlooms(on: root)
        addEZDStems(on: root)
        addEZDLeaves(on: root)
        addEZDBees(on: root)
        addEZDDew(on: root)
        addEZDGrass(on: root)
        addEZDButterfly(on: root)
        addEZDStone(on: root)
        addEZDSoil(on: root)
        addEZDCloth(on: root)
        addEZDBase(on: root)
        addEZDShadow(on: root)
        polishSoftSoleKnifeForgeMossCrestMaterials(on: root)
    }

    private static func addEZDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoleKnifeForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZDStems(on root: SCNNode) {
        if root.childNode(withName: "htEZDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoleKnifeForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoleKnifeForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZDBees(on root: SCNNode) {
        if root.childNode(withName: "htEZDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoleKnifeForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZDDew(on root: SCNNode) {
        if root.childNode(withName: "htEZDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoleKnifeForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoleKnifeForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoleKnifeForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZDStone(on root: SCNNode) {
        if root.childNode(withName: "htEZDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoleKnifeForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSoleKnifeForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSoleKnifeForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZDBase(on root: SCNNode) {
        if root.childNode(withName: "htEZDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSoleKnifeForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSoleKnifeForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoleKnifeForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
