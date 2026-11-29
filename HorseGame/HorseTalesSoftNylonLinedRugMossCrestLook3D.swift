import SceneKit
import UIKit

/// Soft HT SoftNylonLinedRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNylonLinedRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHPBlooms(on: root)
        addFHPStems(on: root)
        addFHPLeaves(on: root)
        addFHPBees(on: root)
        addFHPDew(on: root)
        addFHPGrass(on: root)
        addFHPButterfly(on: root)
        addFHPStone(on: root)
        addFHPSoil(on: root)
        addFHPCloth(on: root)
        addFHPBase(on: root)
        addFHPShadow(on: root)
        polishSoftNylonLinedRugMossCrestMaterials(on: root)
    }

    private static func addFHPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNylonLinedRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHPStems(on root: SCNNode) {
        if root.childNode(withName: "htFHPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNylonLinedRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNylonLinedRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHPBees(on root: SCNNode) {
        if root.childNode(withName: "htFHPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNylonLinedRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHPDew(on root: SCNNode) {
        if root.childNode(withName: "htFHPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNylonLinedRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNylonLinedRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNylonLinedRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHPStone(on root: SCNNode) {
        if root.childNode(withName: "htFHPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNylonLinedRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNylonLinedRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNylonLinedRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHPBase(on root: SCNNode) {
        if root.childNode(withName: "htFHPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNylonLinedRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNylonLinedRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNylonLinedRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
