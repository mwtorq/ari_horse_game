import SceneKit
import UIKit

/// Soft HT SoftWintergreen accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWintergreenLook3D {

    static func applyAll(on root: SCNNode) {
        addWgnBlooms(on: root)
        addWgnStems(on: root)
        addWgnLeaves(on: root)
        addWgnBees(on: root)
        addWgnDew(on: root)
        addWgnGrass(on: root)
        addWgnButterfly(on: root)
        addWgnStone(on: root)
        addWgnSoil(on: root)
        addWgnCloth(on: root)
        addWgnBase(on: root)
        addWgnShadow(on: root)
        polishSoftWintergreenMaterials(on: root)
    }

    private static func addWgnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWgnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWintergreenBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWgnStems(on root: SCNNode) {
        if root.childNode(withName: "htWgnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWintergreenStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWgnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWgnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWintergreenLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWgnBees(on root: SCNNode) {
        if root.childNode(withName: "htWgnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWintergreenBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWgnDew(on root: SCNNode) {
        if root.childNode(withName: "htWgnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWintergreenDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWgnGrass(on root: SCNNode) {
        if root.childNode(withName: "htWgnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWintergreenGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWgnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWgnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWintergreenButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWgnStone(on root: SCNNode) {
        if root.childNode(withName: "htWgnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWintergreenStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWgnSoil(on root: SCNNode) {
        if root.childNode(withName: "htWgnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWintergreenSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWgnCloth(on root: SCNNode) {
        if root.childNode(withName: "htWgnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWintergreenCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWgnBase(on root: SCNNode) {
        if root.childNode(withName: "htWgnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWintergreenBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWgnShadow(on root: SCNNode) {
        if root.childNode(withName: "htWgnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWintergreenShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWintergreenMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
