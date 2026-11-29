import SceneKit
import UIKit

/// Soft HT SoftAlpineWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlpineWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAwwBlooms(on: root)
        addAwwStems(on: root)
        addAwwLeaves(on: root)
        addAwwBees(on: root)
        addAwwDew(on: root)
        addAwwGrass(on: root)
        addAwwButterfly(on: root)
        addAwwStone(on: root)
        addAwwSoil(on: root)
        addAwwCloth(on: root)
        addAwwBase(on: root)
        addAwwShadow(on: root)
        polishSoftAlpineWheatCrestMaterials(on: root)
    }

    private static func addAwwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAwwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlpineWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAwwStems(on root: SCNNode) {
        if root.childNode(withName: "htAwwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlpineWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAwwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAwwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlpineWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAwwBees(on root: SCNNode) {
        if root.childNode(withName: "htAwwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlpineWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAwwDew(on root: SCNNode) {
        if root.childNode(withName: "htAwwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlpineWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAwwGrass(on root: SCNNode) {
        if root.childNode(withName: "htAwwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlpineWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAwwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAwwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlpineWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAwwStone(on root: SCNNode) {
        if root.childNode(withName: "htAwwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlpineWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAwwSoil(on root: SCNNode) {
        if root.childNode(withName: "htAwwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlpineWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAwwCloth(on root: SCNNode) {
        if root.childNode(withName: "htAwwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlpineWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAwwBase(on root: SCNNode) {
        if root.childNode(withName: "htAwwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlpineWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAwwShadow(on root: SCNNode) {
        if root.childNode(withName: "htAwwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlpineWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlpineWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
