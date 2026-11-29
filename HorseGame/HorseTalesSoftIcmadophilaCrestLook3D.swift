import SceneKit
import UIKit

/// Soft HT SoftIcmadophilaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIcmadophilaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCmiBlooms(on: root)
        addCmiStems(on: root)
        addCmiLeaves(on: root)
        addCmiBees(on: root)
        addCmiDew(on: root)
        addCmiGrass(on: root)
        addCmiButterfly(on: root)
        addCmiStone(on: root)
        addCmiSoil(on: root)
        addCmiCloth(on: root)
        addCmiBase(on: root)
        addCmiShadow(on: root)
        polishSoftIcmadophilaCrestMaterials(on: root)
    }

    private static func addCmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softIcmadophilaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmiStems(on root: SCNNode) {
        if root.childNode(withName: "htCmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softIcmadophilaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softIcmadophilaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmiBees(on root: SCNNode) {
        if root.childNode(withName: "htCmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softIcmadophilaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmiDew(on root: SCNNode) {
        if root.childNode(withName: "htCmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softIcmadophilaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softIcmadophilaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softIcmadophilaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmiStone(on root: SCNNode) {
        if root.childNode(withName: "htCmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softIcmadophilaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIcmadophilaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIcmadophilaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmiBase(on root: SCNNode) {
        if root.childNode(withName: "htCmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIcmadophilaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIcmadophilaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIcmadophilaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
