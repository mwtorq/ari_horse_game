import SceneKit
import UIKit

/// Soft HT SoftCutoffDiscWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCutoffDiscWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKNBlooms(on: root)
        addEKNStems(on: root)
        addEKNLeaves(on: root)
        addEKNBees(on: root)
        addEKNDew(on: root)
        addEKNGrass(on: root)
        addEKNButterfly(on: root)
        addEKNStone(on: root)
        addEKNSoil(on: root)
        addEKNCloth(on: root)
        addEKNBase(on: root)
        addEKNShadow(on: root)
        polishSoftCutoffDiscWeldMossCrestMaterials(on: root)
    }

    private static func addEKNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCutoffDiscWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKNStems(on root: SCNNode) {
        if root.childNode(withName: "htEKNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCutoffDiscWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCutoffDiscWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKNBees(on root: SCNNode) {
        if root.childNode(withName: "htEKNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCutoffDiscWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKNDew(on root: SCNNode) {
        if root.childNode(withName: "htEKNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCutoffDiscWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCutoffDiscWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCutoffDiscWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKNStone(on root: SCNNode) {
        if root.childNode(withName: "htEKNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCutoffDiscWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCutoffDiscWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCutoffDiscWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKNBase(on root: SCNNode) {
        if root.childNode(withName: "htEKNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCutoffDiscWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCutoffDiscWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCutoffDiscWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
