import SceneKit
import UIKit

/// Soft HT SoftFirnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFirnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIswBlooms(on: root)
        addIswStems(on: root)
        addIswLeaves(on: root)
        addIswBees(on: root)
        addIswDew(on: root)
        addIswGrass(on: root)
        addIswButterfly(on: root)
        addIswStone(on: root)
        addIswSoil(on: root)
        addIswCloth(on: root)
        addIswBase(on: root)
        addIswShadow(on: root)
        polishSoftFirnMossCrestMaterials(on: root)
    }

    private static func addIswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIswBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFirnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIswStems(on root: SCNNode) {
        if root.childNode(withName: "htIswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIswStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFirnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIswLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFirnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIswBees(on root: SCNNode) {
        if root.childNode(withName: "htIswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIswBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFirnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIswDew(on root: SCNNode) {
        if root.childNode(withName: "htIswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIswDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFirnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIswGrass(on root: SCNNode) {
        if root.childNode(withName: "htIswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIswGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFirnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIswButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFirnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIswStone(on root: SCNNode) {
        if root.childNode(withName: "htIswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIswStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFirnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIswSoil(on root: SCNNode) {
        if root.childNode(withName: "htIswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIswSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFirnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIswCloth(on root: SCNNode) {
        if root.childNode(withName: "htIswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIswCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFirnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIswBase(on root: SCNNode) {
        if root.childNode(withName: "htIswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIswBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFirnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIswShadow(on root: SCNNode) {
        if root.childNode(withName: "htIswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIswShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFirnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFirnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
