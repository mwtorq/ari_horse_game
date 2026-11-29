import SceneKit
import UIKit

/// Soft HT SoftBobbinGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDPBlooms(on: root)
        addKDPStems(on: root)
        addKDPLeaves(on: root)
        addKDPBees(on: root)
        addKDPDew(on: root)
        addKDPGrass(on: root)
        addKDPButterfly(on: root)
        addKDPStone(on: root)
        addKDPSoil(on: root)
        addKDPCloth(on: root)
        addKDPBase(on: root)
        addKDPShadow(on: root)
        polishSoftBobbinGreenBarnMossCrestMaterials(on: root)
    }

    private static func addKDPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDPStems(on root: SCNNode) {
        if root.childNode(withName: "htKDPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDPBees(on root: SCNNode) {
        if root.childNode(withName: "htKDPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDPDew(on root: SCNNode) {
        if root.childNode(withName: "htKDPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDPStone(on root: SCNNode) {
        if root.childNode(withName: "htKDPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBobbinGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBobbinGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDPBase(on root: SCNNode) {
        if root.childNode(withName: "htKDPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBobbinGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBobbinGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
