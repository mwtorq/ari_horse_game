import SceneKit
import UIKit

/// Soft HT SoftBeachPebbleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeachPebbleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKleBlooms(on: root)
        addKleStems(on: root)
        addKleLeaves(on: root)
        addKleBees(on: root)
        addKleDew(on: root)
        addKleGrass(on: root)
        addKleButterfly(on: root)
        addKleStone(on: root)
        addKleSoil(on: root)
        addKleCloth(on: root)
        addKleBase(on: root)
        addKleShadow(on: root)
        polishSoftBeachPebbleMossCrestMaterials(on: root)
    }

    private static func addKleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKleBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeachPebbleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKleStems(on root: SCNNode) {
        if root.childNode(withName: "htKleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKleStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeachPebbleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKleLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeachPebbleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKleBees(on root: SCNNode) {
        if root.childNode(withName: "htKleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKleBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeachPebbleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKleDew(on root: SCNNode) {
        if root.childNode(withName: "htKleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKleDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeachPebbleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKleGrass(on root: SCNNode) {
        if root.childNode(withName: "htKleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKleGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeachPebbleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKleButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeachPebbleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKleStone(on root: SCNNode) {
        if root.childNode(withName: "htKleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKleStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeachPebbleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKleSoil(on root: SCNNode) {
        if root.childNode(withName: "htKleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKleSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeachPebbleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKleCloth(on root: SCNNode) {
        if root.childNode(withName: "htKleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKleCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeachPebbleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKleBase(on root: SCNNode) {
        if root.childNode(withName: "htKleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKleBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeachPebbleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKleShadow(on root: SCNNode) {
        if root.childNode(withName: "htKleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKleShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeachPebbleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeachPebbleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
