import SceneKit
import UIKit

/// Soft HT SoftEmblemCrestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemCrestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUMBlooms(on: root)
        addJUMStems(on: root)
        addJUMLeaves(on: root)
        addJUMBees(on: root)
        addJUMDew(on: root)
        addJUMGrass(on: root)
        addJUMButterfly(on: root)
        addJUMStone(on: root)
        addJUMSoil(on: root)
        addJUMCloth(on: root)
        addJUMBase(on: root)
        addJUMShadow(on: root)
        polishSoftEmblemCrestMossCrestMaterials(on: root)
    }

    private static func addJUMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemCrestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUMStems(on root: SCNNode) {
        if root.childNode(withName: "htJUMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemCrestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemCrestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUMBees(on root: SCNNode) {
        if root.childNode(withName: "htJUMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemCrestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUMDew(on root: SCNNode) {
        if root.childNode(withName: "htJUMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemCrestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemCrestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemCrestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUMStone(on root: SCNNode) {
        if root.childNode(withName: "htJUMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemCrestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEmblemCrestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEmblemCrestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUMBase(on root: SCNNode) {
        if root.childNode(withName: "htJUMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEmblemCrestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEmblemCrestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemCrestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
