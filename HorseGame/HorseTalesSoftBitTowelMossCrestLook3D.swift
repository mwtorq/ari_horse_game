import SceneKit
import UIKit

/// Soft HT SoftBitTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZQBlooms(on: root)
        addHZQStems(on: root)
        addHZQLeaves(on: root)
        addHZQBees(on: root)
        addHZQDew(on: root)
        addHZQGrass(on: root)
        addHZQButterfly(on: root)
        addHZQStone(on: root)
        addHZQSoil(on: root)
        addHZQCloth(on: root)
        addHZQBase(on: root)
        addHZQShadow(on: root)
        polishSoftBitTowelMossCrestMaterials(on: root)
    }

    private static func addHZQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZQStems(on root: SCNNode) {
        if root.childNode(withName: "htHZQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZQBees(on root: SCNNode) {
        if root.childNode(withName: "htHZQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZQDew(on root: SCNNode) {
        if root.childNode(withName: "htHZQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZQStone(on root: SCNNode) {
        if root.childNode(withName: "htHZQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZQBase(on root: SCNNode) {
        if root.childNode(withName: "htHZQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
