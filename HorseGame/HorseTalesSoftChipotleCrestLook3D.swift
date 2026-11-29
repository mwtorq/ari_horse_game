import SceneKit
import UIKit

/// Soft HT SoftChipotleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChipotleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addChpBlooms(on: root)
        addChpStems(on: root)
        addChpLeaves(on: root)
        addChpBees(on: root)
        addChpDew(on: root)
        addChpGrass(on: root)
        addChpButterfly(on: root)
        addChpStone(on: root)
        addChpSoil(on: root)
        addChpCloth(on: root)
        addChpBase(on: root)
        addChpShadow(on: root)
        polishSoftChipotleCrestMaterials(on: root)
    }

    private static func addChpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChpBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChipotleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChpStems(on root: SCNNode) {
        if root.childNode(withName: "htChpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChpStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChipotleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChpLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChipotleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChpBees(on root: SCNNode) {
        if root.childNode(withName: "htChpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChpBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChipotleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChpDew(on root: SCNNode) {
        if root.childNode(withName: "htChpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChpDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChipotleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChpGrass(on root: SCNNode) {
        if root.childNode(withName: "htChpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChpGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChipotleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChpButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChipotleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChpStone(on root: SCNNode) {
        if root.childNode(withName: "htChpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChpStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChipotleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChpSoil(on root: SCNNode) {
        if root.childNode(withName: "htChpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChpSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipotleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChpCloth(on root: SCNNode) {
        if root.childNode(withName: "htChpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChpCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipotleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChpBase(on root: SCNNode) {
        if root.childNode(withName: "htChpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChpBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipotleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChpShadow(on root: SCNNode) {
        if root.childNode(withName: "htChpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChpShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipotleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChipotleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
