import SceneKit
import UIKit

/// Soft HT SoftHelmetFoamBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetFoamBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDLBlooms(on: root)
        addIDLStems(on: root)
        addIDLLeaves(on: root)
        addIDLBees(on: root)
        addIDLDew(on: root)
        addIDLGrass(on: root)
        addIDLButterfly(on: root)
        addIDLStone(on: root)
        addIDLSoil(on: root)
        addIDLCloth(on: root)
        addIDLBase(on: root)
        addIDLShadow(on: root)
        polishSoftHelmetFoamBarnMossCrestMaterials(on: root)
    }

    private static func addIDLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetFoamBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDLStems(on root: SCNNode) {
        if root.childNode(withName: "htIDLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetFoamBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetFoamBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDLBees(on root: SCNNode) {
        if root.childNode(withName: "htIDLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetFoamBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDLDew(on root: SCNNode) {
        if root.childNode(withName: "htIDLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetFoamBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDLGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetFoamBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetFoamBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDLStone(on root: SCNNode) {
        if root.childNode(withName: "htIDLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetFoamBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDLSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHelmetFoamBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDLCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHelmetFoamBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDLBase(on root: SCNNode) {
        if root.childNode(withName: "htIDLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHelmetFoamBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDLShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHelmetFoamBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetFoamBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
