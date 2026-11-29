import SceneKit
import UIKit

/// Soft HT SoftTideMarkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTideMarkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQleBlooms(on: root)
        addQleStems(on: root)
        addQleLeaves(on: root)
        addQleBees(on: root)
        addQleDew(on: root)
        addQleGrass(on: root)
        addQleButterfly(on: root)
        addQleStone(on: root)
        addQleSoil(on: root)
        addQleCloth(on: root)
        addQleBase(on: root)
        addQleShadow(on: root)
        polishSoftTideMarkMossCrestMaterials(on: root)
    }

    private static func addQleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQleBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTideMarkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQleStems(on root: SCNNode) {
        if root.childNode(withName: "htQleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQleStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTideMarkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQleLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTideMarkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQleBees(on root: SCNNode) {
        if root.childNode(withName: "htQleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQleBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTideMarkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQleDew(on root: SCNNode) {
        if root.childNode(withName: "htQleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQleDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTideMarkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQleGrass(on root: SCNNode) {
        if root.childNode(withName: "htQleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQleGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTideMarkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQleButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTideMarkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQleStone(on root: SCNNode) {
        if root.childNode(withName: "htQleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQleStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTideMarkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQleSoil(on root: SCNNode) {
        if root.childNode(withName: "htQleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQleSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTideMarkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQleCloth(on root: SCNNode) {
        if root.childNode(withName: "htQleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQleCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTideMarkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQleBase(on root: SCNNode) {
        if root.childNode(withName: "htQleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQleBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTideMarkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQleShadow(on root: SCNNode) {
        if root.childNode(withName: "htQleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQleShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTideMarkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTideMarkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
