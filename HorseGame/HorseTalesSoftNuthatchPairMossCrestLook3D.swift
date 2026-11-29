import SceneKit
import UIKit

/// Soft HT SoftNuthatchPairMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNuthatchPairMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTwqBlooms(on: root)
        addTwqStems(on: root)
        addTwqLeaves(on: root)
        addTwqBees(on: root)
        addTwqDew(on: root)
        addTwqGrass(on: root)
        addTwqButterfly(on: root)
        addTwqStone(on: root)
        addTwqSoil(on: root)
        addTwqCloth(on: root)
        addTwqBase(on: root)
        addTwqShadow(on: root)
        polishSoftNuthatchPairMossCrestMaterials(on: root)
    }

    private static func addTwqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTwqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwqBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softNuthatchPairMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTwqStems(on root: SCNNode) {
        if root.childNode(withName: "htTwqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwqStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softNuthatchPairMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTwqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTwqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwqLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softNuthatchPairMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTwqBees(on root: SCNNode) {
        if root.childNode(withName: "htTwqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwqBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softNuthatchPairMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTwqDew(on root: SCNNode) {
        if root.childNode(withName: "htTwqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwqDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softNuthatchPairMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTwqGrass(on root: SCNNode) {
        if root.childNode(withName: "htTwqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwqGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softNuthatchPairMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTwqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTwqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwqButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softNuthatchPairMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTwqStone(on root: SCNNode) {
        if root.childNode(withName: "htTwqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwqStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softNuthatchPairMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTwqSoil(on root: SCNNode) {
        if root.childNode(withName: "htTwqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwqSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNuthatchPairMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTwqCloth(on root: SCNNode) {
        if root.childNode(withName: "htTwqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwqCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNuthatchPairMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTwqBase(on root: SCNNode) {
        if root.childNode(withName: "htTwqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwqBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNuthatchPairMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTwqShadow(on root: SCNNode) {
        if root.childNode(withName: "htTwqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwqShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNuthatchPairMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNuthatchPairMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
