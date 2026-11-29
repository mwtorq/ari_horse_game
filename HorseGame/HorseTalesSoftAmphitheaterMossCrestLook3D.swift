import SceneKit
import UIKit

/// Soft HT SoftAmphitheaterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAmphitheaterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSyeBlooms(on: root)
        addSyeStems(on: root)
        addSyeLeaves(on: root)
        addSyeBees(on: root)
        addSyeDew(on: root)
        addSyeGrass(on: root)
        addSyeButterfly(on: root)
        addSyeStone(on: root)
        addSyeSoil(on: root)
        addSyeCloth(on: root)
        addSyeBase(on: root)
        addSyeShadow(on: root)
        polishSoftAmphitheaterMossCrestMaterials(on: root)
    }

    private static func addSyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyeBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAmphitheaterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSyeStems(on root: SCNNode) {
        if root.childNode(withName: "htSyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyeStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAmphitheaterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyeLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAmphitheaterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSyeBees(on root: SCNNode) {
        if root.childNode(withName: "htSyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyeBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAmphitheaterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSyeDew(on root: SCNNode) {
        if root.childNode(withName: "htSyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyeDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAmphitheaterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htSyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyeGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAmphitheaterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyeButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAmphitheaterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSyeStone(on root: SCNNode) {
        if root.childNode(withName: "htSyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyeStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAmphitheaterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htSyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyeSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAmphitheaterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htSyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyeCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAmphitheaterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSyeBase(on root: SCNNode) {
        if root.childNode(withName: "htSyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyeBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAmphitheaterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htSyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyeShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAmphitheaterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAmphitheaterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
