import SceneKit
import UIKit

/// Soft HT SoftFresnoChiliCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFresnoChiliCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDmmBlooms(on: root)
        addDmmStems(on: root)
        addDmmLeaves(on: root)
        addDmmBees(on: root)
        addDmmDew(on: root)
        addDmmGrass(on: root)
        addDmmButterfly(on: root)
        addDmmStone(on: root)
        addDmmSoil(on: root)
        addDmmCloth(on: root)
        addDmmBase(on: root)
        addDmmShadow(on: root)
        polishSoftFresnoChiliCrestMaterials(on: root)
    }

    private static func addDmmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDmmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmmBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFresnoChiliCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmmStems(on root: SCNNode) {
        if root.childNode(withName: "htDmmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmmStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFresnoChiliCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDmmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDmmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmmLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFresnoChiliCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDmmBees(on root: SCNNode) {
        if root.childNode(withName: "htDmmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmmBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFresnoChiliCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmmDew(on root: SCNNode) {
        if root.childNode(withName: "htDmmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmmDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFresnoChiliCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDmmGrass(on root: SCNNode) {
        if root.childNode(withName: "htDmmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmmGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFresnoChiliCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDmmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDmmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmmButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFresnoChiliCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmmStone(on root: SCNNode) {
        if root.childNode(withName: "htDmmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmmStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFresnoChiliCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDmmSoil(on root: SCNNode) {
        if root.childNode(withName: "htDmmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmmSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFresnoChiliCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmmCloth(on root: SCNNode) {
        if root.childNode(withName: "htDmmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmmCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFresnoChiliCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmmBase(on root: SCNNode) {
        if root.childNode(withName: "htDmmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmmBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFresnoChiliCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmmShadow(on root: SCNNode) {
        if root.childNode(withName: "htDmmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmmShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFresnoChiliCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFresnoChiliCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
