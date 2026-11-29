import SceneKit
import UIKit

/// Soft HT SoftDuctTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDuctTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHABlooms(on: root)
        addDHAStems(on: root)
        addDHALeaves(on: root)
        addDHABees(on: root)
        addDHADew(on: root)
        addDHAGrass(on: root)
        addDHAButterfly(on: root)
        addDHAStone(on: root)
        addDHASoil(on: root)
        addDHACloth(on: root)
        addDHABase(on: root)
        addDHAShadow(on: root)
        polishSoftDuctTapeMossCrestMaterials(on: root)
    }

    private static func addDHABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDuctTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHAStems(on root: SCNNode) {
        if root.childNode(withName: "htDHAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDuctTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDuctTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHABees(on root: SCNNode) {
        if root.childNode(withName: "htDHABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDuctTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHADew(on root: SCNNode) {
        if root.childNode(withName: "htDHADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDuctTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDuctTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDuctTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHAStone(on root: SCNNode) {
        if root.childNode(withName: "htDHAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDuctTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHASoil(on root: SCNNode) {
        if root.childNode(withName: "htDHASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDuctTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHACloth(on root: SCNNode) {
        if root.childNode(withName: "htDHACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDuctTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHABase(on root: SCNNode) {
        if root.childNode(withName: "htDHABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDuctTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDuctTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDuctTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
