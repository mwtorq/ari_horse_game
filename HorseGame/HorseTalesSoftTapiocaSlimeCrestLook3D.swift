import SceneKit
import UIKit

/// Soft HT SoftTapiocaSlimeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTapiocaSlimeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQpwBlooms(on: root)
        addQpwStems(on: root)
        addQpwLeaves(on: root)
        addQpwBees(on: root)
        addQpwDew(on: root)
        addQpwGrass(on: root)
        addQpwButterfly(on: root)
        addQpwStone(on: root)
        addQpwSoil(on: root)
        addQpwCloth(on: root)
        addQpwBase(on: root)
        addQpwShadow(on: root)
        polishSoftTapiocaSlimeCrestMaterials(on: root)
    }

    private static func addQpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTapiocaSlimeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQpwStems(on root: SCNNode) {
        if root.childNode(withName: "htQpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTapiocaSlimeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTapiocaSlimeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQpwBees(on root: SCNNode) {
        if root.childNode(withName: "htQpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTapiocaSlimeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQpwDew(on root: SCNNode) {
        if root.childNode(withName: "htQpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTapiocaSlimeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htQpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTapiocaSlimeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTapiocaSlimeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQpwStone(on root: SCNNode) {
        if root.childNode(withName: "htQpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTapiocaSlimeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htQpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTapiocaSlimeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htQpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTapiocaSlimeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQpwBase(on root: SCNNode) {
        if root.childNode(withName: "htQpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTapiocaSlimeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htQpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQpwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTapiocaSlimeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTapiocaSlimeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
