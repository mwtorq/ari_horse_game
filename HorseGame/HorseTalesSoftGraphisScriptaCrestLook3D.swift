import SceneKit
import UIKit

/// Soft HT SoftGraphisScriptaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGraphisScriptaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJmiBlooms(on: root)
        addJmiStems(on: root)
        addJmiLeaves(on: root)
        addJmiBees(on: root)
        addJmiDew(on: root)
        addJmiGrass(on: root)
        addJmiButterfly(on: root)
        addJmiStone(on: root)
        addJmiSoil(on: root)
        addJmiCloth(on: root)
        addJmiBase(on: root)
        addJmiShadow(on: root)
        polishSoftGraphisScriptaCrestMaterials(on: root)
    }

    private static func addJmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGraphisScriptaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmiStems(on root: SCNNode) {
        if root.childNode(withName: "htJmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGraphisScriptaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGraphisScriptaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJmiBees(on root: SCNNode) {
        if root.childNode(withName: "htJmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGraphisScriptaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmiDew(on root: SCNNode) {
        if root.childNode(withName: "htJmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGraphisScriptaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htJmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGraphisScriptaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGraphisScriptaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmiStone(on root: SCNNode) {
        if root.childNode(withName: "htJmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGraphisScriptaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htJmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGraphisScriptaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htJmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGraphisScriptaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmiBase(on root: SCNNode) {
        if root.childNode(withName: "htJmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGraphisScriptaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htJmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGraphisScriptaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGraphisScriptaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
