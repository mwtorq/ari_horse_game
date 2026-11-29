import SceneKit
import UIKit

/// Soft HT SoftReinsRubberMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinsRubberMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJBBlooms(on: root)
        addFJBStems(on: root)
        addFJBLeaves(on: root)
        addFJBBees(on: root)
        addFJBDew(on: root)
        addFJBGrass(on: root)
        addFJBButterfly(on: root)
        addFJBStone(on: root)
        addFJBSoil(on: root)
        addFJBCloth(on: root)
        addFJBBase(on: root)
        addFJBShadow(on: root)
        polishSoftReinsRubberMossCrestMaterials(on: root)
    }

    private static func addFJBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinsRubberMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJBStems(on root: SCNNode) {
        if root.childNode(withName: "htFJBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinsRubberMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinsRubberMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJBBees(on root: SCNNode) {
        if root.childNode(withName: "htFJBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinsRubberMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJBDew(on root: SCNNode) {
        if root.childNode(withName: "htFJBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinsRubberMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinsRubberMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinsRubberMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJBStone(on root: SCNNode) {
        if root.childNode(withName: "htFJBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinsRubberMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinsRubberMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinsRubberMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJBBase(on root: SCNNode) {
        if root.childNode(withName: "htFJBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinsRubberMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinsRubberMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinsRubberMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
