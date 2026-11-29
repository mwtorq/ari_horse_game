import SceneKit
import UIKit

/// Soft HT SoftGroomKitTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKJBlooms(on: root)
        addHKJStems(on: root)
        addHKJLeaves(on: root)
        addHKJBees(on: root)
        addHKJDew(on: root)
        addHKJGrass(on: root)
        addHKJButterfly(on: root)
        addHKJStone(on: root)
        addHKJSoil(on: root)
        addHKJCloth(on: root)
        addHKJBase(on: root)
        addHKJShadow(on: root)
        polishSoftGroomKitTowelMossCrestMaterials(on: root)
    }

    private static func addHKJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKJStems(on root: SCNNode) {
        if root.childNode(withName: "htHKJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKJBees(on root: SCNNode) {
        if root.childNode(withName: "htHKJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKJDew(on root: SCNNode) {
        if root.childNode(withName: "htHKJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKJStone(on root: SCNNode) {
        if root.childNode(withName: "htHKJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGroomKitTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGroomKitTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKJBase(on root: SCNNode) {
        if root.childNode(withName: "htHKJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGroomKitTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGroomKitTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
