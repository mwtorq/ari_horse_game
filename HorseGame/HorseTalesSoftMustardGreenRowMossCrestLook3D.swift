import SceneKit
import UIKit

/// Soft HT SoftMustardGreenRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMustardGreenRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIABlooms(on: root)
        addAIAStems(on: root)
        addAIALeaves(on: root)
        addAIABees(on: root)
        addAIADew(on: root)
        addAIAGrass(on: root)
        addAIAButterfly(on: root)
        addAIAStone(on: root)
        addAIASoil(on: root)
        addAIACloth(on: root)
        addAIABase(on: root)
        addAIAShadow(on: root)
        polishSoftMustardGreenRowMossCrestMaterials(on: root)
    }

    private static func addAIABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMustardGreenRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIAStems(on root: SCNNode) {
        if root.childNode(withName: "htAIAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMustardGreenRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMustardGreenRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIABees(on root: SCNNode) {
        if root.childNode(withName: "htAIABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMustardGreenRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIADew(on root: SCNNode) {
        if root.childNode(withName: "htAIADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMustardGreenRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMustardGreenRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMustardGreenRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIAStone(on root: SCNNode) {
        if root.childNode(withName: "htAIAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMustardGreenRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIASoil(on root: SCNNode) {
        if root.childNode(withName: "htAIASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardGreenRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIACloth(on root: SCNNode) {
        if root.childNode(withName: "htAIACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardGreenRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIABase(on root: SCNNode) {
        if root.childNode(withName: "htAIABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardGreenRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardGreenRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMustardGreenRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
