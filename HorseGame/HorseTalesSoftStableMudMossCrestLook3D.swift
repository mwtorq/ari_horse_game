import SceneKit
import UIKit

/// Soft HT SoftStableMudMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableMudMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRQBlooms(on: root)
        addGRQStems(on: root)
        addGRQLeaves(on: root)
        addGRQBees(on: root)
        addGRQDew(on: root)
        addGRQGrass(on: root)
        addGRQButterfly(on: root)
        addGRQStone(on: root)
        addGRQSoil(on: root)
        addGRQCloth(on: root)
        addGRQBase(on: root)
        addGRQShadow(on: root)
        polishSoftStableMudMossCrestMaterials(on: root)
    }

    private static func addGRQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableMudMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRQStems(on root: SCNNode) {
        if root.childNode(withName: "htGRQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableMudMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableMudMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRQBees(on root: SCNNode) {
        if root.childNode(withName: "htGRQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableMudMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRQDew(on root: SCNNode) {
        if root.childNode(withName: "htGRQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableMudMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableMudMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableMudMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRQStone(on root: SCNNode) {
        if root.childNode(withName: "htGRQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableMudMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableMudMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableMudMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRQBase(on root: SCNNode) {
        if root.childNode(withName: "htGRQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableMudMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableMudMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableMudMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
