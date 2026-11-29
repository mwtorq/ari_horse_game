import SceneKit
import UIKit

/// Soft HT SoftCrossTieWrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieWrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDPBlooms(on: root)
        addHDPStems(on: root)
        addHDPLeaves(on: root)
        addHDPBees(on: root)
        addHDPDew(on: root)
        addHDPGrass(on: root)
        addHDPButterfly(on: root)
        addHDPStone(on: root)
        addHDPSoil(on: root)
        addHDPCloth(on: root)
        addHDPBase(on: root)
        addHDPShadow(on: root)
        polishSoftCrossTieWrapMossCrestMaterials(on: root)
    }

    private static func addHDPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieWrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDPStems(on root: SCNNode) {
        if root.childNode(withName: "htHDPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieWrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieWrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDPBees(on root: SCNNode) {
        if root.childNode(withName: "htHDPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieWrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDPDew(on root: SCNNode) {
        if root.childNode(withName: "htHDPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieWrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieWrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieWrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDPStone(on root: SCNNode) {
        if root.childNode(withName: "htHDPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieWrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossTieWrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossTieWrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDPBase(on root: SCNNode) {
        if root.childNode(withName: "htHDPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossTieWrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossTieWrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieWrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
