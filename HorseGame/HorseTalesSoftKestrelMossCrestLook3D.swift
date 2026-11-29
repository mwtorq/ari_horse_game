import SceneKit
import UIKit

/// Soft HT SoftKestrelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKestrelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGwqBlooms(on: root)
        addGwqStems(on: root)
        addGwqLeaves(on: root)
        addGwqBees(on: root)
        addGwqDew(on: root)
        addGwqGrass(on: root)
        addGwqButterfly(on: root)
        addGwqStone(on: root)
        addGwqSoil(on: root)
        addGwqCloth(on: root)
        addGwqBase(on: root)
        addGwqShadow(on: root)
        polishSoftKestrelMossCrestMaterials(on: root)
    }

    private static func addGwqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGwqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softKestrelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGwqStems(on root: SCNNode) {
        if root.childNode(withName: "htGwqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softKestrelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGwqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGwqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softKestrelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGwqBees(on root: SCNNode) {
        if root.childNode(withName: "htGwqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softKestrelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGwqDew(on root: SCNNode) {
        if root.childNode(withName: "htGwqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softKestrelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGwqGrass(on root: SCNNode) {
        if root.childNode(withName: "htGwqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softKestrelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGwqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGwqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softKestrelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGwqStone(on root: SCNNode) {
        if root.childNode(withName: "htGwqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softKestrelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGwqSoil(on root: SCNNode) {
        if root.childNode(withName: "htGwqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKestrelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGwqCloth(on root: SCNNode) {
        if root.childNode(withName: "htGwqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKestrelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGwqBase(on root: SCNNode) {
        if root.childNode(withName: "htGwqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKestrelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGwqShadow(on root: SCNNode) {
        if root.childNode(withName: "htGwqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKestrelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKestrelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
