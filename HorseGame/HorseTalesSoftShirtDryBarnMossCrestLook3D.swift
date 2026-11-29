import SceneKit
import UIKit

/// Soft HT SoftShirtDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKUBlooms(on: root)
        addIKUStems(on: root)
        addIKULeaves(on: root)
        addIKUBees(on: root)
        addIKUDew(on: root)
        addIKUGrass(on: root)
        addIKUButterfly(on: root)
        addIKUStone(on: root)
        addIKUSoil(on: root)
        addIKUCloth(on: root)
        addIKUBase(on: root)
        addIKUShadow(on: root)
        polishSoftShirtDryBarnMossCrestMaterials(on: root)
    }

    private static func addIKUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKUStems(on root: SCNNode) {
        if root.childNode(withName: "htIKUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKUBees(on root: SCNNode) {
        if root.childNode(withName: "htIKUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKUDew(on root: SCNNode) {
        if root.childNode(withName: "htIKUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKUStone(on root: SCNNode) {
        if root.childNode(withName: "htIKUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShirtDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShirtDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKUBase(on root: SCNNode) {
        if root.childNode(withName: "htIKUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShirtDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShirtDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
