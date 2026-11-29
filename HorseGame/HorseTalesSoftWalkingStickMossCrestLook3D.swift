import SceneKit
import UIKit

/// Soft HT SoftWalkingStickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWalkingStickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZPBlooms(on: root)
        addDZPStems(on: root)
        addDZPLeaves(on: root)
        addDZPBees(on: root)
        addDZPDew(on: root)
        addDZPGrass(on: root)
        addDZPButterfly(on: root)
        addDZPStone(on: root)
        addDZPSoil(on: root)
        addDZPCloth(on: root)
        addDZPBase(on: root)
        addDZPShadow(on: root)
        polishSoftWalkingStickMossCrestMaterials(on: root)
    }

    private static func addDZPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWalkingStickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZPStems(on root: SCNNode) {
        if root.childNode(withName: "htDZPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWalkingStickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWalkingStickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZPBees(on root: SCNNode) {
        if root.childNode(withName: "htDZPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWalkingStickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZPDew(on root: SCNNode) {
        if root.childNode(withName: "htDZPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWalkingStickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWalkingStickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWalkingStickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZPStone(on root: SCNNode) {
        if root.childNode(withName: "htDZPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWalkingStickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWalkingStickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWalkingStickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZPBase(on root: SCNNode) {
        if root.childNode(withName: "htDZPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWalkingStickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWalkingStickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWalkingStickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
