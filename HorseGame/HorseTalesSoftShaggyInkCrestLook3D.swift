import SceneKit
import UIKit

/// Soft HT SoftShaggyInkCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaggyInkCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYooBlooms(on: root)
        addYooStems(on: root)
        addYooLeaves(on: root)
        addYooBees(on: root)
        addYooDew(on: root)
        addYooGrass(on: root)
        addYooButterfly(on: root)
        addYooStone(on: root)
        addYooSoil(on: root)
        addYooCloth(on: root)
        addYooBase(on: root)
        addYooShadow(on: root)
        polishSoftShaggyInkCrestMaterials(on: root)
    }

    private static func addYooBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYooBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYooBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaggyInkCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYooStems(on root: SCNNode) {
        if root.childNode(withName: "htYooStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYooStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaggyInkCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYooLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYooLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYooLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaggyInkCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYooBees(on root: SCNNode) {
        if root.childNode(withName: "htYooBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYooBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaggyInkCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYooDew(on root: SCNNode) {
        if root.childNode(withName: "htYooDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYooDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaggyInkCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYooGrass(on root: SCNNode) {
        if root.childNode(withName: "htYooGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYooGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaggyInkCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYooButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYooButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYooButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaggyInkCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYooStone(on root: SCNNode) {
        if root.childNode(withName: "htYooStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYooStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaggyInkCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYooSoil(on root: SCNNode) {
        if root.childNode(withName: "htYooSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYooSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaggyInkCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYooCloth(on root: SCNNode) {
        if root.childNode(withName: "htYooCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYooCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaggyInkCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYooBase(on root: SCNNode) {
        if root.childNode(withName: "htYooBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYooBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaggyInkCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYooShadow(on root: SCNNode) {
        if root.childNode(withName: "htYooShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYooShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaggyInkCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaggyInkCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
