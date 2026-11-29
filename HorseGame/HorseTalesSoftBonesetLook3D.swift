import SceneKit
import UIKit

/// Soft HT SoftBoneset accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBonesetLook3D {

    static func applyAll(on root: SCNNode) {
        addBneBlooms(on: root)
        addBneStems(on: root)
        addBneLeaves(on: root)
        addBneBees(on: root)
        addBneDew(on: root)
        addBneGrass(on: root)
        addBneButterfly(on: root)
        addBneStone(on: root)
        addBneSoil(on: root)
        addBneCloth(on: root)
        addBneBase(on: root)
        addBneShadow(on: root)
        polishSoftBonesetMaterials(on: root)
    }

    private static func addBneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBneBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBonesetBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBneStems(on root: SCNNode) {
        if root.childNode(withName: "htBneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBneStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBonesetStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBneLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBonesetLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBneBees(on root: SCNNode) {
        if root.childNode(withName: "htBneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBneBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBonesetBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBneDew(on root: SCNNode) {
        if root.childNode(withName: "htBneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBneDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBonesetDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBneGrass(on root: SCNNode) {
        if root.childNode(withName: "htBneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBneGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBonesetGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBneButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBonesetButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBneStone(on root: SCNNode) {
        if root.childNode(withName: "htBneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBneStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBonesetStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBneSoil(on root: SCNNode) {
        if root.childNode(withName: "htBneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBneSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBonesetSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBneCloth(on root: SCNNode) {
        if root.childNode(withName: "htBneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBneCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBonesetCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBneBase(on root: SCNNode) {
        if root.childNode(withName: "htBneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBneBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBonesetBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBneShadow(on root: SCNNode) {
        if root.childNode(withName: "htBneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBneShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBonesetShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBonesetMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
