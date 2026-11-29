import SceneKit
import UIKit

/// Soft HT SoftBullThistle accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBullThistleLook3D {

    static func applyAll(on root: SCNNode) {
        addBthBlooms(on: root)
        addBthStems(on: root)
        addBthLeaves(on: root)
        addBthBees(on: root)
        addBthDew(on: root)
        addBthGrass(on: root)
        addBthButterfly(on: root)
        addBthStone(on: root)
        addBthSoil(on: root)
        addBthCloth(on: root)
        addBthBase(on: root)
        addBthShadow(on: root)
        polishSoftBullThistleMaterials(on: root)
    }

    private static func addBthBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBthBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBthBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBullThistleBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBthStems(on root: SCNNode) {
        if root.childNode(withName: "htBthStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBthStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBullThistleStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBthLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBthLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBthLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBullThistleLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBthBees(on root: SCNNode) {
        if root.childNode(withName: "htBthBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBthBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBullThistleBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBthDew(on root: SCNNode) {
        if root.childNode(withName: "htBthDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBthDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBullThistleDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBthGrass(on root: SCNNode) {
        if root.childNode(withName: "htBthGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBthGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBullThistleGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBthButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBthButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBthButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBullThistleButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBthStone(on root: SCNNode) {
        if root.childNode(withName: "htBthStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBthStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBullThistleStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBthSoil(on root: SCNNode) {
        if root.childNode(withName: "htBthSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBthSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBullThistleSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBthCloth(on root: SCNNode) {
        if root.childNode(withName: "htBthCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBthCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBullThistleCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBthBase(on root: SCNNode) {
        if root.childNode(withName: "htBthBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBthBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBullThistleBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBthShadow(on root: SCNNode) {
        if root.childNode(withName: "htBthShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBthShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBullThistleShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBullThistleMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
