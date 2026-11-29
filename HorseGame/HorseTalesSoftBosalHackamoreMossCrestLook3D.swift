import SceneKit
import UIKit

/// Soft HT SoftBosalHackamoreMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBosalHackamoreMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIJBlooms(on: root)
        addFIJStems(on: root)
        addFIJLeaves(on: root)
        addFIJBees(on: root)
        addFIJDew(on: root)
        addFIJGrass(on: root)
        addFIJButterfly(on: root)
        addFIJStone(on: root)
        addFIJSoil(on: root)
        addFIJCloth(on: root)
        addFIJBase(on: root)
        addFIJShadow(on: root)
        polishSoftBosalHackamoreMossCrestMaterials(on: root)
    }

    private static func addFIJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBosalHackamoreMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIJStems(on root: SCNNode) {
        if root.childNode(withName: "htFIJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBosalHackamoreMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBosalHackamoreMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIJBees(on root: SCNNode) {
        if root.childNode(withName: "htFIJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBosalHackamoreMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIJDew(on root: SCNNode) {
        if root.childNode(withName: "htFIJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBosalHackamoreMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBosalHackamoreMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBosalHackamoreMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIJStone(on root: SCNNode) {
        if root.childNode(withName: "htFIJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBosalHackamoreMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBosalHackamoreMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBosalHackamoreMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIJBase(on root: SCNNode) {
        if root.childNode(withName: "htFIJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBosalHackamoreMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBosalHackamoreMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBosalHackamoreMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
