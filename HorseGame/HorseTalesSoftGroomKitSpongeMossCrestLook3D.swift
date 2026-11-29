import SceneKit
import UIKit

/// Soft HT SoftGroomKitSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKIBlooms(on: root)
        addHKIStems(on: root)
        addHKILeaves(on: root)
        addHKIBees(on: root)
        addHKIDew(on: root)
        addHKIGrass(on: root)
        addHKIButterfly(on: root)
        addHKIStone(on: root)
        addHKISoil(on: root)
        addHKICloth(on: root)
        addHKIBase(on: root)
        addHKIShadow(on: root)
        polishSoftGroomKitSpongeMossCrestMaterials(on: root)
    }

    private static func addHKIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKIStems(on root: SCNNode) {
        if root.childNode(withName: "htHKIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKIBees(on root: SCNNode) {
        if root.childNode(withName: "htHKIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKIDew(on root: SCNNode) {
        if root.childNode(withName: "htHKIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKIStone(on root: SCNNode) {
        if root.childNode(withName: "htHKIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKISoil(on root: SCNNode) {
        if root.childNode(withName: "htHKISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroomKitSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKICloth(on root: SCNNode) {
        if root.childNode(withName: "htHKICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroomKitSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKIBase(on root: SCNNode) {
        if root.childNode(withName: "htHKIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroomKitSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroomKitSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
