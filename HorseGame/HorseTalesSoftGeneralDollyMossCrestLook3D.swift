import SceneKit
import UIKit

/// Soft HT SoftGeneralDollyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGeneralDollyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUMBlooms(on: root)
        addEUMStems(on: root)
        addEUMLeaves(on: root)
        addEUMBees(on: root)
        addEUMDew(on: root)
        addEUMGrass(on: root)
        addEUMButterfly(on: root)
        addEUMStone(on: root)
        addEUMSoil(on: root)
        addEUMCloth(on: root)
        addEUMBase(on: root)
        addEUMShadow(on: root)
        polishSoftGeneralDollyMossCrestMaterials(on: root)
    }

    private static func addEUMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGeneralDollyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUMStems(on root: SCNNode) {
        if root.childNode(withName: "htEUMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGeneralDollyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGeneralDollyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUMBees(on root: SCNNode) {
        if root.childNode(withName: "htEUMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGeneralDollyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUMDew(on root: SCNNode) {
        if root.childNode(withName: "htEUMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGeneralDollyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGeneralDollyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGeneralDollyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUMStone(on root: SCNNode) {
        if root.childNode(withName: "htEUMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGeneralDollyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGeneralDollyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGeneralDollyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUMBase(on root: SCNNode) {
        if root.childNode(withName: "htEUMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGeneralDollyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGeneralDollyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGeneralDollyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
