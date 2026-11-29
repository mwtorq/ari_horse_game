import SceneKit
import UIKit

/// Soft HT SoftMolassesJugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMolassesJugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSTBlooms(on: root)
        addBSTStems(on: root)
        addBSTLeaves(on: root)
        addBSTBees(on: root)
        addBSTDew(on: root)
        addBSTGrass(on: root)
        addBSTButterfly(on: root)
        addBSTStone(on: root)
        addBSTSoil(on: root)
        addBSTCloth(on: root)
        addBSTBase(on: root)
        addBSTShadow(on: root)
        polishSoftMolassesJugMossCrestMaterials(on: root)
    }

    private static func addBSTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMolassesJugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSTStems(on root: SCNNode) {
        if root.childNode(withName: "htBSTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMolassesJugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMolassesJugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSTBees(on root: SCNNode) {
        if root.childNode(withName: "htBSTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMolassesJugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSTDew(on root: SCNNode) {
        if root.childNode(withName: "htBSTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMolassesJugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMolassesJugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMolassesJugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSTStone(on root: SCNNode) {
        if root.childNode(withName: "htBSTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMolassesJugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMolassesJugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMolassesJugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSTBase(on root: SCNNode) {
        if root.childNode(withName: "htBSTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMolassesJugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMolassesJugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMolassesJugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
