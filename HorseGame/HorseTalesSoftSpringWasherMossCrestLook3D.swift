import SceneKit
import UIKit

/// Soft HT SoftSpringWasherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpringWasherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPWBlooms(on: root)
        addCPWStems(on: root)
        addCPWLeaves(on: root)
        addCPWBees(on: root)
        addCPWDew(on: root)
        addCPWGrass(on: root)
        addCPWButterfly(on: root)
        addCPWStone(on: root)
        addCPWSoil(on: root)
        addCPWCloth(on: root)
        addCPWBase(on: root)
        addCPWShadow(on: root)
        polishSoftSpringWasherMossCrestMaterials(on: root)
    }

    private static func addCPWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpringWasherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPWStems(on root: SCNNode) {
        if root.childNode(withName: "htCPWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpringWasherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpringWasherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPWBees(on root: SCNNode) {
        if root.childNode(withName: "htCPWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpringWasherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPWDew(on root: SCNNode) {
        if root.childNode(withName: "htCPWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpringWasherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpringWasherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpringWasherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPWStone(on root: SCNNode) {
        if root.childNode(withName: "htCPWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpringWasherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpringWasherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpringWasherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPWBase(on root: SCNNode) {
        if root.childNode(withName: "htCPWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpringWasherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpringWasherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpringWasherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
