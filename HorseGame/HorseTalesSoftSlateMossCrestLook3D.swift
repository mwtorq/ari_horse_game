import SceneKit
import UIKit

/// Soft HT SoftSlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHovBlooms(on: root)
        addHovStems(on: root)
        addHovLeaves(on: root)
        addHovBees(on: root)
        addHovDew(on: root)
        addHovGrass(on: root)
        addHovButterfly(on: root)
        addHovStone(on: root)
        addHovSoil(on: root)
        addHovCloth(on: root)
        addHovBase(on: root)
        addHovShadow(on: root)
        polishSoftSlateMossCrestMaterials(on: root)
    }

    private static func addHovBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHovBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHovBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHovStems(on root: SCNNode) {
        if root.childNode(withName: "htHovStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHovStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHovLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHovLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHovLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHovBees(on root: SCNNode) {
        if root.childNode(withName: "htHovBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHovBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHovDew(on root: SCNNode) {
        if root.childNode(withName: "htHovDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHovDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHovGrass(on root: SCNNode) {
        if root.childNode(withName: "htHovGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHovGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHovButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHovButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHovButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHovStone(on root: SCNNode) {
        if root.childNode(withName: "htHovStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHovStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHovSoil(on root: SCNNode) {
        if root.childNode(withName: "htHovSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHovSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHovCloth(on root: SCNNode) {
        if root.childNode(withName: "htHovCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHovCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHovBase(on root: SCNNode) {
        if root.childNode(withName: "htHovBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHovBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHovShadow(on root: SCNNode) {
        if root.childNode(withName: "htHovShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHovShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
