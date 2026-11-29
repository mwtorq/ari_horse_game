import SceneKit
import UIKit

/// Soft HT SoftLimaPodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLimaPodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADDBlooms(on: root)
        addADDStems(on: root)
        addADDLeaves(on: root)
        addADDBees(on: root)
        addADDDew(on: root)
        addADDGrass(on: root)
        addADDButterfly(on: root)
        addADDStone(on: root)
        addADDSoil(on: root)
        addADDCloth(on: root)
        addADDBase(on: root)
        addADDShadow(on: root)
        polishSoftLimaPodMossCrestMaterials(on: root)
    }

    private static func addADDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADDBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLimaPodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADDStems(on root: SCNNode) {
        if root.childNode(withName: "htADDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADDStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLimaPodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADDLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLimaPodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADDBees(on root: SCNNode) {
        if root.childNode(withName: "htADDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADDBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLimaPodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADDDew(on root: SCNNode) {
        if root.childNode(withName: "htADDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADDDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLimaPodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADDGrass(on root: SCNNode) {
        if root.childNode(withName: "htADDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADDGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLimaPodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADDButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLimaPodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADDStone(on root: SCNNode) {
        if root.childNode(withName: "htADDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADDStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLimaPodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADDSoil(on root: SCNNode) {
        if root.childNode(withName: "htADDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADDSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLimaPodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADDCloth(on root: SCNNode) {
        if root.childNode(withName: "htADDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADDCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLimaPodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADDBase(on root: SCNNode) {
        if root.childNode(withName: "htADDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADDBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLimaPodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADDShadow(on root: SCNNode) {
        if root.childNode(withName: "htADDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADDShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLimaPodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLimaPodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
