import SceneKit
import UIKit

/// Soft HT SoftGroomKitPolishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitPolishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKNBlooms(on: root)
        addHKNStems(on: root)
        addHKNLeaves(on: root)
        addHKNBees(on: root)
        addHKNDew(on: root)
        addHKNGrass(on: root)
        addHKNButterfly(on: root)
        addHKNStone(on: root)
        addHKNSoil(on: root)
        addHKNCloth(on: root)
        addHKNBase(on: root)
        addHKNShadow(on: root)
        polishSoftGroomKitPolishMossCrestMaterials(on: root)
    }

    private static func addHKNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitPolishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKNStems(on root: SCNNode) {
        if root.childNode(withName: "htHKNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitPolishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitPolishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKNBees(on root: SCNNode) {
        if root.childNode(withName: "htHKNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitPolishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKNDew(on root: SCNNode) {
        if root.childNode(withName: "htHKNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitPolishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitPolishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitPolishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKNStone(on root: SCNNode) {
        if root.childNode(withName: "htHKNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitPolishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGroomKitPolishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGroomKitPolishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKNBase(on root: SCNNode) {
        if root.childNode(withName: "htHKNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGroomKitPolishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGroomKitPolishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitPolishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
