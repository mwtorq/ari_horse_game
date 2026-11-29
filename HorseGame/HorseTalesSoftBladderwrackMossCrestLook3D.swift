import SceneKit
import UIKit

/// Soft HT SoftBladderwrackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBladderwrackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXejBlooms(on: root)
        addXejStems(on: root)
        addXejLeaves(on: root)
        addXejBees(on: root)
        addXejDew(on: root)
        addXejGrass(on: root)
        addXejButterfly(on: root)
        addXejStone(on: root)
        addXejSoil(on: root)
        addXejCloth(on: root)
        addXejBase(on: root)
        addXejShadow(on: root)
        polishSoftBladderwrackMossCrestMaterials(on: root)
    }

    private static func addXejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXejBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBladderwrackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXejStems(on root: SCNNode) {
        if root.childNode(withName: "htXejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXejStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBladderwrackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXejLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBladderwrackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXejBees(on root: SCNNode) {
        if root.childNode(withName: "htXejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXejBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBladderwrackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXejDew(on root: SCNNode) {
        if root.childNode(withName: "htXejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXejDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBladderwrackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXejGrass(on root: SCNNode) {
        if root.childNode(withName: "htXejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXejGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBladderwrackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXejButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBladderwrackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXejStone(on root: SCNNode) {
        if root.childNode(withName: "htXejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXejStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBladderwrackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXejSoil(on root: SCNNode) {
        if root.childNode(withName: "htXejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXejSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBladderwrackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXejCloth(on root: SCNNode) {
        if root.childNode(withName: "htXejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXejCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBladderwrackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXejBase(on root: SCNNode) {
        if root.childNode(withName: "htXejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXejBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBladderwrackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXejShadow(on root: SCNNode) {
        if root.childNode(withName: "htXejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXejShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBladderwrackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBladderwrackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
