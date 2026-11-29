import SceneKit
import UIKit

/// Soft HT SoftSafetyCableAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSafetyCableAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOABlooms(on: root)
        addEOAStems(on: root)
        addEOALeaves(on: root)
        addEOABees(on: root)
        addEOADew(on: root)
        addEOAGrass(on: root)
        addEOAButterfly(on: root)
        addEOAStone(on: root)
        addEOASoil(on: root)
        addEOACloth(on: root)
        addEOABase(on: root)
        addEOAShadow(on: root)
        polishSoftSafetyCableAirMossCrestMaterials(on: root)
    }

    private static func addEOABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSafetyCableAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOAStems(on root: SCNNode) {
        if root.childNode(withName: "htEOAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSafetyCableAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSafetyCableAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOABees(on root: SCNNode) {
        if root.childNode(withName: "htEOABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSafetyCableAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOADew(on root: SCNNode) {
        if root.childNode(withName: "htEOADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSafetyCableAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSafetyCableAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSafetyCableAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOAStone(on root: SCNNode) {
        if root.childNode(withName: "htEOAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSafetyCableAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOASoil(on root: SCNNode) {
        if root.childNode(withName: "htEOASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSafetyCableAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOACloth(on root: SCNNode) {
        if root.childNode(withName: "htEOACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSafetyCableAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOABase(on root: SCNNode) {
        if root.childNode(withName: "htEOABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSafetyCableAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSafetyCableAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSafetyCableAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
