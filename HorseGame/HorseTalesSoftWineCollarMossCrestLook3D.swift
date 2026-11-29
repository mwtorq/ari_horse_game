import SceneKit
import UIKit

/// Soft HT SoftWineCollarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWineCollarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYABlooms(on: root)
        addDYAStems(on: root)
        addDYALeaves(on: root)
        addDYABees(on: root)
        addDYADew(on: root)
        addDYAGrass(on: root)
        addDYAButterfly(on: root)
        addDYAStone(on: root)
        addDYASoil(on: root)
        addDYACloth(on: root)
        addDYABase(on: root)
        addDYAShadow(on: root)
        polishSoftWineCollarMossCrestMaterials(on: root)
    }

    private static func addDYABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWineCollarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYAStems(on root: SCNNode) {
        if root.childNode(withName: "htDYAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWineCollarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWineCollarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYABees(on root: SCNNode) {
        if root.childNode(withName: "htDYABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWineCollarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYADew(on root: SCNNode) {
        if root.childNode(withName: "htDYADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWineCollarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWineCollarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWineCollarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYAStone(on root: SCNNode) {
        if root.childNode(withName: "htDYAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWineCollarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYASoil(on root: SCNNode) {
        if root.childNode(withName: "htDYASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWineCollarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYACloth(on root: SCNNode) {
        if root.childNode(withName: "htDYACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWineCollarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYABase(on root: SCNNode) {
        if root.childNode(withName: "htDYABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWineCollarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWineCollarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWineCollarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
