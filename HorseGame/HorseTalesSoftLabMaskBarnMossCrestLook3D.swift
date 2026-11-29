import SceneKit
import UIKit

/// Soft HT SoftLabMaskBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLabMaskBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFOBlooms(on: root)
        addGFOStems(on: root)
        addGFOLeaves(on: root)
        addGFOBees(on: root)
        addGFODew(on: root)
        addGFOGrass(on: root)
        addGFOButterfly(on: root)
        addGFOStone(on: root)
        addGFOSoil(on: root)
        addGFOCloth(on: root)
        addGFOBase(on: root)
        addGFOShadow(on: root)
        polishSoftLabMaskBarnMossCrestMaterials(on: root)
    }

    private static func addGFOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLabMaskBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFOStems(on root: SCNNode) {
        if root.childNode(withName: "htGFOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLabMaskBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLabMaskBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFOBees(on root: SCNNode) {
        if root.childNode(withName: "htGFOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLabMaskBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFODew(on root: SCNNode) {
        if root.childNode(withName: "htGFODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLabMaskBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLabMaskBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLabMaskBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFOStone(on root: SCNNode) {
        if root.childNode(withName: "htGFOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLabMaskBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLabMaskBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLabMaskBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFOBase(on root: SCNNode) {
        if root.childNode(withName: "htGFOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLabMaskBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLabMaskBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLabMaskBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
