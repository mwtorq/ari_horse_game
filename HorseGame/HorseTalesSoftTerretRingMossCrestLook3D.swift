import SceneKit
import UIKit

/// Soft HT SoftTerretRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTerretRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXTBlooms(on: root)
        addBXTStems(on: root)
        addBXTLeaves(on: root)
        addBXTBees(on: root)
        addBXTDew(on: root)
        addBXTGrass(on: root)
        addBXTButterfly(on: root)
        addBXTStone(on: root)
        addBXTSoil(on: root)
        addBXTCloth(on: root)
        addBXTBase(on: root)
        addBXTShadow(on: root)
        polishSoftTerretRingMossCrestMaterials(on: root)
    }

    private static func addBXTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXTBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTerretRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXTStems(on root: SCNNode) {
        if root.childNode(withName: "htBXTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXTStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTerretRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXTLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTerretRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXTBees(on root: SCNNode) {
        if root.childNode(withName: "htBXTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXTBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTerretRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXTDew(on root: SCNNode) {
        if root.childNode(withName: "htBXTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXTDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTerretRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXTGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTerretRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXTButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTerretRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXTStone(on root: SCNNode) {
        if root.childNode(withName: "htBXTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXTStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTerretRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXTSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTerretRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXTCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTerretRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXTBase(on root: SCNNode) {
        if root.childNode(withName: "htBXTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXTBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTerretRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXTShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTerretRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTerretRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
