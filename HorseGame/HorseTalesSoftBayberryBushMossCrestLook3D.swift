import SceneKit
import UIKit

/// Soft HT SoftBayberryBushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBayberryBushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNleBlooms(on: root)
        addNleStems(on: root)
        addNleLeaves(on: root)
        addNleBees(on: root)
        addNleDew(on: root)
        addNleGrass(on: root)
        addNleButterfly(on: root)
        addNleStone(on: root)
        addNleSoil(on: root)
        addNleCloth(on: root)
        addNleBase(on: root)
        addNleShadow(on: root)
        polishSoftBayberryBushMossCrestMaterials(on: root)
    }

    private static func addNleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNleBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBayberryBushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNleStems(on root: SCNNode) {
        if root.childNode(withName: "htNleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNleStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBayberryBushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNleLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBayberryBushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNleBees(on root: SCNNode) {
        if root.childNode(withName: "htNleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNleBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBayberryBushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNleDew(on root: SCNNode) {
        if root.childNode(withName: "htNleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNleDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBayberryBushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNleGrass(on root: SCNNode) {
        if root.childNode(withName: "htNleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNleGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBayberryBushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNleButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBayberryBushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNleStone(on root: SCNNode) {
        if root.childNode(withName: "htNleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNleStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBayberryBushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNleSoil(on root: SCNNode) {
        if root.childNode(withName: "htNleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNleSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBayberryBushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNleCloth(on root: SCNNode) {
        if root.childNode(withName: "htNleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNleCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBayberryBushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNleBase(on root: SCNNode) {
        if root.childNode(withName: "htNleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNleBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBayberryBushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNleShadow(on root: SCNNode) {
        if root.childNode(withName: "htNleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNleShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBayberryBushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBayberryBushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
