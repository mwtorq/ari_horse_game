import SceneKit
import UIKit

/// Soft HT SoftGroomKitComb2MossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitComb2MossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKRBlooms(on: root)
        addHKRStems(on: root)
        addHKRLeaves(on: root)
        addHKRBees(on: root)
        addHKRDew(on: root)
        addHKRGrass(on: root)
        addHKRButterfly(on: root)
        addHKRStone(on: root)
        addHKRSoil(on: root)
        addHKRCloth(on: root)
        addHKRBase(on: root)
        addHKRShadow(on: root)
        polishSoftGroomKitComb2MossCrestMaterials(on: root)
    }

    private static func addHKRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitComb2MossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKRStems(on root: SCNNode) {
        if root.childNode(withName: "htHKRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitComb2MossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitComb2MossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKRBees(on root: SCNNode) {
        if root.childNode(withName: "htHKRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitComb2MossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKRDew(on root: SCNNode) {
        if root.childNode(withName: "htHKRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitComb2MossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitComb2MossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitComb2MossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKRStone(on root: SCNNode) {
        if root.childNode(withName: "htHKRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitComb2MossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroomKitComb2MossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroomKitComb2MossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKRBase(on root: SCNNode) {
        if root.childNode(withName: "htHKRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroomKitComb2MossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroomKitComb2MossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitComb2MossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
