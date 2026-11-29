import SceneKit
import UIKit

/// Soft HT SoftGroomKitBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKSBlooms(on: root)
        addHKSStems(on: root)
        addHKSLeaves(on: root)
        addHKSBees(on: root)
        addHKSDew(on: root)
        addHKSGrass(on: root)
        addHKSButterfly(on: root)
        addHKSStone(on: root)
        addHKSSoil(on: root)
        addHKSCloth(on: root)
        addHKSBase(on: root)
        addHKSShadow(on: root)
        polishSoftGroomKitBagMossCrestMaterials(on: root)
    }

    private static func addHKSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKSStems(on root: SCNNode) {
        if root.childNode(withName: "htHKSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKSBees(on root: SCNNode) {
        if root.childNode(withName: "htHKSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKSDew(on root: SCNNode) {
        if root.childNode(withName: "htHKSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKSStone(on root: SCNNode) {
        if root.childNode(withName: "htHKSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroomKitBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroomKitBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKSBase(on root: SCNNode) {
        if root.childNode(withName: "htHKSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroomKitBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroomKitBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
