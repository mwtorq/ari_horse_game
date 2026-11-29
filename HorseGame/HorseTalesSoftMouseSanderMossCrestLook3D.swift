import SceneKit
import UIKit

/// Soft HT SoftMouseSanderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMouseSanderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJDBlooms(on: root)
        addDJDStems(on: root)
        addDJDLeaves(on: root)
        addDJDBees(on: root)
        addDJDDew(on: root)
        addDJDGrass(on: root)
        addDJDButterfly(on: root)
        addDJDStone(on: root)
        addDJDSoil(on: root)
        addDJDCloth(on: root)
        addDJDBase(on: root)
        addDJDShadow(on: root)
        polishSoftMouseSanderMossCrestMaterials(on: root)
    }

    private static func addDJDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJDBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMouseSanderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJDStems(on root: SCNNode) {
        if root.childNode(withName: "htDJDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJDStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMouseSanderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJDLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMouseSanderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJDBees(on root: SCNNode) {
        if root.childNode(withName: "htDJDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJDBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMouseSanderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJDDew(on root: SCNNode) {
        if root.childNode(withName: "htDJDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJDDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMouseSanderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJDGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMouseSanderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJDButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMouseSanderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJDStone(on root: SCNNode) {
        if root.childNode(withName: "htDJDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJDStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMouseSanderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJDSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMouseSanderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJDCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMouseSanderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJDBase(on root: SCNNode) {
        if root.childNode(withName: "htDJDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJDBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMouseSanderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJDShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMouseSanderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMouseSanderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
