import SceneKit
import UIKit

/// Soft HT SoftSafetyValveAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSafetyValveAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELZBlooms(on: root)
        addELZStems(on: root)
        addELZLeaves(on: root)
        addELZBees(on: root)
        addELZDew(on: root)
        addELZGrass(on: root)
        addELZButterfly(on: root)
        addELZStone(on: root)
        addELZSoil(on: root)
        addELZCloth(on: root)
        addELZBase(on: root)
        addELZShadow(on: root)
        polishSoftSafetyValveAirMossCrestMaterials(on: root)
    }

    private static func addELZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSafetyValveAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELZStems(on root: SCNNode) {
        if root.childNode(withName: "htELZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSafetyValveAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSafetyValveAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELZBees(on root: SCNNode) {
        if root.childNode(withName: "htELZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSafetyValveAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELZDew(on root: SCNNode) {
        if root.childNode(withName: "htELZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSafetyValveAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELZGrass(on root: SCNNode) {
        if root.childNode(withName: "htELZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSafetyValveAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSafetyValveAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELZStone(on root: SCNNode) {
        if root.childNode(withName: "htELZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSafetyValveAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELZSoil(on root: SCNNode) {
        if root.childNode(withName: "htELZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSafetyValveAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELZCloth(on root: SCNNode) {
        if root.childNode(withName: "htELZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSafetyValveAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELZBase(on root: SCNNode) {
        if root.childNode(withName: "htELZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSafetyValveAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELZShadow(on root: SCNNode) {
        if root.childNode(withName: "htELZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSafetyValveAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSafetyValveAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
