import SceneKit
import UIKit

/// Soft HT SoftOleander accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOleanderLook3D {

    static func applyAll(on root: SCNNode) {
        addSolBlooms(on: root)
        addSolStems(on: root)
        addSolLeaves(on: root)
        addSolBees(on: root)
        addSolDew(on: root)
        addSolGrass(on: root)
        addSolButterfly(on: root)
        addSolStone(on: root)
        addSolSoil(on: root)
        addSolCloth(on: root)
        addSolBase(on: root)
        addSolShadow(on: root)
        polishSoftOleanderMaterials(on: root)
    }

    private static func addSolBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSolBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSolBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOleanderBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSolStems(on root: SCNNode) {
        if root.childNode(withName: "htSolStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSolStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOleanderStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSolLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSolLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSolLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOleanderLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSolBees(on root: SCNNode) {
        if root.childNode(withName: "htSolBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSolBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOleanderBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSolDew(on root: SCNNode) {
        if root.childNode(withName: "htSolDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSolDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOleanderDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSolGrass(on root: SCNNode) {
        if root.childNode(withName: "htSolGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSolGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOleanderGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSolButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSolButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSolButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOleanderButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSolStone(on root: SCNNode) {
        if root.childNode(withName: "htSolStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSolStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOleanderStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSolSoil(on root: SCNNode) {
        if root.childNode(withName: "htSolSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSolSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOleanderSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSolCloth(on root: SCNNode) {
        if root.childNode(withName: "htSolCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSolCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOleanderCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSolBase(on root: SCNNode) {
        if root.childNode(withName: "htSolBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSolBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOleanderBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSolShadow(on root: SCNNode) {
        if root.childNode(withName: "htSolShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSolShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOleanderShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOleanderMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
