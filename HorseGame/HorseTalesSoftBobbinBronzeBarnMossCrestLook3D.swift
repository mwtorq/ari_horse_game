import SceneKit
import UIKit

/// Soft HT SoftBobbinBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDMBlooms(on: root)
        addKDMStems(on: root)
        addKDMLeaves(on: root)
        addKDMBees(on: root)
        addKDMDew(on: root)
        addKDMGrass(on: root)
        addKDMButterfly(on: root)
        addKDMStone(on: root)
        addKDMSoil(on: root)
        addKDMCloth(on: root)
        addKDMBase(on: root)
        addKDMShadow(on: root)
        polishSoftBobbinBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addKDMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDMStems(on root: SCNNode) {
        if root.childNode(withName: "htKDMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDMBees(on root: SCNNode) {
        if root.childNode(withName: "htKDMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDMDew(on root: SCNNode) {
        if root.childNode(withName: "htKDMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDMGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDMStone(on root: SCNNode) {
        if root.childNode(withName: "htKDMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDMSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBobbinBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDMCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBobbinBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDMBase(on root: SCNNode) {
        if root.childNode(withName: "htKDMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBobbinBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDMShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBobbinBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
