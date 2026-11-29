import SceneKit
import UIKit

/// Soft HT SoftHayloftChuteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftChuteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSZBlooms(on: root)
        addGSZStems(on: root)
        addGSZLeaves(on: root)
        addGSZBees(on: root)
        addGSZDew(on: root)
        addGSZGrass(on: root)
        addGSZButterfly(on: root)
        addGSZStone(on: root)
        addGSZSoil(on: root)
        addGSZCloth(on: root)
        addGSZBase(on: root)
        addGSZShadow(on: root)
        polishSoftHayloftChuteMossCrestMaterials(on: root)
    }

    private static func addGSZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftChuteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSZStems(on root: SCNNode) {
        if root.childNode(withName: "htGSZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftChuteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftChuteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSZBees(on root: SCNNode) {
        if root.childNode(withName: "htGSZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftChuteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSZDew(on root: SCNNode) {
        if root.childNode(withName: "htGSZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftChuteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftChuteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftChuteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSZStone(on root: SCNNode) {
        if root.childNode(withName: "htGSZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftChuteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHayloftChuteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHayloftChuteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSZBase(on root: SCNNode) {
        if root.childNode(withName: "htGSZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHayloftChuteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHayloftChuteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftChuteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
