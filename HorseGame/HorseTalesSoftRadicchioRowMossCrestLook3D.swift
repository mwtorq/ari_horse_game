import SceneKit
import UIKit

/// Soft HT SoftRadicchioRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRadicchioRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIIBlooms(on: root)
        addAIIStems(on: root)
        addAIILeaves(on: root)
        addAIIBees(on: root)
        addAIIDew(on: root)
        addAIIGrass(on: root)
        addAIIButterfly(on: root)
        addAIIStone(on: root)
        addAIISoil(on: root)
        addAIICloth(on: root)
        addAIIBase(on: root)
        addAIIShadow(on: root)
        polishSoftRadicchioRowMossCrestMaterials(on: root)
    }

    private static func addAIIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRadicchioRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIIStems(on root: SCNNode) {
        if root.childNode(withName: "htAIIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRadicchioRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRadicchioRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIIBees(on root: SCNNode) {
        if root.childNode(withName: "htAIIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRadicchioRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIIDew(on root: SCNNode) {
        if root.childNode(withName: "htAIIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRadicchioRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRadicchioRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRadicchioRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIIStone(on root: SCNNode) {
        if root.childNode(withName: "htAIIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRadicchioRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIISoil(on root: SCNNode) {
        if root.childNode(withName: "htAIISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRadicchioRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIICloth(on root: SCNNode) {
        if root.childNode(withName: "htAIICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRadicchioRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIIBase(on root: SCNNode) {
        if root.childNode(withName: "htAIIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRadicchioRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRadicchioRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRadicchioRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
