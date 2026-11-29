import SceneKit
import UIKit

/// Soft HT SoftMarblesMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarblesMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHejBlooms(on: root)
        addHejStems(on: root)
        addHejLeaves(on: root)
        addHejBees(on: root)
        addHejDew(on: root)
        addHejGrass(on: root)
        addHejButterfly(on: root)
        addHejStone(on: root)
        addHejSoil(on: root)
        addHejCloth(on: root)
        addHejBase(on: root)
        addHejShadow(on: root)
        polishSoftMarblesMossCrestMaterials(on: root)
    }

    private static func addHejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHejBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarblesMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHejStems(on root: SCNNode) {
        if root.childNode(withName: "htHejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHejStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarblesMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHejLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarblesMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHejBees(on root: SCNNode) {
        if root.childNode(withName: "htHejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHejBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarblesMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHejDew(on root: SCNNode) {
        if root.childNode(withName: "htHejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHejDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarblesMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHejGrass(on root: SCNNode) {
        if root.childNode(withName: "htHejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHejGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarblesMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHejButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarblesMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHejStone(on root: SCNNode) {
        if root.childNode(withName: "htHejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHejStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarblesMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHejSoil(on root: SCNNode) {
        if root.childNode(withName: "htHejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHejSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarblesMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHejCloth(on root: SCNNode) {
        if root.childNode(withName: "htHejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHejCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarblesMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHejBase(on root: SCNNode) {
        if root.childNode(withName: "htHejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHejBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarblesMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHejShadow(on root: SCNNode) {
        if root.childNode(withName: "htHejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHejShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarblesMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarblesMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
