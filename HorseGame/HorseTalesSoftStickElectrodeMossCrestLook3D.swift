import SceneKit
import UIKit

/// Soft HT SoftStickElectrodeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStickElectrodeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJDBlooms(on: root)
        addEJDStems(on: root)
        addEJDLeaves(on: root)
        addEJDBees(on: root)
        addEJDDew(on: root)
        addEJDGrass(on: root)
        addEJDButterfly(on: root)
        addEJDStone(on: root)
        addEJDSoil(on: root)
        addEJDCloth(on: root)
        addEJDBase(on: root)
        addEJDShadow(on: root)
        polishSoftStickElectrodeMossCrestMaterials(on: root)
    }

    private static func addEJDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStickElectrodeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJDStems(on root: SCNNode) {
        if root.childNode(withName: "htEJDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStickElectrodeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStickElectrodeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJDBees(on root: SCNNode) {
        if root.childNode(withName: "htEJDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStickElectrodeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJDDew(on root: SCNNode) {
        if root.childNode(withName: "htEJDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStickElectrodeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStickElectrodeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStickElectrodeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJDStone(on root: SCNNode) {
        if root.childNode(withName: "htEJDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStickElectrodeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStickElectrodeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStickElectrodeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJDBase(on root: SCNNode) {
        if root.childNode(withName: "htEJDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStickElectrodeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStickElectrodeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStickElectrodeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
