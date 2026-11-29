import SceneKit
import UIKit

/// Soft HT SoftMarjoram accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarjoramLook3D {

    static func applyAll(on root: SCNNode) {
        addSmjBlooms(on: root)
        addSmjStems(on: root)
        addSmjLeaves(on: root)
        addSmjBees(on: root)
        addSmjDew(on: root)
        addSmjGrass(on: root)
        addSmjButterfly(on: root)
        addSmjStone(on: root)
        addSmjSoil(on: root)
        addSmjCloth(on: root)
        addSmjBase(on: root)
        addSmjShadow(on: root)
        polishSoftMarjoramMaterials(on: root)
    }

    private static func addSmjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmjBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarjoramBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmjStems(on root: SCNNode) {
        if root.childNode(withName: "htSmjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmjStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarjoramStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmjLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarjoramLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmjBees(on root: SCNNode) {
        if root.childNode(withName: "htSmjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmjBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarjoramBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmjDew(on root: SCNNode) {
        if root.childNode(withName: "htSmjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmjDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarjoramDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmjGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmjGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarjoramGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmjButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarjoramButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmjStone(on root: SCNNode) {
        if root.childNode(withName: "htSmjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmjStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarjoramStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmjSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmjSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMarjoramSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmjCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmjCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMarjoramCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmjBase(on root: SCNNode) {
        if root.childNode(withName: "htSmjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmjBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMarjoramBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmjShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmjShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMarjoramShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarjoramMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
