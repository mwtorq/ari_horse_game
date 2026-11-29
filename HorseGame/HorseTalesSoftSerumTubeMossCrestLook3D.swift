import SceneKit
import UIKit

/// Soft HT SoftSerumTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSerumTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLDBlooms(on: root)
        addCLDStems(on: root)
        addCLDLeaves(on: root)
        addCLDBees(on: root)
        addCLDDew(on: root)
        addCLDGrass(on: root)
        addCLDButterfly(on: root)
        addCLDStone(on: root)
        addCLDSoil(on: root)
        addCLDCloth(on: root)
        addCLDBase(on: root)
        addCLDShadow(on: root)
        polishSoftSerumTubeMossCrestMaterials(on: root)
    }

    private static func addCLDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLDBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSerumTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLDStems(on root: SCNNode) {
        if root.childNode(withName: "htCLDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLDStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSerumTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLDLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSerumTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLDBees(on root: SCNNode) {
        if root.childNode(withName: "htCLDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLDBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSerumTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLDDew(on root: SCNNode) {
        if root.childNode(withName: "htCLDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLDDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSerumTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLDGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSerumTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLDButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSerumTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLDStone(on root: SCNNode) {
        if root.childNode(withName: "htCLDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLDStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSerumTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLDSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSerumTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLDCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSerumTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLDBase(on root: SCNNode) {
        if root.childNode(withName: "htCLDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLDBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSerumTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLDShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSerumTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSerumTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
