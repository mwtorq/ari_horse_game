import SceneKit
import UIKit

/// Soft HT SoftHelmetFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDCBlooms(on: root)
        addIDCStems(on: root)
        addIDCLeaves(on: root)
        addIDCBees(on: root)
        addIDCDew(on: root)
        addIDCGrass(on: root)
        addIDCButterfly(on: root)
        addIDCStone(on: root)
        addIDCSoil(on: root)
        addIDCCloth(on: root)
        addIDCBase(on: root)
        addIDCShadow(on: root)
        polishSoftHelmetFitBarnMossCrestMaterials(on: root)
    }

    private static func addIDCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDCStems(on root: SCNNode) {
        if root.childNode(withName: "htIDCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDCBees(on root: SCNNode) {
        if root.childNode(withName: "htIDCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDCDew(on root: SCNNode) {
        if root.childNode(withName: "htIDCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDCStone(on root: SCNNode) {
        if root.childNode(withName: "htIDCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDCBase(on root: SCNNode) {
        if root.childNode(withName: "htIDCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
