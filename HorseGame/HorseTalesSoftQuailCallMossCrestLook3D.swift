import SceneKit
import UIKit

/// Soft HT SoftQuailCallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuailCallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNABlooms(on: root)
        addBNAStems(on: root)
        addBNALeaves(on: root)
        addBNABees(on: root)
        addBNADew(on: root)
        addBNAGrass(on: root)
        addBNAButterfly(on: root)
        addBNAStone(on: root)
        addBNASoil(on: root)
        addBNACloth(on: root)
        addBNABase(on: root)
        addBNAShadow(on: root)
        polishSoftQuailCallMossCrestMaterials(on: root)
    }

    private static func addBNABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuailCallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNAStems(on root: SCNNode) {
        if root.childNode(withName: "htBNAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuailCallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuailCallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNABees(on root: SCNNode) {
        if root.childNode(withName: "htBNABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuailCallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNADew(on root: SCNNode) {
        if root.childNode(withName: "htBNADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuailCallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuailCallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuailCallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNAStone(on root: SCNNode) {
        if root.childNode(withName: "htBNAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuailCallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNASoil(on root: SCNNode) {
        if root.childNode(withName: "htBNASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuailCallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNACloth(on root: SCNNode) {
        if root.childNode(withName: "htBNACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuailCallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNABase(on root: SCNNode) {
        if root.childNode(withName: "htBNABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuailCallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuailCallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuailCallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
