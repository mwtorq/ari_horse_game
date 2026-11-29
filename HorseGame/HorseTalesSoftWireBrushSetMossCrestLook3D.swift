import SceneKit
import UIKit

/// Soft HT SoftWireBrushSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWireBrushSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTQBlooms(on: root)
        addCTQStems(on: root)
        addCTQLeaves(on: root)
        addCTQBees(on: root)
        addCTQDew(on: root)
        addCTQGrass(on: root)
        addCTQButterfly(on: root)
        addCTQStone(on: root)
        addCTQSoil(on: root)
        addCTQCloth(on: root)
        addCTQBase(on: root)
        addCTQShadow(on: root)
        polishSoftWireBrushSetMossCrestMaterials(on: root)
    }

    private static func addCTQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWireBrushSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTQStems(on root: SCNNode) {
        if root.childNode(withName: "htCTQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWireBrushSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWireBrushSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTQBees(on root: SCNNode) {
        if root.childNode(withName: "htCTQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWireBrushSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTQDew(on root: SCNNode) {
        if root.childNode(withName: "htCTQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWireBrushSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWireBrushSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWireBrushSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTQStone(on root: SCNNode) {
        if root.childNode(withName: "htCTQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWireBrushSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWireBrushSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWireBrushSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTQBase(on root: SCNNode) {
        if root.childNode(withName: "htCTQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWireBrushSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWireBrushSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWireBrushSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
