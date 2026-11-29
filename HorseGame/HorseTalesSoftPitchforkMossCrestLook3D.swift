import SceneKit
import UIKit

/// Soft HT SoftPitchforkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPitchforkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATQBlooms(on: root)
        addATQStems(on: root)
        addATQLeaves(on: root)
        addATQBees(on: root)
        addATQDew(on: root)
        addATQGrass(on: root)
        addATQButterfly(on: root)
        addATQStone(on: root)
        addATQSoil(on: root)
        addATQCloth(on: root)
        addATQBase(on: root)
        addATQShadow(on: root)
        polishSoftPitchforkMossCrestMaterials(on: root)
    }

    private static func addATQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPitchforkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATQStems(on root: SCNNode) {
        if root.childNode(withName: "htATQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPitchforkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPitchforkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATQBees(on root: SCNNode) {
        if root.childNode(withName: "htATQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPitchforkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATQDew(on root: SCNNode) {
        if root.childNode(withName: "htATQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPitchforkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATQGrass(on root: SCNNode) {
        if root.childNode(withName: "htATQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPitchforkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPitchforkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATQStone(on root: SCNNode) {
        if root.childNode(withName: "htATQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPitchforkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATQSoil(on root: SCNNode) {
        if root.childNode(withName: "htATQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPitchforkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATQCloth(on root: SCNNode) {
        if root.childNode(withName: "htATQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPitchforkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATQBase(on root: SCNNode) {
        if root.childNode(withName: "htATQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPitchforkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATQShadow(on root: SCNNode) {
        if root.childNode(withName: "htATQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPitchforkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPitchforkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
