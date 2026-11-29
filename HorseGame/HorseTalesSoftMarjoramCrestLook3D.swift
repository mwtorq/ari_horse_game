import SceneKit
import UIKit

/// Soft HT SoftMarjoramCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarjoramCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMrjBlooms(on: root)
        addMrjStems(on: root)
        addMrjLeaves(on: root)
        addMrjBees(on: root)
        addMrjDew(on: root)
        addMrjGrass(on: root)
        addMrjButterfly(on: root)
        addMrjStone(on: root)
        addMrjSoil(on: root)
        addMrjCloth(on: root)
        addMrjBase(on: root)
        addMrjShadow(on: root)
        polishSoftMarjoramCrestMaterials(on: root)
    }

    private static func addMrjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMrjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarjoramCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMrjStems(on root: SCNNode) {
        if root.childNode(withName: "htMrjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarjoramCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMrjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMrjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarjoramCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMrjBees(on root: SCNNode) {
        if root.childNode(withName: "htMrjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarjoramCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMrjDew(on root: SCNNode) {
        if root.childNode(withName: "htMrjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarjoramCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMrjGrass(on root: SCNNode) {
        if root.childNode(withName: "htMrjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarjoramCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMrjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMrjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarjoramCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMrjStone(on root: SCNNode) {
        if root.childNode(withName: "htMrjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarjoramCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMrjSoil(on root: SCNNode) {
        if root.childNode(withName: "htMrjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarjoramCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMrjCloth(on root: SCNNode) {
        if root.childNode(withName: "htMrjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarjoramCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMrjBase(on root: SCNNode) {
        if root.childNode(withName: "htMrjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarjoramCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMrjShadow(on root: SCNNode) {
        if root.childNode(withName: "htMrjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarjoramCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarjoramCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
