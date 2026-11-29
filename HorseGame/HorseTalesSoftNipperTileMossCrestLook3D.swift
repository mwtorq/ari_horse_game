import SceneKit
import UIKit

/// Soft HT SoftNipperTileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNipperTileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGTBlooms(on: root)
        addDGTStems(on: root)
        addDGTLeaves(on: root)
        addDGTBees(on: root)
        addDGTDew(on: root)
        addDGTGrass(on: root)
        addDGTButterfly(on: root)
        addDGTStone(on: root)
        addDGTSoil(on: root)
        addDGTCloth(on: root)
        addDGTBase(on: root)
        addDGTShadow(on: root)
        polishSoftNipperTileMossCrestMaterials(on: root)
    }

    private static func addDGTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNipperTileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGTStems(on root: SCNNode) {
        if root.childNode(withName: "htDGTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNipperTileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNipperTileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGTBees(on root: SCNNode) {
        if root.childNode(withName: "htDGTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNipperTileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGTDew(on root: SCNNode) {
        if root.childNode(withName: "htDGTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNipperTileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNipperTileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNipperTileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGTStone(on root: SCNNode) {
        if root.childNode(withName: "htDGTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNipperTileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNipperTileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNipperTileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGTBase(on root: SCNNode) {
        if root.childNode(withName: "htDGTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNipperTileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNipperTileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNipperTileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
