import SceneKit
import UIKit

/// Soft HT SoftGazziModenaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGazziModenaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQPBlooms(on: root)
        addBQPStems(on: root)
        addBQPLeaves(on: root)
        addBQPBees(on: root)
        addBQPDew(on: root)
        addBQPGrass(on: root)
        addBQPButterfly(on: root)
        addBQPStone(on: root)
        addBQPSoil(on: root)
        addBQPCloth(on: root)
        addBQPBase(on: root)
        addBQPShadow(on: root)
        polishSoftGazziModenaMossCrestMaterials(on: root)
    }

    private static func addBQPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGazziModenaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQPStems(on root: SCNNode) {
        if root.childNode(withName: "htBQPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGazziModenaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGazziModenaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQPBees(on root: SCNNode) {
        if root.childNode(withName: "htBQPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGazziModenaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQPDew(on root: SCNNode) {
        if root.childNode(withName: "htBQPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGazziModenaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGazziModenaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGazziModenaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQPStone(on root: SCNNode) {
        if root.childNode(withName: "htBQPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGazziModenaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGazziModenaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGazziModenaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQPBase(on root: SCNNode) {
        if root.childNode(withName: "htBQPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGazziModenaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGazziModenaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGazziModenaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
