import SceneKit
import UIKit

/// Soft HT SoftLupineSpireMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLupineSpireMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWniBlooms(on: root)
        addWniStems(on: root)
        addWniLeaves(on: root)
        addWniBees(on: root)
        addWniDew(on: root)
        addWniGrass(on: root)
        addWniButterfly(on: root)
        addWniStone(on: root)
        addWniSoil(on: root)
        addWniCloth(on: root)
        addWniBase(on: root)
        addWniShadow(on: root)
        polishSoftLupineSpireMossCrestMaterials(on: root)
    }

    private static func addWniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWniBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLupineSpireMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWniStems(on root: SCNNode) {
        if root.childNode(withName: "htWniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWniStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLupineSpireMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWniLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLupineSpireMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWniBees(on root: SCNNode) {
        if root.childNode(withName: "htWniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWniBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLupineSpireMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWniDew(on root: SCNNode) {
        if root.childNode(withName: "htWniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWniDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLupineSpireMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWniGrass(on root: SCNNode) {
        if root.childNode(withName: "htWniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWniGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLupineSpireMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWniButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLupineSpireMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWniStone(on root: SCNNode) {
        if root.childNode(withName: "htWniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWniStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLupineSpireMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWniSoil(on root: SCNNode) {
        if root.childNode(withName: "htWniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWniSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLupineSpireMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWniCloth(on root: SCNNode) {
        if root.childNode(withName: "htWniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWniCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLupineSpireMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWniBase(on root: SCNNode) {
        if root.childNode(withName: "htWniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWniBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLupineSpireMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWniShadow(on root: SCNNode) {
        if root.childNode(withName: "htWniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWniShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLupineSpireMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLupineSpireMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
