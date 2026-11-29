import SceneKit
import UIKit

/// Soft HT SoftSandingDrumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandingDrumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJIBlooms(on: root)
        addDJIStems(on: root)
        addDJILeaves(on: root)
        addDJIBees(on: root)
        addDJIDew(on: root)
        addDJIGrass(on: root)
        addDJIButterfly(on: root)
        addDJIStone(on: root)
        addDJISoil(on: root)
        addDJICloth(on: root)
        addDJIBase(on: root)
        addDJIShadow(on: root)
        polishSoftSandingDrumMossCrestMaterials(on: root)
    }

    private static func addDJIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandingDrumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJIStems(on root: SCNNode) {
        if root.childNode(withName: "htDJIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandingDrumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandingDrumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJIBees(on root: SCNNode) {
        if root.childNode(withName: "htDJIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandingDrumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJIDew(on root: SCNNode) {
        if root.childNode(withName: "htDJIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandingDrumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandingDrumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandingDrumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJIStone(on root: SCNNode) {
        if root.childNode(withName: "htDJIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandingDrumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJISoil(on root: SCNNode) {
        if root.childNode(withName: "htDJISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandingDrumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJICloth(on root: SCNNode) {
        if root.childNode(withName: "htDJICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandingDrumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJIBase(on root: SCNNode) {
        if root.childNode(withName: "htDJIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandingDrumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandingDrumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandingDrumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
