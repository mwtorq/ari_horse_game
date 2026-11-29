import SceneKit
import UIKit

/// Soft HT SoftBarometerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarometerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBPBlooms(on: root)
        addEBPStems(on: root)
        addEBPLeaves(on: root)
        addEBPBees(on: root)
        addEBPDew(on: root)
        addEBPGrass(on: root)
        addEBPButterfly(on: root)
        addEBPStone(on: root)
        addEBPSoil(on: root)
        addEBPCloth(on: root)
        addEBPBase(on: root)
        addEBPShadow(on: root)
        polishSoftBarometerMossCrestMaterials(on: root)
    }

    private static func addEBPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarometerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBPStems(on root: SCNNode) {
        if root.childNode(withName: "htEBPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarometerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarometerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBPBees(on root: SCNNode) {
        if root.childNode(withName: "htEBPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarometerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBPDew(on root: SCNNode) {
        if root.childNode(withName: "htEBPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarometerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarometerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarometerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBPStone(on root: SCNNode) {
        if root.childNode(withName: "htEBPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarometerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarometerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarometerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBPBase(on root: SCNNode) {
        if root.childNode(withName: "htEBPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarometerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarometerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarometerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
