import SceneKit
import UIKit

/// Soft HT SoftWildSennaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildSennaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAYBlooms(on: root)
        addAAYStems(on: root)
        addAAYLeaves(on: root)
        addAAYBees(on: root)
        addAAYDew(on: root)
        addAAYGrass(on: root)
        addAAYButterfly(on: root)
        addAAYStone(on: root)
        addAAYSoil(on: root)
        addAAYCloth(on: root)
        addAAYBase(on: root)
        addAAYShadow(on: root)
        polishSoftWildSennaMossCrestMaterials(on: root)
    }

    private static func addAAYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildSennaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAYStems(on root: SCNNode) {
        if root.childNode(withName: "htAAYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildSennaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildSennaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAYBees(on root: SCNNode) {
        if root.childNode(withName: "htAAYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildSennaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAYDew(on root: SCNNode) {
        if root.childNode(withName: "htAAYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildSennaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildSennaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildSennaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAYStone(on root: SCNNode) {
        if root.childNode(withName: "htAAYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildSennaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAAYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildSennaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAAYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildSennaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAYBase(on root: SCNNode) {
        if root.childNode(withName: "htAAYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildSennaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildSennaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildSennaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
