import SceneKit
import UIKit

/// Soft HT SoftLeafcutterBeeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeafcutterBeeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCixBlooms(on: root)
        addCixStems(on: root)
        addCixLeaves(on: root)
        addCixBees(on: root)
        addCixDew(on: root)
        addCixGrass(on: root)
        addCixButterfly(on: root)
        addCixStone(on: root)
        addCixSoil(on: root)
        addCixCloth(on: root)
        addCixBase(on: root)
        addCixShadow(on: root)
        polishSoftLeafcutterBeeMossCrestMaterials(on: root)
    }

    private static func addCixBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCixBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCixBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeafcutterBeeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCixStems(on root: SCNNode) {
        if root.childNode(withName: "htCixStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCixStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeafcutterBeeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCixLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCixLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCixLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeafcutterBeeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCixBees(on root: SCNNode) {
        if root.childNode(withName: "htCixBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCixBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeafcutterBeeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCixDew(on root: SCNNode) {
        if root.childNode(withName: "htCixDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCixDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeafcutterBeeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCixGrass(on root: SCNNode) {
        if root.childNode(withName: "htCixGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCixGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeafcutterBeeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCixButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCixButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCixButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeafcutterBeeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCixStone(on root: SCNNode) {
        if root.childNode(withName: "htCixStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCixStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeafcutterBeeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCixSoil(on root: SCNNode) {
        if root.childNode(withName: "htCixSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCixSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeafcutterBeeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCixCloth(on root: SCNNode) {
        if root.childNode(withName: "htCixCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCixCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeafcutterBeeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCixBase(on root: SCNNode) {
        if root.childNode(withName: "htCixBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCixBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeafcutterBeeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCixShadow(on root: SCNNode) {
        if root.childNode(withName: "htCixShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCixShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeafcutterBeeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeafcutterBeeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
