import SceneKit
import UIKit

/// Soft HT SoftCrossAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMXBlooms(on: root)
        addEMXStems(on: root)
        addEMXLeaves(on: root)
        addEMXBees(on: root)
        addEMXDew(on: root)
        addEMXGrass(on: root)
        addEMXButterfly(on: root)
        addEMXStone(on: root)
        addEMXSoil(on: root)
        addEMXCloth(on: root)
        addEMXBase(on: root)
        addEMXShadow(on: root)
        polishSoftCrossAirMossCrestMaterials(on: root)
    }

    private static func addEMXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMXStems(on root: SCNNode) {
        if root.childNode(withName: "htEMXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMXBees(on root: SCNNode) {
        if root.childNode(withName: "htEMXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMXDew(on root: SCNNode) {
        if root.childNode(withName: "htEMXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMXStone(on root: SCNNode) {
        if root.childNode(withName: "htEMXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMXBase(on root: SCNNode) {
        if root.childNode(withName: "htEMXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
