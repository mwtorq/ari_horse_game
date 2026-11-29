import SceneKit
import UIKit

/// Soft HT SoftHelmetLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICZBlooms(on: root)
        addICZStems(on: root)
        addICZLeaves(on: root)
        addICZBees(on: root)
        addICZDew(on: root)
        addICZGrass(on: root)
        addICZButterfly(on: root)
        addICZStone(on: root)
        addICZSoil(on: root)
        addICZCloth(on: root)
        addICZBase(on: root)
        addICZShadow(on: root)
        polishSoftHelmetLabelMossCrestMaterials(on: root)
    }

    private static func addICZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICZStems(on root: SCNNode) {
        if root.childNode(withName: "htICZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICZBees(on root: SCNNode) {
        if root.childNode(withName: "htICZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICZDew(on root: SCNNode) {
        if root.childNode(withName: "htICZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICZGrass(on root: SCNNode) {
        if root.childNode(withName: "htICZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICZStone(on root: SCNNode) {
        if root.childNode(withName: "htICZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICZSoil(on root: SCNNode) {
        if root.childNode(withName: "htICZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICZCloth(on root: SCNNode) {
        if root.childNode(withName: "htICZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICZBase(on root: SCNNode) {
        if root.childNode(withName: "htICZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICZShadow(on root: SCNNode) {
        if root.childNode(withName: "htICZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
