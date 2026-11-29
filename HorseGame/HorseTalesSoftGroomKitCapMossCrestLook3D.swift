import SceneKit
import UIKit

/// Soft HT SoftGroomKitCapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitCapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLBBlooms(on: root)
        addHLBStems(on: root)
        addHLBLeaves(on: root)
        addHLBBees(on: root)
        addHLBDew(on: root)
        addHLBGrass(on: root)
        addHLBButterfly(on: root)
        addHLBStone(on: root)
        addHLBSoil(on: root)
        addHLBCloth(on: root)
        addHLBBase(on: root)
        addHLBShadow(on: root)
        polishSoftGroomKitCapMossCrestMaterials(on: root)
    }

    private static func addHLBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitCapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLBStems(on root: SCNNode) {
        if root.childNode(withName: "htHLBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitCapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitCapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLBBees(on root: SCNNode) {
        if root.childNode(withName: "htHLBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitCapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLBDew(on root: SCNNode) {
        if root.childNode(withName: "htHLBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitCapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitCapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitCapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLBStone(on root: SCNNode) {
        if root.childNode(withName: "htHLBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitCapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroomKitCapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroomKitCapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLBBase(on root: SCNNode) {
        if root.childNode(withName: "htHLBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroomKitCapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroomKitCapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitCapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
