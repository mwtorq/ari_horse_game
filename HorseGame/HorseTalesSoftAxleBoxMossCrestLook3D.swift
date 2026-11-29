import SceneKit
import UIKit

/// Soft HT SoftAxleBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAxleBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWMBlooms(on: root)
        addBWMStems(on: root)
        addBWMLeaves(on: root)
        addBWMBees(on: root)
        addBWMDew(on: root)
        addBWMGrass(on: root)
        addBWMButterfly(on: root)
        addBWMStone(on: root)
        addBWMSoil(on: root)
        addBWMCloth(on: root)
        addBWMBase(on: root)
        addBWMShadow(on: root)
        polishSoftAxleBoxMossCrestMaterials(on: root)
    }

    private static func addBWMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAxleBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWMStems(on root: SCNNode) {
        if root.childNode(withName: "htBWMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAxleBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAxleBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWMBees(on root: SCNNode) {
        if root.childNode(withName: "htBWMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAxleBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWMDew(on root: SCNNode) {
        if root.childNode(withName: "htBWMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAxleBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAxleBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAxleBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWMStone(on root: SCNNode) {
        if root.childNode(withName: "htBWMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAxleBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAxleBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAxleBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWMBase(on root: SCNNode) {
        if root.childNode(withName: "htBWMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAxleBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAxleBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAxleBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
