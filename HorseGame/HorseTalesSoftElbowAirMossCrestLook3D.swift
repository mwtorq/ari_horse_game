import SceneKit
import UIKit

/// Soft HT SoftElbowAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElbowAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMVBlooms(on: root)
        addEMVStems(on: root)
        addEMVLeaves(on: root)
        addEMVBees(on: root)
        addEMVDew(on: root)
        addEMVGrass(on: root)
        addEMVButterfly(on: root)
        addEMVStone(on: root)
        addEMVSoil(on: root)
        addEMVCloth(on: root)
        addEMVBase(on: root)
        addEMVShadow(on: root)
        polishSoftElbowAirMossCrestMaterials(on: root)
    }

    private static func addEMVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softElbowAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMVStems(on root: SCNNode) {
        if root.childNode(withName: "htEMVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softElbowAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softElbowAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMVBees(on root: SCNNode) {
        if root.childNode(withName: "htEMVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softElbowAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMVDew(on root: SCNNode) {
        if root.childNode(withName: "htEMVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softElbowAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softElbowAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softElbowAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMVStone(on root: SCNNode) {
        if root.childNode(withName: "htEMVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softElbowAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softElbowAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softElbowAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMVBase(on root: SCNNode) {
        if root.childNode(withName: "htEMVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softElbowAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softElbowAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElbowAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
