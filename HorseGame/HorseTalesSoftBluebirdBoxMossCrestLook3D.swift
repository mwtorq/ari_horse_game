import SceneKit
import UIKit

/// Soft HT SoftBluebirdBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBluebirdBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHABlooms(on: root)
        addBHAStems(on: root)
        addBHALeaves(on: root)
        addBHABees(on: root)
        addBHADew(on: root)
        addBHAGrass(on: root)
        addBHAButterfly(on: root)
        addBHAStone(on: root)
        addBHASoil(on: root)
        addBHACloth(on: root)
        addBHABase(on: root)
        addBHAShadow(on: root)
        polishSoftBluebirdBoxMossCrestMaterials(on: root)
    }

    private static func addBHABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBluebirdBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHAStems(on root: SCNNode) {
        if root.childNode(withName: "htBHAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBluebirdBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBluebirdBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHABees(on root: SCNNode) {
        if root.childNode(withName: "htBHABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBluebirdBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHADew(on root: SCNNode) {
        if root.childNode(withName: "htBHADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBluebirdBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBluebirdBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBluebirdBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHAStone(on root: SCNNode) {
        if root.childNode(withName: "htBHAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBluebirdBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHASoil(on root: SCNNode) {
        if root.childNode(withName: "htBHASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBluebirdBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHACloth(on root: SCNNode) {
        if root.childNode(withName: "htBHACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBluebirdBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHABase(on root: SCNNode) {
        if root.childNode(withName: "htBHABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBluebirdBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBluebirdBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBluebirdBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
