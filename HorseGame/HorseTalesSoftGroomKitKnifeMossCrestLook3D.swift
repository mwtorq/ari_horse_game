import SceneKit
import UIKit

/// Soft HT SoftGroomKitKnifeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitKnifeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKHBlooms(on: root)
        addHKHStems(on: root)
        addHKHLeaves(on: root)
        addHKHBees(on: root)
        addHKHDew(on: root)
        addHKHGrass(on: root)
        addHKHButterfly(on: root)
        addHKHStone(on: root)
        addHKHSoil(on: root)
        addHKHCloth(on: root)
        addHKHBase(on: root)
        addHKHShadow(on: root)
        polishSoftGroomKitKnifeMossCrestMaterials(on: root)
    }

    private static func addHKHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitKnifeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKHStems(on root: SCNNode) {
        if root.childNode(withName: "htHKHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitKnifeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitKnifeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKHBees(on root: SCNNode) {
        if root.childNode(withName: "htHKHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitKnifeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKHDew(on root: SCNNode) {
        if root.childNode(withName: "htHKHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitKnifeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitKnifeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitKnifeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKHStone(on root: SCNNode) {
        if root.childNode(withName: "htHKHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitKnifeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroomKitKnifeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroomKitKnifeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKHBase(on root: SCNNode) {
        if root.childNode(withName: "htHKHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroomKitKnifeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGroomKitKnifeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitKnifeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
