import SceneKit
import UIKit

/// Soft HT SoftClinchBlockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClinchBlockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDDBlooms(on: root)
        addCDDStems(on: root)
        addCDDLeaves(on: root)
        addCDDBees(on: root)
        addCDDDew(on: root)
        addCDDGrass(on: root)
        addCDDButterfly(on: root)
        addCDDStone(on: root)
        addCDDSoil(on: root)
        addCDDCloth(on: root)
        addCDDBase(on: root)
        addCDDShadow(on: root)
        polishSoftClinchBlockMossCrestMaterials(on: root)
    }

    private static func addCDDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDDBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softClinchBlockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDDStems(on root: SCNNode) {
        if root.childNode(withName: "htCDDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDDStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softClinchBlockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDDLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softClinchBlockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDDBees(on root: SCNNode) {
        if root.childNode(withName: "htCDDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDDBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softClinchBlockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDDDew(on root: SCNNode) {
        if root.childNode(withName: "htCDDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDDDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softClinchBlockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDDGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softClinchBlockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDDButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softClinchBlockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDDStone(on root: SCNNode) {
        if root.childNode(withName: "htCDDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDDStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softClinchBlockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDDSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClinchBlockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDDCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClinchBlockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDDBase(on root: SCNNode) {
        if root.childNode(withName: "htCDDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDDBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClinchBlockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDDShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClinchBlockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClinchBlockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
