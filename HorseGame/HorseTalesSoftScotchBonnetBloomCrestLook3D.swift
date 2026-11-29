import SceneKit
import UIKit

/// Soft HT SoftScotchBonnetBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScotchBonnetBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEssBlooms(on: root)
        addEssStems(on: root)
        addEssLeaves(on: root)
        addEssBees(on: root)
        addEssDew(on: root)
        addEssGrass(on: root)
        addEssButterfly(on: root)
        addEssStone(on: root)
        addEssSoil(on: root)
        addEssCloth(on: root)
        addEssBase(on: root)
        addEssShadow(on: root)
        polishSoftScotchBonnetBloomCrestMaterials(on: root)
    }

    private static func addEssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEssBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softScotchBonnetBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEssStems(on root: SCNNode) {
        if root.childNode(withName: "htEssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEssStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softScotchBonnetBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEssLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softScotchBonnetBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEssBees(on root: SCNNode) {
        if root.childNode(withName: "htEssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEssBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softScotchBonnetBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEssDew(on root: SCNNode) {
        if root.childNode(withName: "htEssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEssDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softScotchBonnetBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEssGrass(on root: SCNNode) {
        if root.childNode(withName: "htEssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEssGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softScotchBonnetBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEssButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softScotchBonnetBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEssStone(on root: SCNNode) {
        if root.childNode(withName: "htEssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEssStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softScotchBonnetBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEssSoil(on root: SCNNode) {
        if root.childNode(withName: "htEssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEssSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScotchBonnetBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEssCloth(on root: SCNNode) {
        if root.childNode(withName: "htEssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEssCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScotchBonnetBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEssBase(on root: SCNNode) {
        if root.childNode(withName: "htEssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEssBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScotchBonnetBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEssShadow(on root: SCNNode) {
        if root.childNode(withName: "htEssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEssShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScotchBonnetBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScotchBonnetBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
