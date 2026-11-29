import SceneKit
import UIKit

/// Soft HT SoftPressureSwitchAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPressureSwitchAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMABlooms(on: root)
        addEMAStems(on: root)
        addEMALeaves(on: root)
        addEMABees(on: root)
        addEMADew(on: root)
        addEMAGrass(on: root)
        addEMAButterfly(on: root)
        addEMAStone(on: root)
        addEMASoil(on: root)
        addEMACloth(on: root)
        addEMABase(on: root)
        addEMAShadow(on: root)
        polishSoftPressureSwitchAirMossCrestMaterials(on: root)
    }

    private static func addEMABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPressureSwitchAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMAStems(on root: SCNNode) {
        if root.childNode(withName: "htEMAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPressureSwitchAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPressureSwitchAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMABees(on root: SCNNode) {
        if root.childNode(withName: "htEMABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPressureSwitchAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMADew(on root: SCNNode) {
        if root.childNode(withName: "htEMADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPressureSwitchAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPressureSwitchAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPressureSwitchAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMAStone(on root: SCNNode) {
        if root.childNode(withName: "htEMAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPressureSwitchAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMASoil(on root: SCNNode) {
        if root.childNode(withName: "htEMASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPressureSwitchAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMACloth(on root: SCNNode) {
        if root.childNode(withName: "htEMACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPressureSwitchAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMABase(on root: SCNNode) {
        if root.childNode(withName: "htEMABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPressureSwitchAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPressureSwitchAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPressureSwitchAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
