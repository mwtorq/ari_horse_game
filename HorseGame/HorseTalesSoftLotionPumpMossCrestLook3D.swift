import SceneKit
import UIKit

/// Soft HT SoftLotionPumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLotionPumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYSBlooms(on: root)
        addDYSStems(on: root)
        addDYSLeaves(on: root)
        addDYSBees(on: root)
        addDYSDew(on: root)
        addDYSGrass(on: root)
        addDYSButterfly(on: root)
        addDYSStone(on: root)
        addDYSSoil(on: root)
        addDYSCloth(on: root)
        addDYSBase(on: root)
        addDYSShadow(on: root)
        polishSoftLotionPumpMossCrestMaterials(on: root)
    }

    private static func addDYSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLotionPumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYSStems(on root: SCNNode) {
        if root.childNode(withName: "htDYSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLotionPumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLotionPumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYSBees(on root: SCNNode) {
        if root.childNode(withName: "htDYSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLotionPumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYSDew(on root: SCNNode) {
        if root.childNode(withName: "htDYSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLotionPumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLotionPumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLotionPumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYSStone(on root: SCNNode) {
        if root.childNode(withName: "htDYSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLotionPumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLotionPumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLotionPumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYSBase(on root: SCNNode) {
        if root.childNode(withName: "htDYSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLotionPumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLotionPumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLotionPumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
