import SceneKit
import UIKit

/// Soft HT SoftOilCruetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOilCruetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUMBlooms(on: root)
        addDUMStems(on: root)
        addDUMLeaves(on: root)
        addDUMBees(on: root)
        addDUMDew(on: root)
        addDUMGrass(on: root)
        addDUMButterfly(on: root)
        addDUMStone(on: root)
        addDUMSoil(on: root)
        addDUMCloth(on: root)
        addDUMBase(on: root)
        addDUMShadow(on: root)
        polishSoftOilCruetMossCrestMaterials(on: root)
    }

    private static func addDUMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOilCruetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUMStems(on root: SCNNode) {
        if root.childNode(withName: "htDUMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOilCruetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOilCruetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUMBees(on root: SCNNode) {
        if root.childNode(withName: "htDUMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOilCruetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUMDew(on root: SCNNode) {
        if root.childNode(withName: "htDUMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOilCruetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOilCruetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOilCruetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUMStone(on root: SCNNode) {
        if root.childNode(withName: "htDUMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOilCruetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOilCruetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOilCruetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUMBase(on root: SCNNode) {
        if root.childNode(withName: "htDUMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOilCruetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOilCruetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOilCruetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
