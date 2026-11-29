import SceneKit
import UIKit

/// Soft HT SoftStevia accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSteviaLook3D {

    static func applyAll(on root: SCNNode) {
        addStvBlooms(on: root)
        addStvStems(on: root)
        addStvLeaves(on: root)
        addStvBees(on: root)
        addStvDew(on: root)
        addStvGrass(on: root)
        addStvButterfly(on: root)
        addStvStone(on: root)
        addStvSoil(on: root)
        addStvCloth(on: root)
        addStvBase(on: root)
        addStvShadow(on: root)
        polishSoftSteviaMaterials(on: root)
    }

    private static func addStvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStvBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSteviaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStvStems(on root: SCNNode) {
        if root.childNode(withName: "htStvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStvStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSteviaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStvLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSteviaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStvBees(on root: SCNNode) {
        if root.childNode(withName: "htStvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStvBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSteviaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStvDew(on root: SCNNode) {
        if root.childNode(withName: "htStvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStvDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSteviaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStvGrass(on root: SCNNode) {
        if root.childNode(withName: "htStvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStvGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSteviaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStvButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSteviaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStvStone(on root: SCNNode) {
        if root.childNode(withName: "htStvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStvStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSteviaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStvSoil(on root: SCNNode) {
        if root.childNode(withName: "htStvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStvSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSteviaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStvCloth(on root: SCNNode) {
        if root.childNode(withName: "htStvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStvCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSteviaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStvBase(on root: SCNNode) {
        if root.childNode(withName: "htStvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStvBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSteviaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStvShadow(on root: SCNNode) {
        if root.childNode(withName: "htStvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStvShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSteviaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSteviaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
