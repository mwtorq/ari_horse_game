import SceneKit
import UIKit

/// Soft HT SoftCitrusPressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCitrusPressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXXBlooms(on: root)
        addDXXStems(on: root)
        addDXXLeaves(on: root)
        addDXXBees(on: root)
        addDXXDew(on: root)
        addDXXGrass(on: root)
        addDXXButterfly(on: root)
        addDXXStone(on: root)
        addDXXSoil(on: root)
        addDXXCloth(on: root)
        addDXXBase(on: root)
        addDXXShadow(on: root)
        polishSoftCitrusPressMossCrestMaterials(on: root)
    }

    private static func addDXXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCitrusPressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXXStems(on root: SCNNode) {
        if root.childNode(withName: "htDXXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCitrusPressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCitrusPressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXXBees(on root: SCNNode) {
        if root.childNode(withName: "htDXXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCitrusPressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXXDew(on root: SCNNode) {
        if root.childNode(withName: "htDXXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCitrusPressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCitrusPressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCitrusPressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXXStone(on root: SCNNode) {
        if root.childNode(withName: "htDXXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCitrusPressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCitrusPressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCitrusPressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXXBase(on root: SCNNode) {
        if root.childNode(withName: "htDXXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCitrusPressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCitrusPressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCitrusPressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
