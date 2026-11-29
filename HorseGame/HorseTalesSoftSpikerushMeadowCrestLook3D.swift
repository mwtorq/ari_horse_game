import SceneKit
import UIKit

/// Soft HT SoftSpikerushMeadowCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpikerushMeadowCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSpkBlooms(on: root)
        addSpkStems(on: root)
        addSpkLeaves(on: root)
        addSpkBees(on: root)
        addSpkDew(on: root)
        addSpkGrass(on: root)
        addSpkButterfly(on: root)
        addSpkStone(on: root)
        addSpkSoil(on: root)
        addSpkCloth(on: root)
        addSpkBase(on: root)
        addSpkShadow(on: root)
        polishSoftSpikerushMeadowCrestMaterials(on: root)
    }

    private static func addSpkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpkBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpikerushMeadowCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpkStems(on root: SCNNode) {
        if root.childNode(withName: "htSpkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpkStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpikerushMeadowCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpkLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpikerushMeadowCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpkBees(on root: SCNNode) {
        if root.childNode(withName: "htSpkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpkBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpikerushMeadowCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpkDew(on root: SCNNode) {
        if root.childNode(withName: "htSpkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpkDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpikerushMeadowCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpkGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpkGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpikerushMeadowCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpkButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpikerushMeadowCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpkStone(on root: SCNNode) {
        if root.childNode(withName: "htSpkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpkStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpikerushMeadowCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpkSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpkSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpikerushMeadowCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpkCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpkCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpikerushMeadowCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpkBase(on root: SCNNode) {
        if root.childNode(withName: "htSpkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpkBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpikerushMeadowCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpkShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpkShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpikerushMeadowCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpikerushMeadowCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
