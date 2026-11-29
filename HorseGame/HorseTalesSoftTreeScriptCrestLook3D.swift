import SceneKit
import UIKit

/// Soft HT SoftTreeScriptCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTreeScriptCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTrwBlooms(on: root)
        addTrwStems(on: root)
        addTrwLeaves(on: root)
        addTrwBees(on: root)
        addTrwDew(on: root)
        addTrwGrass(on: root)
        addTrwButterfly(on: root)
        addTrwStone(on: root)
        addTrwSoil(on: root)
        addTrwCloth(on: root)
        addTrwBase(on: root)
        addTrwShadow(on: root)
        polishSoftTreeScriptCrestMaterials(on: root)
    }

    private static func addTrwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTreeScriptCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrwStems(on root: SCNNode) {
        if root.childNode(withName: "htTrwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTreeScriptCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTreeScriptCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrwBees(on root: SCNNode) {
        if root.childNode(withName: "htTrwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTreeScriptCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrwDew(on root: SCNNode) {
        if root.childNode(withName: "htTrwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTreeScriptCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrwGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTreeScriptCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTreeScriptCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrwStone(on root: SCNNode) {
        if root.childNode(withName: "htTrwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTreeScriptCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrwSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreeScriptCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrwCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreeScriptCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrwBase(on root: SCNNode) {
        if root.childNode(withName: "htTrwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreeScriptCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrwShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreeScriptCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTreeScriptCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
