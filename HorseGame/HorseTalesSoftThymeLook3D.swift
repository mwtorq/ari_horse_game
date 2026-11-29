import SceneKit
import UIKit

/// Soft HT SoftThyme accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThymeLook3D {

    static func applyAll(on root: SCNNode) {
        addThmBlooms(on: root)
        addThmStems(on: root)
        addThmLeaves(on: root)
        addThmBees(on: root)
        addThmDew(on: root)
        addThmGrass(on: root)
        addThmButterfly(on: root)
        addThmStone(on: root)
        addThmSoil(on: root)
        addThmCloth(on: root)
        addThmBase(on: root)
        addThmShadow(on: root)
        polishSoftThymeMaterials(on: root)
    }

    private static func addThmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htThmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softThymeBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThmStems(on root: SCNNode) {
        if root.childNode(withName: "htThmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softThymeStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htThmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softThymeLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addThmBees(on root: SCNNode) {
        if root.childNode(withName: "htThmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softThymeBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThmDew(on root: SCNNode) {
        if root.childNode(withName: "htThmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softThymeDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addThmGrass(on root: SCNNode) {
        if root.childNode(withName: "htThmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softThymeGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addThmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htThmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softThymeButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThmStone(on root: SCNNode) {
        if root.childNode(withName: "htThmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softThymeStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThmSoil(on root: SCNNode) {
        if root.childNode(withName: "htThmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThymeSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThmCloth(on root: SCNNode) {
        if root.childNode(withName: "htThmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThymeCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThmBase(on root: SCNNode) {
        if root.childNode(withName: "htThmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThymeBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThmShadow(on root: SCNNode) {
        if root.childNode(withName: "htThmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThymeShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThymeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
