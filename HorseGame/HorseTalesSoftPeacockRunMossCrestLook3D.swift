import SceneKit
import UIKit

/// Soft HT SoftPeacockRunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeacockRunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNHBlooms(on: root)
        addBNHStems(on: root)
        addBNHLeaves(on: root)
        addBNHBees(on: root)
        addBNHDew(on: root)
        addBNHGrass(on: root)
        addBNHButterfly(on: root)
        addBNHStone(on: root)
        addBNHSoil(on: root)
        addBNHCloth(on: root)
        addBNHBase(on: root)
        addBNHShadow(on: root)
        polishSoftPeacockRunMossCrestMaterials(on: root)
    }

    private static func addBNHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNHBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeacockRunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNHStems(on root: SCNNode) {
        if root.childNode(withName: "htBNHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNHStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeacockRunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNHLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeacockRunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNHBees(on root: SCNNode) {
        if root.childNode(withName: "htBNHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNHBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeacockRunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNHDew(on root: SCNNode) {
        if root.childNode(withName: "htBNHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNHDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeacockRunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNHGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeacockRunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNHButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeacockRunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNHStone(on root: SCNNode) {
        if root.childNode(withName: "htBNHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNHStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeacockRunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNHSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPeacockRunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNHCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPeacockRunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNHBase(on root: SCNNode) {
        if root.childNode(withName: "htBNHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNHBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPeacockRunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNHShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPeacockRunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeacockRunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
