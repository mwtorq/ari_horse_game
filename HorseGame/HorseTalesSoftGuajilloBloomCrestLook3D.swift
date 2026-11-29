import SceneKit
import UIKit

/// Soft HT SoftGuajilloBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGuajilloBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRmmBlooms(on: root)
        addRmmStems(on: root)
        addRmmLeaves(on: root)
        addRmmBees(on: root)
        addRmmDew(on: root)
        addRmmGrass(on: root)
        addRmmButterfly(on: root)
        addRmmStone(on: root)
        addRmmSoil(on: root)
        addRmmCloth(on: root)
        addRmmBase(on: root)
        addRmmShadow(on: root)
        polishSoftGuajilloBloomCrestMaterials(on: root)
    }

    private static func addRmmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRmmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmmBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGuajilloBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRmmStems(on root: SCNNode) {
        if root.childNode(withName: "htRmmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmmStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGuajilloBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRmmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRmmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmmLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGuajilloBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRmmBees(on root: SCNNode) {
        if root.childNode(withName: "htRmmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmmBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGuajilloBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRmmDew(on root: SCNNode) {
        if root.childNode(withName: "htRmmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmmDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGuajilloBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRmmGrass(on root: SCNNode) {
        if root.childNode(withName: "htRmmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmmGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGuajilloBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRmmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRmmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmmButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGuajilloBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRmmStone(on root: SCNNode) {
        if root.childNode(withName: "htRmmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmmStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGuajilloBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRmmSoil(on root: SCNNode) {
        if root.childNode(withName: "htRmmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmmSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGuajilloBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRmmCloth(on root: SCNNode) {
        if root.childNode(withName: "htRmmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmmCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGuajilloBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRmmBase(on root: SCNNode) {
        if root.childNode(withName: "htRmmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmmBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGuajilloBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRmmShadow(on root: SCNNode) {
        if root.childNode(withName: "htRmmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmmShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGuajilloBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGuajilloBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
