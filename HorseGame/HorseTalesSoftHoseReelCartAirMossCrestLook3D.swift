import SceneKit
import UIKit

/// Soft HT SoftHoseReelCartAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoseReelCartAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOBBlooms(on: root)
        addEOBStems(on: root)
        addEOBLeaves(on: root)
        addEOBBees(on: root)
        addEOBDew(on: root)
        addEOBGrass(on: root)
        addEOBButterfly(on: root)
        addEOBStone(on: root)
        addEOBSoil(on: root)
        addEOBCloth(on: root)
        addEOBBase(on: root)
        addEOBShadow(on: root)
        polishSoftHoseReelCartAirMossCrestMaterials(on: root)
    }

    private static func addEOBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoseReelCartAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOBStems(on root: SCNNode) {
        if root.childNode(withName: "htEOBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoseReelCartAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoseReelCartAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOBBees(on root: SCNNode) {
        if root.childNode(withName: "htEOBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoseReelCartAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOBDew(on root: SCNNode) {
        if root.childNode(withName: "htEOBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoseReelCartAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoseReelCartAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoseReelCartAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOBStone(on root: SCNNode) {
        if root.childNode(withName: "htEOBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoseReelCartAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoseReelCartAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoseReelCartAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOBBase(on root: SCNNode) {
        if root.childNode(withName: "htEOBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoseReelCartAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoseReelCartAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoseReelCartAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
