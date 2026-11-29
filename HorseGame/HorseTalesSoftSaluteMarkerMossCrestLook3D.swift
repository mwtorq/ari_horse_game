import SceneKit
import UIKit

/// Soft HT SoftSaluteMarkerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaluteMarkerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOTBlooms(on: root)
        addFOTStems(on: root)
        addFOTLeaves(on: root)
        addFOTBees(on: root)
        addFOTDew(on: root)
        addFOTGrass(on: root)
        addFOTButterfly(on: root)
        addFOTStone(on: root)
        addFOTSoil(on: root)
        addFOTCloth(on: root)
        addFOTBase(on: root)
        addFOTShadow(on: root)
        polishSoftSaluteMarkerMossCrestMaterials(on: root)
    }

    private static func addFOTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaluteMarkerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOTStems(on root: SCNNode) {
        if root.childNode(withName: "htFOTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaluteMarkerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaluteMarkerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOTBees(on root: SCNNode) {
        if root.childNode(withName: "htFOTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaluteMarkerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOTDew(on root: SCNNode) {
        if root.childNode(withName: "htFOTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaluteMarkerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaluteMarkerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaluteMarkerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOTStone(on root: SCNNode) {
        if root.childNode(withName: "htFOTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaluteMarkerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaluteMarkerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaluteMarkerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOTBase(on root: SCNNode) {
        if root.childNode(withName: "htFOTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaluteMarkerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaluteMarkerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaluteMarkerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
