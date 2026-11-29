import SceneKit
import UIKit

/// Soft HT SoftCardinalSpikeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCardinalSpikeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCscBlooms(on: root)
        addCscStems(on: root)
        addCscLeaves(on: root)
        addCscBees(on: root)
        addCscDew(on: root)
        addCscGrass(on: root)
        addCscButterfly(on: root)
        addCscStone(on: root)
        addCscSoil(on: root)
        addCscCloth(on: root)
        addCscBase(on: root)
        addCscShadow(on: root)
        polishSoftCardinalSpikeCrestMaterials(on: root)
    }

    private static func addCscBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCscBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCscBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCardinalSpikeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCscStems(on root: SCNNode) {
        if root.childNode(withName: "htCscStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCscStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCardinalSpikeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCscLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCscLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCscLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCardinalSpikeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCscBees(on root: SCNNode) {
        if root.childNode(withName: "htCscBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCscBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCardinalSpikeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCscDew(on root: SCNNode) {
        if root.childNode(withName: "htCscDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCscDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCardinalSpikeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCscGrass(on root: SCNNode) {
        if root.childNode(withName: "htCscGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCscGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCardinalSpikeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCscButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCscButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCscButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCardinalSpikeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCscStone(on root: SCNNode) {
        if root.childNode(withName: "htCscStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCscStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCardinalSpikeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCscSoil(on root: SCNNode) {
        if root.childNode(withName: "htCscSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCscSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalSpikeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCscCloth(on root: SCNNode) {
        if root.childNode(withName: "htCscCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCscCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalSpikeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCscBase(on root: SCNNode) {
        if root.childNode(withName: "htCscBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCscBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalSpikeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCscShadow(on root: SCNNode) {
        if root.childNode(withName: "htCscShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCscShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalSpikeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCardinalSpikeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
