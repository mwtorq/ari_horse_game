import SceneKit
import UIKit

/// Soft HT SoftChapsSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGWBlooms(on: root)
        addIGWStems(on: root)
        addIGWLeaves(on: root)
        addIGWBees(on: root)
        addIGWDew(on: root)
        addIGWGrass(on: root)
        addIGWButterfly(on: root)
        addIGWStone(on: root)
        addIGWSoil(on: root)
        addIGWCloth(on: root)
        addIGWBase(on: root)
        addIGWShadow(on: root)
        polishSoftChapsSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIGWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGWStems(on root: SCNNode) {
        if root.childNode(withName: "htIGWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGWBees(on root: SCNNode) {
        if root.childNode(withName: "htIGWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGWDew(on root: SCNNode) {
        if root.childNode(withName: "htIGWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGWStone(on root: SCNNode) {
        if root.childNode(withName: "htIGWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChapsSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChapsSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGWBase(on root: SCNNode) {
        if root.childNode(withName: "htIGWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChapsSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChapsSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
