import SceneKit
import UIKit

/// Soft HT SoftPurpleMartinHouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPurpleMartinHouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSCBlooms(on: root)
        addDSCStems(on: root)
        addDSCLeaves(on: root)
        addDSCBees(on: root)
        addDSCDew(on: root)
        addDSCGrass(on: root)
        addDSCButterfly(on: root)
        addDSCStone(on: root)
        addDSCSoil(on: root)
        addDSCCloth(on: root)
        addDSCBase(on: root)
        addDSCShadow(on: root)
        polishSoftPurpleMartinHouseMossCrestMaterials(on: root)
    }

    private static func addDSCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPurpleMartinHouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSCStems(on root: SCNNode) {
        if root.childNode(withName: "htDSCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPurpleMartinHouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPurpleMartinHouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSCBees(on root: SCNNode) {
        if root.childNode(withName: "htDSCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPurpleMartinHouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSCDew(on root: SCNNode) {
        if root.childNode(withName: "htDSCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPurpleMartinHouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPurpleMartinHouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPurpleMartinHouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSCStone(on root: SCNNode) {
        if root.childNode(withName: "htDSCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPurpleMartinHouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPurpleMartinHouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPurpleMartinHouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSCBase(on root: SCNNode) {
        if root.childNode(withName: "htDSCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPurpleMartinHouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPurpleMartinHouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPurpleMartinHouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
