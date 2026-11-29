import SceneKit
import UIKit

/// Soft HT SoftBlanketRainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketRainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQQBlooms(on: root)
        addHQQStems(on: root)
        addHQQLeaves(on: root)
        addHQQBees(on: root)
        addHQQDew(on: root)
        addHQQGrass(on: root)
        addHQQButterfly(on: root)
        addHQQStone(on: root)
        addHQQSoil(on: root)
        addHQQCloth(on: root)
        addHQQBase(on: root)
        addHQQShadow(on: root)
        polishSoftBlanketRainMossCrestMaterials(on: root)
    }

    private static func addHQQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketRainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQQStems(on root: SCNNode) {
        if root.childNode(withName: "htHQQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketRainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketRainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQQBees(on root: SCNNode) {
        if root.childNode(withName: "htHQQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketRainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQQDew(on root: SCNNode) {
        if root.childNode(withName: "htHQQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketRainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketRainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketRainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQQStone(on root: SCNNode) {
        if root.childNode(withName: "htHQQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketRainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketRainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketRainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQQBase(on root: SCNNode) {
        if root.childNode(withName: "htHQQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketRainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketRainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketRainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
