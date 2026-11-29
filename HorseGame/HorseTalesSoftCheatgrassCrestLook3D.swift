import SceneKit
import UIKit

/// Soft HT SoftCheatgrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCheatgrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addChtBlooms(on: root)
        addChtStems(on: root)
        addChtLeaves(on: root)
        addChtBees(on: root)
        addChtDew(on: root)
        addChtGrass(on: root)
        addChtButterfly(on: root)
        addChtStone(on: root)
        addChtSoil(on: root)
        addChtCloth(on: root)
        addChtBase(on: root)
        addChtShadow(on: root)
        polishSoftCheatgrassCrestMaterials(on: root)
    }

    private static func addChtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChtBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCheatgrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChtStems(on root: SCNNode) {
        if root.childNode(withName: "htChtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChtStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCheatgrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChtLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCheatgrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChtBees(on root: SCNNode) {
        if root.childNode(withName: "htChtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChtBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCheatgrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChtDew(on root: SCNNode) {
        if root.childNode(withName: "htChtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChtDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCheatgrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChtGrass(on root: SCNNode) {
        if root.childNode(withName: "htChtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChtGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCheatgrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChtButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCheatgrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChtStone(on root: SCNNode) {
        if root.childNode(withName: "htChtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChtStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCheatgrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChtSoil(on root: SCNNode) {
        if root.childNode(withName: "htChtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChtSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCheatgrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChtCloth(on root: SCNNode) {
        if root.childNode(withName: "htChtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChtCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCheatgrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChtBase(on root: SCNNode) {
        if root.childNode(withName: "htChtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChtBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCheatgrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChtShadow(on root: SCNNode) {
        if root.childNode(withName: "htChtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChtShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCheatgrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCheatgrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
