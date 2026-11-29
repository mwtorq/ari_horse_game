import SceneKit
import UIKit

/// Soft HT SoftStudSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStudSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGVBlooms(on: root)
        addEGVStems(on: root)
        addEGVLeaves(on: root)
        addEGVBees(on: root)
        addEGVDew(on: root)
        addEGVGrass(on: root)
        addEGVButterfly(on: root)
        addEGVStone(on: root)
        addEGVSoil(on: root)
        addEGVCloth(on: root)
        addEGVBase(on: root)
        addEGVShadow(on: root)
        polishSoftStudSetMossCrestMaterials(on: root)
    }

    private static func addEGVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStudSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGVStems(on root: SCNNode) {
        if root.childNode(withName: "htEGVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStudSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStudSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGVBees(on root: SCNNode) {
        if root.childNode(withName: "htEGVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStudSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGVDew(on root: SCNNode) {
        if root.childNode(withName: "htEGVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStudSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStudSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStudSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGVStone(on root: SCNNode) {
        if root.childNode(withName: "htEGVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStudSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStudSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStudSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGVBase(on root: SCNNode) {
        if root.childNode(withName: "htEGVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStudSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStudSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStudSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
