import SceneKit
import UIKit

/// Soft HT SoftJapaneseBeetleTrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJapaneseBeetleTrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRJBlooms(on: root)
        addDRJStems(on: root)
        addDRJLeaves(on: root)
        addDRJBees(on: root)
        addDRJDew(on: root)
        addDRJGrass(on: root)
        addDRJButterfly(on: root)
        addDRJStone(on: root)
        addDRJSoil(on: root)
        addDRJCloth(on: root)
        addDRJBase(on: root)
        addDRJShadow(on: root)
        polishSoftJapaneseBeetleTrapMossCrestMaterials(on: root)
    }

    private static func addDRJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJapaneseBeetleTrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRJStems(on root: SCNNode) {
        if root.childNode(withName: "htDRJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJapaneseBeetleTrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJapaneseBeetleTrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRJBees(on root: SCNNode) {
        if root.childNode(withName: "htDRJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJapaneseBeetleTrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRJDew(on root: SCNNode) {
        if root.childNode(withName: "htDRJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJapaneseBeetleTrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJapaneseBeetleTrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJapaneseBeetleTrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRJStone(on root: SCNNode) {
        if root.childNode(withName: "htDRJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJapaneseBeetleTrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJapaneseBeetleTrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJapaneseBeetleTrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRJBase(on root: SCNNode) {
        if root.childNode(withName: "htDRJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJapaneseBeetleTrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJapaneseBeetleTrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJapaneseBeetleTrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
