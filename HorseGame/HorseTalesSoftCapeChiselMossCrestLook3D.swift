import SceneKit
import UIKit

/// Soft HT SoftCapeChiselMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapeChiselMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBQBlooms(on: root)
        addDBQStems(on: root)
        addDBQLeaves(on: root)
        addDBQBees(on: root)
        addDBQDew(on: root)
        addDBQGrass(on: root)
        addDBQButterfly(on: root)
        addDBQStone(on: root)
        addDBQSoil(on: root)
        addDBQCloth(on: root)
        addDBQBase(on: root)
        addDBQShadow(on: root)
        polishSoftCapeChiselMossCrestMaterials(on: root)
    }

    private static func addDBQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapeChiselMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBQStems(on root: SCNNode) {
        if root.childNode(withName: "htDBQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapeChiselMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapeChiselMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBQBees(on root: SCNNode) {
        if root.childNode(withName: "htDBQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapeChiselMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBQDew(on root: SCNNode) {
        if root.childNode(withName: "htDBQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapeChiselMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapeChiselMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapeChiselMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBQStone(on root: SCNNode) {
        if root.childNode(withName: "htDBQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapeChiselMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapeChiselMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapeChiselMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBQBase(on root: SCNNode) {
        if root.childNode(withName: "htDBQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapeChiselMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapeChiselMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapeChiselMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
