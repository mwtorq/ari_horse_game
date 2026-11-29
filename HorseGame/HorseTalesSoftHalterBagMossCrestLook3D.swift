import SceneKit
import UIKit

/// Soft HT SoftHalterBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRXBlooms(on: root)
        addHRXStems(on: root)
        addHRXLeaves(on: root)
        addHRXBees(on: root)
        addHRXDew(on: root)
        addHRXGrass(on: root)
        addHRXButterfly(on: root)
        addHRXStone(on: root)
        addHRXSoil(on: root)
        addHRXCloth(on: root)
        addHRXBase(on: root)
        addHRXShadow(on: root)
        polishSoftHalterBagMossCrestMaterials(on: root)
    }

    private static func addHRXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRXStems(on root: SCNNode) {
        if root.childNode(withName: "htHRXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRXBees(on root: SCNNode) {
        if root.childNode(withName: "htHRXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRXDew(on root: SCNNode) {
        if root.childNode(withName: "htHRXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRXStone(on root: SCNNode) {
        if root.childNode(withName: "htHRXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHalterBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHalterBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRXBase(on root: SCNNode) {
        if root.childNode(withName: "htHRXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHalterBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHalterBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
