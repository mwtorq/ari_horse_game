import SceneKit
import UIKit

/// Soft HT SoftCreekBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCreekBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCrjBlooms(on: root)
        addCrjStems(on: root)
        addCrjLeaves(on: root)
        addCrjBees(on: root)
        addCrjDew(on: root)
        addCrjGrass(on: root)
        addCrjButterfly(on: root)
        addCrjStone(on: root)
        addCrjSoil(on: root)
        addCrjCloth(on: root)
        addCrjBase(on: root)
        addCrjShadow(on: root)
        polishSoftCreekBlazingCrestMaterials(on: root)
    }

    private static func addCrjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCrjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCreekBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrjStems(on root: SCNNode) {
        if root.childNode(withName: "htCrjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCreekBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCrjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCreekBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCrjBees(on root: SCNNode) {
        if root.childNode(withName: "htCrjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCreekBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrjDew(on root: SCNNode) {
        if root.childNode(withName: "htCrjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCreekBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCrjGrass(on root: SCNNode) {
        if root.childNode(withName: "htCrjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCreekBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCrjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCrjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCreekBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrjStone(on root: SCNNode) {
        if root.childNode(withName: "htCrjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCreekBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrjSoil(on root: SCNNode) {
        if root.childNode(withName: "htCrjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreekBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrjCloth(on root: SCNNode) {
        if root.childNode(withName: "htCrjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreekBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrjBase(on root: SCNNode) {
        if root.childNode(withName: "htCrjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreekBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrjShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreekBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCreekBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
