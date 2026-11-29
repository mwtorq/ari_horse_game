import SceneKit
import UIKit

/// Soft HT SoftWireStripperFineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWireStripperFineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEJBlooms(on: root)
        addEEJStems(on: root)
        addEEJLeaves(on: root)
        addEEJBees(on: root)
        addEEJDew(on: root)
        addEEJGrass(on: root)
        addEEJButterfly(on: root)
        addEEJStone(on: root)
        addEEJSoil(on: root)
        addEEJCloth(on: root)
        addEEJBase(on: root)
        addEEJShadow(on: root)
        polishSoftWireStripperFineMossCrestMaterials(on: root)
    }

    private static func addEEJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWireStripperFineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEJStems(on root: SCNNode) {
        if root.childNode(withName: "htEEJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWireStripperFineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWireStripperFineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEJBees(on root: SCNNode) {
        if root.childNode(withName: "htEEJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWireStripperFineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEJDew(on root: SCNNode) {
        if root.childNode(withName: "htEEJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWireStripperFineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWireStripperFineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWireStripperFineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEJStone(on root: SCNNode) {
        if root.childNode(withName: "htEEJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWireStripperFineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWireStripperFineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWireStripperFineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEJBase(on root: SCNNode) {
        if root.childNode(withName: "htEEJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWireStripperFineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWireStripperFineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWireStripperFineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
