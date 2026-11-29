import SceneKit
import UIKit

/// Soft HT SoftFigTreeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFigTreeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOowBlooms(on: root)
        addOowStems(on: root)
        addOowLeaves(on: root)
        addOowBees(on: root)
        addOowDew(on: root)
        addOowGrass(on: root)
        addOowButterfly(on: root)
        addOowStone(on: root)
        addOowSoil(on: root)
        addOowCloth(on: root)
        addOowBase(on: root)
        addOowShadow(on: root)
        polishSoftFigTreeMossCrestMaterials(on: root)
    }

    private static func addOowBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOowBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOowBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFigTreeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOowStems(on root: SCNNode) {
        if root.childNode(withName: "htOowStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOowStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFigTreeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOowLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOowLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOowLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFigTreeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOowBees(on root: SCNNode) {
        if root.childNode(withName: "htOowBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOowBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFigTreeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOowDew(on root: SCNNode) {
        if root.childNode(withName: "htOowDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOowDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFigTreeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOowGrass(on root: SCNNode) {
        if root.childNode(withName: "htOowGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOowGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFigTreeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOowButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOowButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOowButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFigTreeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOowStone(on root: SCNNode) {
        if root.childNode(withName: "htOowStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOowStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFigTreeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOowSoil(on root: SCNNode) {
        if root.childNode(withName: "htOowSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOowSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFigTreeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOowCloth(on root: SCNNode) {
        if root.childNode(withName: "htOowCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOowCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFigTreeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOowBase(on root: SCNNode) {
        if root.childNode(withName: "htOowBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOowBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFigTreeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOowShadow(on root: SCNNode) {
        if root.childNode(withName: "htOowShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOowShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFigTreeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFigTreeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
