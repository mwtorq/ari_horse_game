import SceneKit
import UIKit

/// Soft HT SoftLegWrapFlyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLegWrapFlyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGTBlooms(on: root)
        addFGTStems(on: root)
        addFGTLeaves(on: root)
        addFGTBees(on: root)
        addFGTDew(on: root)
        addFGTGrass(on: root)
        addFGTButterfly(on: root)
        addFGTStone(on: root)
        addFGTSoil(on: root)
        addFGTCloth(on: root)
        addFGTBase(on: root)
        addFGTShadow(on: root)
        polishSoftLegWrapFlyMossCrestMaterials(on: root)
    }

    private static func addFGTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLegWrapFlyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGTStems(on root: SCNNode) {
        if root.childNode(withName: "htFGTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLegWrapFlyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLegWrapFlyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGTBees(on root: SCNNode) {
        if root.childNode(withName: "htFGTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLegWrapFlyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGTDew(on root: SCNNode) {
        if root.childNode(withName: "htFGTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLegWrapFlyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLegWrapFlyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLegWrapFlyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGTStone(on root: SCNNode) {
        if root.childNode(withName: "htFGTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLegWrapFlyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLegWrapFlyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLegWrapFlyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGTBase(on root: SCNNode) {
        if root.childNode(withName: "htFGTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLegWrapFlyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLegWrapFlyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLegWrapFlyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
