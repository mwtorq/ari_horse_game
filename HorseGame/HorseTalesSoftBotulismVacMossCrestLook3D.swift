import SceneKit
import UIKit

/// Soft HT SoftBotulismVacMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBotulismVacMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKQBlooms(on: root)
        addCKQStems(on: root)
        addCKQLeaves(on: root)
        addCKQBees(on: root)
        addCKQDew(on: root)
        addCKQGrass(on: root)
        addCKQButterfly(on: root)
        addCKQStone(on: root)
        addCKQSoil(on: root)
        addCKQCloth(on: root)
        addCKQBase(on: root)
        addCKQShadow(on: root)
        polishSoftBotulismVacMossCrestMaterials(on: root)
    }

    private static func addCKQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBotulismVacMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKQStems(on root: SCNNode) {
        if root.childNode(withName: "htCKQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBotulismVacMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBotulismVacMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKQBees(on root: SCNNode) {
        if root.childNode(withName: "htCKQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBotulismVacMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKQDew(on root: SCNNode) {
        if root.childNode(withName: "htCKQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBotulismVacMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBotulismVacMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBotulismVacMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKQStone(on root: SCNNode) {
        if root.childNode(withName: "htCKQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBotulismVacMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBotulismVacMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBotulismVacMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKQBase(on root: SCNNode) {
        if root.childNode(withName: "htCKQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBotulismVacMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBotulismVacMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBotulismVacMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
