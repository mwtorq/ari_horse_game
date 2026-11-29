import SceneKit
import UIKit

/// Soft HT SoftRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAjxBlooms(on: root)
        addAjxStems(on: root)
        addAjxLeaves(on: root)
        addAjxBees(on: root)
        addAjxDew(on: root)
        addAjxGrass(on: root)
        addAjxButterfly(on: root)
        addAjxStone(on: root)
        addAjxSoil(on: root)
        addAjxCloth(on: root)
        addAjxBase(on: root)
        addAjxShadow(on: root)
        polishSoftRingMossCrestMaterials(on: root)
    }

    private static func addAjxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAjxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjxBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAjxStems(on root: SCNNode) {
        if root.childNode(withName: "htAjxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjxStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAjxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAjxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjxLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAjxBees(on root: SCNNode) {
        if root.childNode(withName: "htAjxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjxBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAjxDew(on root: SCNNode) {
        if root.childNode(withName: "htAjxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjxDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAjxGrass(on root: SCNNode) {
        if root.childNode(withName: "htAjxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjxGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAjxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAjxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjxButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAjxStone(on root: SCNNode) {
        if root.childNode(withName: "htAjxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjxStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAjxSoil(on root: SCNNode) {
        if root.childNode(withName: "htAjxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjxSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAjxCloth(on root: SCNNode) {
        if root.childNode(withName: "htAjxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjxCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAjxBase(on root: SCNNode) {
        if root.childNode(withName: "htAjxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjxBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAjxShadow(on root: SCNNode) {
        if root.childNode(withName: "htAjxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjxShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
