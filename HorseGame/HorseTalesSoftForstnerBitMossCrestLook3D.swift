import SceneKit
import UIKit

/// Soft HT SoftForstnerBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftForstnerBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDQBlooms(on: root)
        addDDQStems(on: root)
        addDDQLeaves(on: root)
        addDDQBees(on: root)
        addDDQDew(on: root)
        addDDQGrass(on: root)
        addDDQButterfly(on: root)
        addDDQStone(on: root)
        addDDQSoil(on: root)
        addDDQCloth(on: root)
        addDDQBase(on: root)
        addDDQShadow(on: root)
        polishSoftForstnerBitMossCrestMaterials(on: root)
    }

    private static func addDDQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softForstnerBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDQStems(on root: SCNNode) {
        if root.childNode(withName: "htDDQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softForstnerBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softForstnerBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDQBees(on root: SCNNode) {
        if root.childNode(withName: "htDDQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softForstnerBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDQDew(on root: SCNNode) {
        if root.childNode(withName: "htDDQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softForstnerBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softForstnerBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softForstnerBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDQStone(on root: SCNNode) {
        if root.childNode(withName: "htDDQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softForstnerBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForstnerBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForstnerBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDQBase(on root: SCNNode) {
        if root.childNode(withName: "htDDQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForstnerBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softForstnerBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftForstnerBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
