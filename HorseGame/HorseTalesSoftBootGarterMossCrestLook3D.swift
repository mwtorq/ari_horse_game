import SceneKit
import UIKit

/// Soft HT SoftBootGarterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootGarterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFABlooms(on: root)
        addBFAStems(on: root)
        addBFALeaves(on: root)
        addBFABees(on: root)
        addBFADew(on: root)
        addBFAGrass(on: root)
        addBFAButterfly(on: root)
        addBFAStone(on: root)
        addBFASoil(on: root)
        addBFACloth(on: root)
        addBFABase(on: root)
        addBFAShadow(on: root)
        polishSoftBootGarterMossCrestMaterials(on: root)
    }

    private static func addBFABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootGarterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFAStems(on root: SCNNode) {
        if root.childNode(withName: "htBFAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootGarterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootGarterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFABees(on root: SCNNode) {
        if root.childNode(withName: "htBFABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootGarterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFADew(on root: SCNNode) {
        if root.childNode(withName: "htBFADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootGarterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootGarterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootGarterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFAStone(on root: SCNNode) {
        if root.childNode(withName: "htBFAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootGarterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFASoil(on root: SCNNode) {
        if root.childNode(withName: "htBFASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootGarterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFACloth(on root: SCNNode) {
        if root.childNode(withName: "htBFACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootGarterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFABase(on root: SCNNode) {
        if root.childNode(withName: "htBFABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootGarterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootGarterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootGarterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
