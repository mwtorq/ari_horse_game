import SceneKit
import UIKit

/// Soft HT SoftWeldingCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeldingCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHXBlooms(on: root)
        addEHXStems(on: root)
        addEHXLeaves(on: root)
        addEHXBees(on: root)
        addEHXDew(on: root)
        addEHXGrass(on: root)
        addEHXButterfly(on: root)
        addEHXStone(on: root)
        addEHXSoil(on: root)
        addEHXCloth(on: root)
        addEHXBase(on: root)
        addEHXShadow(on: root)
        polishSoftWeldingCartMossCrestMaterials(on: root)
    }

    private static func addEHXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeldingCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHXStems(on root: SCNNode) {
        if root.childNode(withName: "htEHXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeldingCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeldingCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHXBees(on root: SCNNode) {
        if root.childNode(withName: "htEHXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeldingCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHXDew(on root: SCNNode) {
        if root.childNode(withName: "htEHXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeldingCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeldingCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeldingCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHXStone(on root: SCNNode) {
        if root.childNode(withName: "htEHXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeldingCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWeldingCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWeldingCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHXBase(on root: SCNNode) {
        if root.childNode(withName: "htEHXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWeldingCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWeldingCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeldingCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
