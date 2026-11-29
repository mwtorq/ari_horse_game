import SceneKit
import UIKit

/// Soft HT SoftStirrupLeatherRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupLeatherRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKQBlooms(on: root)
        addGKQStems(on: root)
        addGKQLeaves(on: root)
        addGKQBees(on: root)
        addGKQDew(on: root)
        addGKQGrass(on: root)
        addGKQButterfly(on: root)
        addGKQStone(on: root)
        addGKQSoil(on: root)
        addGKQCloth(on: root)
        addGKQBase(on: root)
        addGKQShadow(on: root)
        polishSoftStirrupLeatherRaceMossCrestMaterials(on: root)
    }

    private static func addGKQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupLeatherRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKQStems(on root: SCNNode) {
        if root.childNode(withName: "htGKQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupLeatherRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupLeatherRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKQBees(on root: SCNNode) {
        if root.childNode(withName: "htGKQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupLeatherRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKQDew(on root: SCNNode) {
        if root.childNode(withName: "htGKQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupLeatherRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupLeatherRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupLeatherRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKQStone(on root: SCNNode) {
        if root.childNode(withName: "htGKQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupLeatherRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupLeatherRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupLeatherRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKQBase(on root: SCNNode) {
        if root.childNode(withName: "htGKQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupLeatherRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupLeatherRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupLeatherRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
