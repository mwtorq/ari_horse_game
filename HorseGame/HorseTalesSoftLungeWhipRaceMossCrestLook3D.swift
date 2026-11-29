import SceneKit
import UIKit

/// Soft HT SoftLungeWhipRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLungeWhipRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNJBlooms(on: root)
        addGNJStems(on: root)
        addGNJLeaves(on: root)
        addGNJBees(on: root)
        addGNJDew(on: root)
        addGNJGrass(on: root)
        addGNJButterfly(on: root)
        addGNJStone(on: root)
        addGNJSoil(on: root)
        addGNJCloth(on: root)
        addGNJBase(on: root)
        addGNJShadow(on: root)
        polishSoftLungeWhipRaceMossCrestMaterials(on: root)
    }

    private static func addGNJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLungeWhipRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNJStems(on root: SCNNode) {
        if root.childNode(withName: "htGNJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLungeWhipRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLungeWhipRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNJBees(on root: SCNNode) {
        if root.childNode(withName: "htGNJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLungeWhipRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNJDew(on root: SCNNode) {
        if root.childNode(withName: "htGNJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLungeWhipRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLungeWhipRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLungeWhipRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNJStone(on root: SCNNode) {
        if root.childNode(withName: "htGNJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLungeWhipRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLungeWhipRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLungeWhipRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNJBase(on root: SCNNode) {
        if root.childNode(withName: "htGNJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLungeWhipRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLungeWhipRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLungeWhipRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
