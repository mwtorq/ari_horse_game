import SceneKit
import UIKit

/// Soft HT SoftGrouseLekMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrouseLekMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNEBlooms(on: root)
        addBNEStems(on: root)
        addBNELeaves(on: root)
        addBNEBees(on: root)
        addBNEDew(on: root)
        addBNEGrass(on: root)
        addBNEButterfly(on: root)
        addBNEStone(on: root)
        addBNESoil(on: root)
        addBNECloth(on: root)
        addBNEBase(on: root)
        addBNEShadow(on: root)
        polishSoftGrouseLekMossCrestMaterials(on: root)
    }

    private static func addBNEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrouseLekMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNEStems(on root: SCNNode) {
        if root.childNode(withName: "htBNEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrouseLekMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrouseLekMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNEBees(on root: SCNNode) {
        if root.childNode(withName: "htBNEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrouseLekMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNEDew(on root: SCNNode) {
        if root.childNode(withName: "htBNEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrouseLekMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrouseLekMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrouseLekMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNEStone(on root: SCNNode) {
        if root.childNode(withName: "htBNEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrouseLekMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNESoil(on root: SCNNode) {
        if root.childNode(withName: "htBNESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrouseLekMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNECloth(on root: SCNNode) {
        if root.childNode(withName: "htBNECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrouseLekMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNEBase(on root: SCNNode) {
        if root.childNode(withName: "htBNEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrouseLekMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrouseLekMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrouseLekMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
