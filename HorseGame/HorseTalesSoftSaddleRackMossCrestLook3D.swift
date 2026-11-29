import SceneKit
import UIKit

/// Soft HT SoftSaddleRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBquBlooms(on: root)
        addBquStems(on: root)
        addBquLeaves(on: root)
        addBquBees(on: root)
        addBquDew(on: root)
        addBquGrass(on: root)
        addBquButterfly(on: root)
        addBquStone(on: root)
        addBquSoil(on: root)
        addBquCloth(on: root)
        addBquBase(on: root)
        addBquShadow(on: root)
        polishSoftSaddleRackMossCrestMaterials(on: root)
    }

    private static func addBquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBquBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBquStems(on root: SCNNode) {
        if root.childNode(withName: "htBquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBquStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBquLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBquBees(on root: SCNNode) {
        if root.childNode(withName: "htBquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBquBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBquDew(on root: SCNNode) {
        if root.childNode(withName: "htBquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBquDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBquGrass(on root: SCNNode) {
        if root.childNode(withName: "htBquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBquGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBquButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBquStone(on root: SCNNode) {
        if root.childNode(withName: "htBquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBquStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBquSoil(on root: SCNNode) {
        if root.childNode(withName: "htBquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBquSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBquCloth(on root: SCNNode) {
        if root.childNode(withName: "htBquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBquCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBquBase(on root: SCNNode) {
        if root.childNode(withName: "htBquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBquBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBquShadow(on root: SCNNode) {
        if root.childNode(withName: "htBquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBquShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
