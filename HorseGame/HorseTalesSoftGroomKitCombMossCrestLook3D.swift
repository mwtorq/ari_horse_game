import SceneKit
import UIKit

/// Soft HT SoftGroomKitCombMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitCombMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKBBlooms(on: root)
        addHKBStems(on: root)
        addHKBLeaves(on: root)
        addHKBBees(on: root)
        addHKBDew(on: root)
        addHKBGrass(on: root)
        addHKBButterfly(on: root)
        addHKBStone(on: root)
        addHKBSoil(on: root)
        addHKBCloth(on: root)
        addHKBBase(on: root)
        addHKBShadow(on: root)
        polishSoftGroomKitCombMossCrestMaterials(on: root)
    }

    private static func addHKBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitCombMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKBStems(on root: SCNNode) {
        if root.childNode(withName: "htHKBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitCombMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitCombMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKBBees(on root: SCNNode) {
        if root.childNode(withName: "htHKBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitCombMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKBDew(on root: SCNNode) {
        if root.childNode(withName: "htHKBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitCombMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitCombMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitCombMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKBStone(on root: SCNNode) {
        if root.childNode(withName: "htHKBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitCombMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitCombMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitCombMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKBBase(on root: SCNNode) {
        if root.childNode(withName: "htHKBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitCombMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitCombMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitCombMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
