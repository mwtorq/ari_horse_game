import SceneKit
import UIKit

/// Soft HT SoftChipBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChipBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHQBlooms(on: root)
        addDHQStems(on: root)
        addDHQLeaves(on: root)
        addDHQBees(on: root)
        addDHQDew(on: root)
        addDHQGrass(on: root)
        addDHQButterfly(on: root)
        addDHQStone(on: root)
        addDHQSoil(on: root)
        addDHQCloth(on: root)
        addDHQBase(on: root)
        addDHQShadow(on: root)
        polishSoftChipBrushMossCrestMaterials(on: root)
    }

    private static func addDHQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChipBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHQStems(on root: SCNNode) {
        if root.childNode(withName: "htDHQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChipBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChipBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHQBees(on root: SCNNode) {
        if root.childNode(withName: "htDHQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChipBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHQDew(on root: SCNNode) {
        if root.childNode(withName: "htDHQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChipBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChipBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChipBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHQStone(on root: SCNNode) {
        if root.childNode(withName: "htDHQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChipBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHQBase(on root: SCNNode) {
        if root.childNode(withName: "htDHQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChipBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
