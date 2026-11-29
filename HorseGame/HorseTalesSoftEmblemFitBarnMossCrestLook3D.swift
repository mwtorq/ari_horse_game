import SceneKit
import UIKit

/// Soft HT SoftEmblemFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUCBlooms(on: root)
        addJUCStems(on: root)
        addJUCLeaves(on: root)
        addJUCBees(on: root)
        addJUCDew(on: root)
        addJUCGrass(on: root)
        addJUCButterfly(on: root)
        addJUCStone(on: root)
        addJUCSoil(on: root)
        addJUCCloth(on: root)
        addJUCBase(on: root)
        addJUCShadow(on: root)
        polishSoftEmblemFitBarnMossCrestMaterials(on: root)
    }

    private static func addJUCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUCStems(on root: SCNNode) {
        if root.childNode(withName: "htJUCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUCBees(on root: SCNNode) {
        if root.childNode(withName: "htJUCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUCDew(on root: SCNNode) {
        if root.childNode(withName: "htJUCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUCStone(on root: SCNNode) {
        if root.childNode(withName: "htJUCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEmblemFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEmblemFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUCBase(on root: SCNNode) {
        if root.childNode(withName: "htJUCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEmblemFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEmblemFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
