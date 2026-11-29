import SceneKit
import UIKit

/// Soft HT SoftChristmasFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChristmasFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCxaBlooms(on: root)
        addCxaStems(on: root)
        addCxaLeaves(on: root)
        addCxaBees(on: root)
        addCxaDew(on: root)
        addCxaGrass(on: root)
        addCxaButterfly(on: root)
        addCxaStone(on: root)
        addCxaSoil(on: root)
        addCxaCloth(on: root)
        addCxaBase(on: root)
        addCxaShadow(on: root)
        polishSoftChristmasFernCrestMaterials(on: root)
    }

    private static func addCxaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCxaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCxaBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softChristmasFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCxaStems(on root: SCNNode) {
        if root.childNode(withName: "htCxaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCxaStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softChristmasFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCxaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCxaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCxaLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softChristmasFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCxaBees(on root: SCNNode) {
        if root.childNode(withName: "htCxaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCxaBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softChristmasFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCxaDew(on root: SCNNode) {
        if root.childNode(withName: "htCxaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCxaDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softChristmasFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCxaGrass(on root: SCNNode) {
        if root.childNode(withName: "htCxaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCxaGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softChristmasFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCxaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCxaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCxaButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softChristmasFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCxaStone(on root: SCNNode) {
        if root.childNode(withName: "htCxaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCxaStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softChristmasFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCxaSoil(on root: SCNNode) {
        if root.childNode(withName: "htCxaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCxaSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChristmasFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCxaCloth(on root: SCNNode) {
        if root.childNode(withName: "htCxaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCxaCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChristmasFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCxaBase(on root: SCNNode) {
        if root.childNode(withName: "htCxaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCxaBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChristmasFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCxaShadow(on root: SCNNode) {
        if root.childNode(withName: "htCxaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCxaShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChristmasFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChristmasFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
