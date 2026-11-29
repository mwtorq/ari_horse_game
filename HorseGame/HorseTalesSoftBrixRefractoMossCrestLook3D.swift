import SceneKit
import UIKit

/// Soft HT SoftBrixRefractoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrixRefractoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCQBlooms(on: root)
        addGCQStems(on: root)
        addGCQLeaves(on: root)
        addGCQBees(on: root)
        addGCQDew(on: root)
        addGCQGrass(on: root)
        addGCQButterfly(on: root)
        addGCQStone(on: root)
        addGCQSoil(on: root)
        addGCQCloth(on: root)
        addGCQBase(on: root)
        addGCQShadow(on: root)
        polishSoftBrixRefractoMossCrestMaterials(on: root)
    }

    private static func addGCQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrixRefractoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCQStems(on root: SCNNode) {
        if root.childNode(withName: "htGCQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrixRefractoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrixRefractoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCQBees(on root: SCNNode) {
        if root.childNode(withName: "htGCQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrixRefractoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCQDew(on root: SCNNode) {
        if root.childNode(withName: "htGCQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrixRefractoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrixRefractoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrixRefractoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCQStone(on root: SCNNode) {
        if root.childNode(withName: "htGCQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrixRefractoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrixRefractoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrixRefractoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCQBase(on root: SCNNode) {
        if root.childNode(withName: "htGCQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrixRefractoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrixRefractoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrixRefractoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
