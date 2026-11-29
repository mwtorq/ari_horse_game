import SceneKit
import UIKit

/// Soft HT SoftGroomKitCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKXBlooms(on: root)
        addHKXStems(on: root)
        addHKXLeaves(on: root)
        addHKXBees(on: root)
        addHKXDew(on: root)
        addHKXGrass(on: root)
        addHKXButterfly(on: root)
        addHKXStone(on: root)
        addHKXSoil(on: root)
        addHKXCloth(on: root)
        addHKXBase(on: root)
        addHKXShadow(on: root)
        polishSoftGroomKitCartMossCrestMaterials(on: root)
    }

    private static func addHKXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKXStems(on root: SCNNode) {
        if root.childNode(withName: "htHKXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKXBees(on root: SCNNode) {
        if root.childNode(withName: "htHKXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKXDew(on root: SCNNode) {
        if root.childNode(withName: "htHKXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKXStone(on root: SCNNode) {
        if root.childNode(withName: "htHKXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGroomKitCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGroomKitCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKXBase(on root: SCNNode) {
        if root.childNode(withName: "htHKXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGroomKitCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGroomKitCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
