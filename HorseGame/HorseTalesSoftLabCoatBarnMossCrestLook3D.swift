import SceneKit
import UIKit

/// Soft HT SoftLabCoatBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLabCoatBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFLBlooms(on: root)
        addGFLStems(on: root)
        addGFLLeaves(on: root)
        addGFLBees(on: root)
        addGFLDew(on: root)
        addGFLGrass(on: root)
        addGFLButterfly(on: root)
        addGFLStone(on: root)
        addGFLSoil(on: root)
        addGFLCloth(on: root)
        addGFLBase(on: root)
        addGFLShadow(on: root)
        polishSoftLabCoatBarnMossCrestMaterials(on: root)
    }

    private static func addGFLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLabCoatBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFLStems(on root: SCNNode) {
        if root.childNode(withName: "htGFLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLabCoatBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLabCoatBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFLBees(on root: SCNNode) {
        if root.childNode(withName: "htGFLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLabCoatBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFLDew(on root: SCNNode) {
        if root.childNode(withName: "htGFLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLabCoatBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLabCoatBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLabCoatBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFLStone(on root: SCNNode) {
        if root.childNode(withName: "htGFLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLabCoatBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLabCoatBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLabCoatBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFLBase(on root: SCNNode) {
        if root.childNode(withName: "htGFLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLabCoatBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLabCoatBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLabCoatBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
