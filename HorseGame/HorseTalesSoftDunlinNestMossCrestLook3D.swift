import SceneKit
import UIKit

/// Soft HT SoftDunlinNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDunlinNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMBBlooms(on: root)
        addBMBStems(on: root)
        addBMBLeaves(on: root)
        addBMBBees(on: root)
        addBMBDew(on: root)
        addBMBGrass(on: root)
        addBMBButterfly(on: root)
        addBMBStone(on: root)
        addBMBSoil(on: root)
        addBMBCloth(on: root)
        addBMBBase(on: root)
        addBMBShadow(on: root)
        polishSoftDunlinNestMossCrestMaterials(on: root)
    }

    private static func addBMBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMBBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDunlinNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMBStems(on root: SCNNode) {
        if root.childNode(withName: "htBMBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMBStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDunlinNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMBLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDunlinNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMBBees(on root: SCNNode) {
        if root.childNode(withName: "htBMBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMBBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDunlinNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMBDew(on root: SCNNode) {
        if root.childNode(withName: "htBMBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMBDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDunlinNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMBGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDunlinNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMBButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDunlinNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMBStone(on root: SCNNode) {
        if root.childNode(withName: "htBMBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMBStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDunlinNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMBSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDunlinNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMBCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDunlinNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMBBase(on root: SCNNode) {
        if root.childNode(withName: "htBMBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMBBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDunlinNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMBShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDunlinNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDunlinNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
