import SceneKit
import UIKit

/// Soft HT SoftBrushPileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrushPileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOTBlooms(on: root)
        addDOTStems(on: root)
        addDOTLeaves(on: root)
        addDOTBees(on: root)
        addDOTDew(on: root)
        addDOTGrass(on: root)
        addDOTButterfly(on: root)
        addDOTStone(on: root)
        addDOTSoil(on: root)
        addDOTCloth(on: root)
        addDOTBase(on: root)
        addDOTShadow(on: root)
        polishSoftBrushPileMossCrestMaterials(on: root)
    }

    private static func addDOTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrushPileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOTStems(on root: SCNNode) {
        if root.childNode(withName: "htDOTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrushPileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrushPileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOTBees(on root: SCNNode) {
        if root.childNode(withName: "htDOTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrushPileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOTDew(on root: SCNNode) {
        if root.childNode(withName: "htDOTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrushPileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrushPileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrushPileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOTStone(on root: SCNNode) {
        if root.childNode(withName: "htDOTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrushPileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrushPileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrushPileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOTBase(on root: SCNNode) {
        if root.childNode(withName: "htDOTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrushPileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrushPileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrushPileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
