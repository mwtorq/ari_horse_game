import SceneKit
import UIKit

/// Soft HT SoftLaurelCrownMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelCrownMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJENBlooms(on: root)
        addJENStems(on: root)
        addJENLeaves(on: root)
        addJENBees(on: root)
        addJENDew(on: root)
        addJENGrass(on: root)
        addJENButterfly(on: root)
        addJENStone(on: root)
        addJENSoil(on: root)
        addJENCloth(on: root)
        addJENBase(on: root)
        addJENShadow(on: root)
        polishSoftLaurelCrownMossCrestMaterials(on: root)
    }

    private static func addJENBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJENBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJENBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelCrownMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJENStems(on root: SCNNode) {
        if root.childNode(withName: "htJENStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJENStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelCrownMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJENLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJENLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJENLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelCrownMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJENBees(on root: SCNNode) {
        if root.childNode(withName: "htJENBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJENBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelCrownMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJENDew(on root: SCNNode) {
        if root.childNode(withName: "htJENDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJENDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelCrownMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJENGrass(on root: SCNNode) {
        if root.childNode(withName: "htJENGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJENGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelCrownMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJENButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJENButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJENButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelCrownMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJENStone(on root: SCNNode) {
        if root.childNode(withName: "htJENStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJENStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelCrownMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJENSoil(on root: SCNNode) {
        if root.childNode(withName: "htJENSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJENSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaurelCrownMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJENCloth(on root: SCNNode) {
        if root.childNode(withName: "htJENCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJENCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaurelCrownMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJENBase(on root: SCNNode) {
        if root.childNode(withName: "htJENBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJENBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaurelCrownMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJENShadow(on root: SCNNode) {
        if root.childNode(withName: "htJENShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJENShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaurelCrownMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelCrownMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
