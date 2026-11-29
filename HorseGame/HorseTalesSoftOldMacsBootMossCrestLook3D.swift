import SceneKit
import UIKit

/// Soft HT SoftOldMacsBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOldMacsBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFABBlooms(on: root)
        addFABStems(on: root)
        addFABLeaves(on: root)
        addFABBees(on: root)
        addFABDew(on: root)
        addFABGrass(on: root)
        addFABButterfly(on: root)
        addFABStone(on: root)
        addFABSoil(on: root)
        addFABCloth(on: root)
        addFABBase(on: root)
        addFABShadow(on: root)
        polishSoftOldMacsBootMossCrestMaterials(on: root)
    }

    private static func addFABBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFABBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFABBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOldMacsBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFABStems(on root: SCNNode) {
        if root.childNode(withName: "htFABStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFABStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOldMacsBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFABLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFABLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFABLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOldMacsBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFABBees(on root: SCNNode) {
        if root.childNode(withName: "htFABBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFABBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOldMacsBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFABDew(on root: SCNNode) {
        if root.childNode(withName: "htFABDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFABDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOldMacsBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFABGrass(on root: SCNNode) {
        if root.childNode(withName: "htFABGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFABGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOldMacsBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFABButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFABButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFABButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOldMacsBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFABStone(on root: SCNNode) {
        if root.childNode(withName: "htFABStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFABStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOldMacsBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFABSoil(on root: SCNNode) {
        if root.childNode(withName: "htFABSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFABSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOldMacsBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFABCloth(on root: SCNNode) {
        if root.childNode(withName: "htFABCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFABCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOldMacsBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFABBase(on root: SCNNode) {
        if root.childNode(withName: "htFABBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFABBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOldMacsBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFABShadow(on root: SCNNode) {
        if root.childNode(withName: "htFABShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFABShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOldMacsBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOldMacsBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
