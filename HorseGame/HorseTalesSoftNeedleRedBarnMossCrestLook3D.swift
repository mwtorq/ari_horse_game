import SceneKit
import UIKit

/// Soft HT SoftNeedleRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCIBlooms(on: root)
        addKCIStems(on: root)
        addKCILeaves(on: root)
        addKCIBees(on: root)
        addKCIDew(on: root)
        addKCIGrass(on: root)
        addKCIButterfly(on: root)
        addKCIStone(on: root)
        addKCISoil(on: root)
        addKCICloth(on: root)
        addKCIBase(on: root)
        addKCIShadow(on: root)
        polishSoftNeedleRedBarnMossCrestMaterials(on: root)
    }

    private static func addKCIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCIStems(on root: SCNNode) {
        if root.childNode(withName: "htKCIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCIBees(on root: SCNNode) {
        if root.childNode(withName: "htKCIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCIDew(on root: SCNNode) {
        if root.childNode(withName: "htKCIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCIStone(on root: SCNNode) {
        if root.childNode(withName: "htKCIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCISoil(on root: SCNNode) {
        if root.childNode(withName: "htKCISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNeedleRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCICloth(on root: SCNNode) {
        if root.childNode(withName: "htKCICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNeedleRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCIBase(on root: SCNNode) {
        if root.childNode(withName: "htKCIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNeedleRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNeedleRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
