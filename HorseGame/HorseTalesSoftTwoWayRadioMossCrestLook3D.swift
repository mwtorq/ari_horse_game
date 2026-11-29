import SceneKit
import UIKit

/// Soft HT SoftTwoWayRadioMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTwoWayRadioMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBNBlooms(on: root)
        addEBNStems(on: root)
        addEBNLeaves(on: root)
        addEBNBees(on: root)
        addEBNDew(on: root)
        addEBNGrass(on: root)
        addEBNButterfly(on: root)
        addEBNStone(on: root)
        addEBNSoil(on: root)
        addEBNCloth(on: root)
        addEBNBase(on: root)
        addEBNShadow(on: root)
        polishSoftTwoWayRadioMossCrestMaterials(on: root)
    }

    private static func addEBNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTwoWayRadioMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBNStems(on root: SCNNode) {
        if root.childNode(withName: "htEBNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTwoWayRadioMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTwoWayRadioMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBNBees(on root: SCNNode) {
        if root.childNode(withName: "htEBNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTwoWayRadioMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBNDew(on root: SCNNode) {
        if root.childNode(withName: "htEBNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTwoWayRadioMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTwoWayRadioMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTwoWayRadioMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBNStone(on root: SCNNode) {
        if root.childNode(withName: "htEBNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTwoWayRadioMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTwoWayRadioMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTwoWayRadioMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBNBase(on root: SCNNode) {
        if root.childNode(withName: "htEBNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTwoWayRadioMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTwoWayRadioMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTwoWayRadioMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
