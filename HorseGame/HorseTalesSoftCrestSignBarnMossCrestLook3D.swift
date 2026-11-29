import SceneKit
import UIKit

/// Soft HT SoftCrestSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVLBlooms(on: root)
        addJVLStems(on: root)
        addJVLLeaves(on: root)
        addJVLBees(on: root)
        addJVLDew(on: root)
        addJVLGrass(on: root)
        addJVLButterfly(on: root)
        addJVLStone(on: root)
        addJVLSoil(on: root)
        addJVLCloth(on: root)
        addJVLBase(on: root)
        addJVLShadow(on: root)
        polishSoftCrestSignBarnMossCrestMaterials(on: root)
    }

    private static func addJVLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVLStems(on root: SCNNode) {
        if root.childNode(withName: "htJVLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVLBees(on root: SCNNode) {
        if root.childNode(withName: "htJVLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVLDew(on root: SCNNode) {
        if root.childNode(withName: "htJVLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVLStone(on root: SCNNode) {
        if root.childNode(withName: "htJVLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrestSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrestSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVLBase(on root: SCNNode) {
        if root.childNode(withName: "htJVLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrestSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrestSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
