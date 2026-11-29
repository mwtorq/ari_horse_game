import SceneKit
import UIKit

/// Soft HT SoftTrailerFeedBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerFeedBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUQBlooms(on: root)
        addFUQStems(on: root)
        addFUQLeaves(on: root)
        addFUQBees(on: root)
        addFUQDew(on: root)
        addFUQGrass(on: root)
        addFUQButterfly(on: root)
        addFUQStone(on: root)
        addFUQSoil(on: root)
        addFUQCloth(on: root)
        addFUQBase(on: root)
        addFUQShadow(on: root)
        polishSoftTrailerFeedBagMossCrestMaterials(on: root)
    }

    private static func addFUQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerFeedBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUQStems(on root: SCNNode) {
        if root.childNode(withName: "htFUQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerFeedBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerFeedBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUQBees(on root: SCNNode) {
        if root.childNode(withName: "htFUQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerFeedBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUQDew(on root: SCNNode) {
        if root.childNode(withName: "htFUQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerFeedBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerFeedBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerFeedBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUQStone(on root: SCNNode) {
        if root.childNode(withName: "htFUQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerFeedBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailerFeedBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailerFeedBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUQBase(on root: SCNNode) {
        if root.childNode(withName: "htFUQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailerFeedBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailerFeedBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerFeedBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
