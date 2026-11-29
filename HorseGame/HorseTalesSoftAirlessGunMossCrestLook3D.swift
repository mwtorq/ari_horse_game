import SceneKit
import UIKit

/// Soft HT SoftAirlessGunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAirlessGunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHWBlooms(on: root)
        addDHWStems(on: root)
        addDHWLeaves(on: root)
        addDHWBees(on: root)
        addDHWDew(on: root)
        addDHWGrass(on: root)
        addDHWButterfly(on: root)
        addDHWStone(on: root)
        addDHWSoil(on: root)
        addDHWCloth(on: root)
        addDHWBase(on: root)
        addDHWShadow(on: root)
        polishSoftAirlessGunMossCrestMaterials(on: root)
    }

    private static func addDHWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAirlessGunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHWStems(on root: SCNNode) {
        if root.childNode(withName: "htDHWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAirlessGunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAirlessGunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHWBees(on root: SCNNode) {
        if root.childNode(withName: "htDHWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAirlessGunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHWDew(on root: SCNNode) {
        if root.childNode(withName: "htDHWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAirlessGunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAirlessGunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAirlessGunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHWStone(on root: SCNNode) {
        if root.childNode(withName: "htDHWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAirlessGunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAirlessGunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAirlessGunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHWBase(on root: SCNNode) {
        if root.childNode(withName: "htDHWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAirlessGunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAirlessGunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAirlessGunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
