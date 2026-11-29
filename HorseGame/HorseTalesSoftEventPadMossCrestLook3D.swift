import SceneKit
import UIKit

/// Soft HT SoftEventPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEventPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUABlooms(on: root)
        addBUAStems(on: root)
        addBUALeaves(on: root)
        addBUABees(on: root)
        addBUADew(on: root)
        addBUAGrass(on: root)
        addBUAButterfly(on: root)
        addBUAStone(on: root)
        addBUASoil(on: root)
        addBUACloth(on: root)
        addBUABase(on: root)
        addBUAShadow(on: root)
        polishSoftEventPadMossCrestMaterials(on: root)
    }

    private static func addBUABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUABlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEventPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUAStems(on root: SCNNode) {
        if root.childNode(withName: "htBUAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUAStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEventPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUALeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEventPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUABees(on root: SCNNode) {
        if root.childNode(withName: "htBUABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUABees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEventPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUADew(on root: SCNNode) {
        if root.childNode(withName: "htBUADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUADew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEventPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUAGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEventPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUAButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEventPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUAStone(on root: SCNNode) {
        if root.childNode(withName: "htBUAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUAStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEventPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUASoil(on root: SCNNode) {
        if root.childNode(withName: "htBUASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUASoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEventPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUACloth(on root: SCNNode) {
        if root.childNode(withName: "htBUACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUACloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEventPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUABase(on root: SCNNode) {
        if root.childNode(withName: "htBUABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUABase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEventPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUAShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEventPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEventPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
