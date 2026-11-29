import SceneKit
import UIKit

/// Soft HT SoftPowerCutOutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPowerCutOutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESPBlooms(on: root)
        addESPStems(on: root)
        addESPLeaves(on: root)
        addESPBees(on: root)
        addESPDew(on: root)
        addESPGrass(on: root)
        addESPButterfly(on: root)
        addESPStone(on: root)
        addESPSoil(on: root)
        addESPCloth(on: root)
        addESPBase(on: root)
        addESPShadow(on: root)
        polishSoftPowerCutOutMossCrestMaterials(on: root)
    }

    private static func addESPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPowerCutOutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESPStems(on root: SCNNode) {
        if root.childNode(withName: "htESPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPowerCutOutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPowerCutOutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESPBees(on root: SCNNode) {
        if root.childNode(withName: "htESPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPowerCutOutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESPDew(on root: SCNNode) {
        if root.childNode(withName: "htESPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPowerCutOutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESPGrass(on root: SCNNode) {
        if root.childNode(withName: "htESPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPowerCutOutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPowerCutOutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESPStone(on root: SCNNode) {
        if root.childNode(withName: "htESPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPowerCutOutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESPSoil(on root: SCNNode) {
        if root.childNode(withName: "htESPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPowerCutOutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESPCloth(on root: SCNNode) {
        if root.childNode(withName: "htESPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPowerCutOutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESPBase(on root: SCNNode) {
        if root.childNode(withName: "htESPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPowerCutOutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESPShadow(on root: SCNNode) {
        if root.childNode(withName: "htESPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPowerCutOutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPowerCutOutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
