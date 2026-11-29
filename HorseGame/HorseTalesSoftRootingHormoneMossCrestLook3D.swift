import SceneKit
import UIKit

/// Soft HT SoftRootingHormoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRootingHormoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPLBlooms(on: root)
        addDPLStems(on: root)
        addDPLLeaves(on: root)
        addDPLBees(on: root)
        addDPLDew(on: root)
        addDPLGrass(on: root)
        addDPLButterfly(on: root)
        addDPLStone(on: root)
        addDPLSoil(on: root)
        addDPLCloth(on: root)
        addDPLBase(on: root)
        addDPLShadow(on: root)
        polishSoftRootingHormoneMossCrestMaterials(on: root)
    }

    private static func addDPLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRootingHormoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPLStems(on root: SCNNode) {
        if root.childNode(withName: "htDPLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRootingHormoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRootingHormoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPLBees(on root: SCNNode) {
        if root.childNode(withName: "htDPLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRootingHormoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPLDew(on root: SCNNode) {
        if root.childNode(withName: "htDPLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRootingHormoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRootingHormoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRootingHormoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPLStone(on root: SCNNode) {
        if root.childNode(withName: "htDPLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRootingHormoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRootingHormoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRootingHormoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPLBase(on root: SCNNode) {
        if root.childNode(withName: "htDPLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRootingHormoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRootingHormoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRootingHormoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
