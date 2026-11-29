import SceneKit
import UIKit

/// Soft HT SoftCrossTieSoapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieSoapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDMBlooms(on: root)
        addHDMStems(on: root)
        addHDMLeaves(on: root)
        addHDMBees(on: root)
        addHDMDew(on: root)
        addHDMGrass(on: root)
        addHDMButterfly(on: root)
        addHDMStone(on: root)
        addHDMSoil(on: root)
        addHDMCloth(on: root)
        addHDMBase(on: root)
        addHDMShadow(on: root)
        polishSoftCrossTieSoapMossCrestMaterials(on: root)
    }

    private static func addHDMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieSoapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDMStems(on root: SCNNode) {
        if root.childNode(withName: "htHDMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieSoapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieSoapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDMBees(on root: SCNNode) {
        if root.childNode(withName: "htHDMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieSoapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDMDew(on root: SCNNode) {
        if root.childNode(withName: "htHDMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieSoapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieSoapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieSoapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDMStone(on root: SCNNode) {
        if root.childNode(withName: "htHDMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieSoapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrossTieSoapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrossTieSoapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDMBase(on root: SCNNode) {
        if root.childNode(withName: "htHDMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrossTieSoapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrossTieSoapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieSoapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
