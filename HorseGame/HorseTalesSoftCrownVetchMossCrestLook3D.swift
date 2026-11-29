import SceneKit
import UIKit

/// Soft HT SoftCrownVetchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownVetchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAQBlooms(on: root)
        addAAQStems(on: root)
        addAAQLeaves(on: root)
        addAAQBees(on: root)
        addAAQDew(on: root)
        addAAQGrass(on: root)
        addAAQButterfly(on: root)
        addAAQStone(on: root)
        addAAQSoil(on: root)
        addAAQCloth(on: root)
        addAAQBase(on: root)
        addAAQShadow(on: root)
        polishSoftCrownVetchMossCrestMaterials(on: root)
    }

    private static func addAAQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownVetchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAQStems(on root: SCNNode) {
        if root.childNode(withName: "htAAQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownVetchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownVetchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAQBees(on root: SCNNode) {
        if root.childNode(withName: "htAAQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownVetchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAQDew(on root: SCNNode) {
        if root.childNode(withName: "htAAQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownVetchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownVetchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownVetchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAQStone(on root: SCNNode) {
        if root.childNode(withName: "htAAQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownVetchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAAQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownVetchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAAQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownVetchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAQBase(on root: SCNNode) {
        if root.childNode(withName: "htAAQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownVetchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownVetchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownVetchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
