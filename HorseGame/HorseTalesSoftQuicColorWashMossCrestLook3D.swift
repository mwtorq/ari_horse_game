import SceneKit
import UIKit

/// Soft HT SoftQuicColorWashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuicColorWashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSTBlooms(on: root)
        addFSTStems(on: root)
        addFSTLeaves(on: root)
        addFSTBees(on: root)
        addFSTDew(on: root)
        addFSTGrass(on: root)
        addFSTButterfly(on: root)
        addFSTStone(on: root)
        addFSTSoil(on: root)
        addFSTCloth(on: root)
        addFSTBase(on: root)
        addFSTShadow(on: root)
        polishSoftQuicColorWashMossCrestMaterials(on: root)
    }

    private static func addFSTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuicColorWashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSTStems(on root: SCNNode) {
        if root.childNode(withName: "htFSTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuicColorWashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuicColorWashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSTBees(on root: SCNNode) {
        if root.childNode(withName: "htFSTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuicColorWashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSTDew(on root: SCNNode) {
        if root.childNode(withName: "htFSTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuicColorWashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuicColorWashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuicColorWashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSTStone(on root: SCNNode) {
        if root.childNode(withName: "htFSTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuicColorWashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softQuicColorWashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softQuicColorWashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSTBase(on root: SCNNode) {
        if root.childNode(withName: "htFSTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softQuicColorWashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softQuicColorWashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuicColorWashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
