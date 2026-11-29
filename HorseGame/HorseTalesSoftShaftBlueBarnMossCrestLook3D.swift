import SceneKit
import UIKit

/// Soft HT SoftShaftBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFZBlooms(on: root)
        addKFZStems(on: root)
        addKFZLeaves(on: root)
        addKFZBees(on: root)
        addKFZDew(on: root)
        addKFZGrass(on: root)
        addKFZButterfly(on: root)
        addKFZStone(on: root)
        addKFZSoil(on: root)
        addKFZCloth(on: root)
        addKFZBase(on: root)
        addKFZShadow(on: root)
        polishSoftShaftBlueBarnMossCrestMaterials(on: root)
    }

    private static func addKFZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFZStems(on root: SCNNode) {
        if root.childNode(withName: "htKFZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFZBees(on root: SCNNode) {
        if root.childNode(withName: "htKFZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFZDew(on root: SCNNode) {
        if root.childNode(withName: "htKFZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFZGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFZStone(on root: SCNNode) {
        if root.childNode(withName: "htKFZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFZSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFZCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFZBase(on root: SCNNode) {
        if root.childNode(withName: "htKFZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFZShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
