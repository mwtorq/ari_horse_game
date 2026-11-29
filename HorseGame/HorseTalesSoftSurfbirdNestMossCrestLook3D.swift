import SceneKit
import UIKit

/// Soft HT SoftSurfbirdNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSurfbirdNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMMBlooms(on: root)
        addBMMStems(on: root)
        addBMMLeaves(on: root)
        addBMMBees(on: root)
        addBMMDew(on: root)
        addBMMGrass(on: root)
        addBMMButterfly(on: root)
        addBMMStone(on: root)
        addBMMSoil(on: root)
        addBMMCloth(on: root)
        addBMMBase(on: root)
        addBMMShadow(on: root)
        polishSoftSurfbirdNestMossCrestMaterials(on: root)
    }

    private static func addBMMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMMBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSurfbirdNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMMStems(on root: SCNNode) {
        if root.childNode(withName: "htBMMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMMStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSurfbirdNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMMLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSurfbirdNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMMBees(on root: SCNNode) {
        if root.childNode(withName: "htBMMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMMBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSurfbirdNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMMDew(on root: SCNNode) {
        if root.childNode(withName: "htBMMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMMDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSurfbirdNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMMGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSurfbirdNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMMButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSurfbirdNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMMStone(on root: SCNNode) {
        if root.childNode(withName: "htBMMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMMStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSurfbirdNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMMSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSurfbirdNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMMCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSurfbirdNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMMBase(on root: SCNNode) {
        if root.childNode(withName: "htBMMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMMBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSurfbirdNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMMShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSurfbirdNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSurfbirdNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
