import SceneKit
import UIKit

/// Soft HT SoftSwivelAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwivelAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENHBlooms(on: root)
        addENHStems(on: root)
        addENHLeaves(on: root)
        addENHBees(on: root)
        addENHDew(on: root)
        addENHGrass(on: root)
        addENHButterfly(on: root)
        addENHStone(on: root)
        addENHSoil(on: root)
        addENHCloth(on: root)
        addENHBase(on: root)
        addENHShadow(on: root)
        polishSoftSwivelAirMossCrestMaterials(on: root)
    }

    private static func addENHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwivelAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENHStems(on root: SCNNode) {
        if root.childNode(withName: "htENHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwivelAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwivelAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENHBees(on root: SCNNode) {
        if root.childNode(withName: "htENHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwivelAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENHDew(on root: SCNNode) {
        if root.childNode(withName: "htENHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwivelAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENHGrass(on root: SCNNode) {
        if root.childNode(withName: "htENHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwivelAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwivelAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENHStone(on root: SCNNode) {
        if root.childNode(withName: "htENHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwivelAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENHSoil(on root: SCNNode) {
        if root.childNode(withName: "htENHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSwivelAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENHCloth(on root: SCNNode) {
        if root.childNode(withName: "htENHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSwivelAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENHBase(on root: SCNNode) {
        if root.childNode(withName: "htENHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSwivelAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENHShadow(on root: SCNNode) {
        if root.childNode(withName: "htENHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSwivelAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwivelAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
